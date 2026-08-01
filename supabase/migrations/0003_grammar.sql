create table grammar_topics (
  id uuid primary key default gen_random_uuid(),
  level cefr_level not null,
  slug text unique not null,
  title text not null,
  summary text,
  content_md text not null,
  sort_order int not null default 0
);

alter table grammar_topics enable row level security;

create policy "grammar topics are publicly readable"
  on grammar_topics for select
  using (true);

create table external_resources (
  id uuid primary key default gen_random_uuid(),
  topic_id uuid references grammar_topics (id) on delete cascade,
  type text not null check (type in ('video', 'article', 'book', 'other')),
  title text not null,
  url text not null,
  source text
);

alter table external_resources enable row level security;

create policy "external resources are publicly readable"
  on external_resources for select
  using (true);

create table grammar_exercises (
  id uuid primary key default gen_random_uuid(),
  topic_id uuid not null references grammar_topics (id) on delete cascade,
  type text not null check (type in ('multiple_choice', 'free_text')),
  prompt text not null,
  options jsonb, -- [{ id: string, text: string }], null for free_text
  correct_answer text not null,
  explanation text
);

-- RLS is enabled with no select policy, same as level_test_questions: correct_answer
-- must never be readable by clients, only via the security-definer functions below.
alter table grammar_exercises enable row level security;

create table user_exercise_progress (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  exercise_id uuid not null references grammar_exercises (id) on delete cascade,
  is_correct boolean not null,
  attempted_at timestamptz not null default now()
);

alter table user_exercise_progress enable row level security;

create policy "exercise progress is viewable by owner"
  on user_exercise_progress for select
  using (auth.uid() = user_id);

-- Returns a topic's exercises without correct_answer.
create function public.get_topic_exercises(p_topic_id uuid)
returns table (id uuid, type text, prompt text, options jsonb)
language sql
security definer
set search_path = public
as $$
  select id, type, prompt, options
  from grammar_exercises
  where topic_id = p_topic_id
  order by id;
$$;

grant execute on function public.get_topic_exercises(uuid) to authenticated;

-- Checks an answer server-side and logs progress. Comparison is case-insensitive
-- and trimmed for both multiple_choice (option id) and free_text answers.
create function public.submit_exercise_answer(p_exercise_id uuid, p_answer text)
returns table (is_correct boolean, correct_answer text, explanation text)
language plpgsql
security definer
set search_path = public
as $$
declare
  v_exercise grammar_exercises%rowtype;
  v_is_correct boolean;
begin
  select * into v_exercise from grammar_exercises where id = p_exercise_id;

  if not found then
    raise exception 'exercise not found';
  end if;

  v_is_correct := lower(trim(v_exercise.correct_answer)) = lower(trim(coalesce(p_answer, '')));

  insert into user_exercise_progress (user_id, exercise_id, is_correct)
  values (auth.uid(), p_exercise_id, v_is_correct);

  return query select v_is_correct, v_exercise.correct_answer, v_exercise.explanation;
end;
$$;

grant execute on function public.submit_exercise_answer(uuid, text) to authenticated;
