create table level_test_questions (
  id uuid primary key default gen_random_uuid(),
  level cefr_level not null,
  prompt text not null,
  options jsonb not null, -- [{ id: string, text: string }]
  correct_option_id text not null,
  skill text not null default 'grammar'
);

-- RLS is enabled with no direct select policy: correct_option_id must never be
-- readable by clients, so questions and scoring are only exposed through the
-- security-definer functions below, not the table API.
alter table level_test_questions enable row level security;

create table level_test_attempts (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  started_at timestamptz not null default now(),
  completed_at timestamptz,
  result_level cefr_level,
  score numeric
);

alter table level_test_attempts enable row level security;

create policy "level test attempts are viewable by owner"
  on level_test_attempts for select
  using (auth.uid() = user_id);

create table level_test_answers (
  id uuid primary key default gen_random_uuid(),
  attempt_id uuid not null references level_test_attempts (id) on delete cascade,
  question_id uuid not null references level_test_questions (id),
  selected_option_id text not null,
  is_correct boolean not null
);

alter table level_test_answers enable row level security;

create policy "level test answers are viewable by owner"
  on level_test_answers for select
  using (
    exists (
      select 1 from level_test_attempts a
      where a.id = attempt_id and a.user_id = auth.uid()
    )
  );

-- Returns questions without correct_option_id. security definer + owned by
-- the migration role (which has BYPASSRLS) so it can read the table despite
-- clients having no select policy on it.
create function public.get_level_test_questions()
returns table (id uuid, level cefr_level, prompt text, options jsonb, skill text)
language sql
security definer
set search_path = public
as $$
  select id, level, prompt, options, skill
  from level_test_questions
  order by level, id;
$$;

grant execute on function public.get_level_test_questions() to authenticated;

-- Scores a full attempt server-side so correct answers never reach the
-- client: takes [{question_id, selected_option_id}], writes the attempt +
-- per-question answers, computes a result level, and updates the profile.
create function public.submit_level_test_attempt(p_answers jsonb)
returns level_test_attempts
language plpgsql
security definer
set search_path = public
as $$
declare
  v_attempt_id uuid;
  v_answer jsonb;
  v_question level_test_questions%rowtype;
  v_correct_count int := 0;
  v_total_count int := 0;
  v_score numeric;
  v_result_level cefr_level;
  v_result level_test_attempts;
begin
  insert into level_test_attempts (user_id, completed_at)
  values (auth.uid(), now())
  returning id into v_attempt_id;

  for v_answer in select * from jsonb_array_elements(p_answers)
  loop
    select * into v_question
    from level_test_questions
    where id = (v_answer ->> 'question_id')::uuid;

    if not found then
      continue;
    end if;

    v_total_count := v_total_count + 1;

    insert into level_test_answers (attempt_id, question_id, selected_option_id, is_correct)
    values (
      v_attempt_id,
      v_question.id,
      v_answer ->> 'selected_option_id',
      v_question.correct_option_id = (v_answer ->> 'selected_option_id')
    );

    if v_question.correct_option_id = (v_answer ->> 'selected_option_id') then
      v_correct_count := v_correct_count + 1;
    end if;
  end loop;

  v_score := case when v_total_count = 0 then 0
    else round(v_correct_count::numeric / v_total_count * 100, 1)
  end;

  v_result_level := case
    when v_score >= 90 then 'C1'
    when v_score >= 75 then 'B2'
    when v_score >= 55 then 'B1'
    when v_score >= 35 then 'A2'
    else 'A1'
  end::cefr_level;

  update level_test_attempts
  set result_level = v_result_level, score = v_score
  where id = v_attempt_id
  returning * into v_result;

  update profiles
  set target_level = v_result_level
  where id = auth.uid();

  return v_result;
end;
$$;

grant execute on function public.submit_level_test_attempt(jsonb) to authenticated;
