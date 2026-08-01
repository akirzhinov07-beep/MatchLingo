import Link from "next/link";

import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";

const LEVEL_ORDER = ["A1", "A2", "B1", "B2", "C1", "C2"] as const;

export default async function GrammarPage() {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  const [{ data: topics }, { data: profile }] = await Promise.all([
    supabase
      .from("grammar_topics")
      .select("id, level, slug, title, summary, sort_order")
      .order("level")
      .order("sort_order"),
    supabase.from("profiles").select("target_level").eq("id", user!.id).single(),
  ]);

  const topicsByLevel = LEVEL_ORDER.map((level) => ({
    level,
    topics: (topics ?? []).filter((topic) => topic.level === level),
  }));

  return (
    <main className="mx-auto flex min-h-screen w-full max-w-2xl flex-col gap-8 px-4 py-16">
      <div>
        <h1 className="text-2xl font-semibold">Грамматика</h1>
        <p className="mt-1 text-sm text-slate-500">
          Темы по уровням CEFR — от A1 до C2. Выберите тему, чтобы прочитать
          правило и пройти упражнения.
        </p>
      </div>

      {topicsByLevel.map(({ level, topics }) =>
        topics.length === 0 ? null : (
          <section key={level} className="flex flex-col gap-3">
            <h2 className="flex items-center gap-2 text-lg font-medium">
              {level}
              {profile?.target_level === level && (
                <span className="rounded-full bg-slate-900 px-2 py-0.5 text-xs font-normal text-white">
                  Ваш уровень
                </span>
              )}
            </h2>
            <ul className="flex flex-col gap-2">
              {topics.map((topic) => (
                <li key={topic.id}>
                  <Link
                    href={`/grammar/${topic.slug}`}
                    className={cn(
                      "block rounded-md border border-slate-200 px-4 py-3 hover:bg-slate-50",
                      profile?.target_level === level && "border-slate-900",
                    )}
                  >
                    <div className="font-medium">{topic.title}</div>
                    {topic.summary && (
                      <div className="mt-0.5 text-sm text-slate-500">{topic.summary}</div>
                    )}
                  </Link>
                </li>
              ))}
            </ul>
          </section>
        ),
      )}
    </main>
  );
}
