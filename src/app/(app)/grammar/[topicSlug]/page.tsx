import Link from "next/link";
import { notFound } from "next/navigation";
import ReactMarkdown from "react-markdown";

import { ExerciseList } from "@/components/grammar/exercise-list";
import { createClient } from "@/lib/supabase/server";

const RESOURCE_TYPE_LABEL: Record<string, string> = {
  video: "Видео",
  article: "Статья",
  book: "Книга",
  other: "Материал",
};

export default async function GrammarTopicPage({
  params,
}: {
  params: Promise<{ topicSlug: string }>;
}) {
  const { topicSlug } = await params;
  const supabase = await createClient();

  const { data: topic } = await supabase
    .from("grammar_topics")
    .select("id, level, slug, title, summary, content_md")
    .eq("slug", topicSlug)
    .single();

  if (!topic) {
    notFound();
  }

  const [{ data: resources }, { data: exercises }] = await Promise.all([
    supabase
      .from("external_resources")
      .select("id, type, title, url, source")
      .eq("topic_id", topic.id),
    supabase.rpc("get_topic_exercises", { p_topic_id: topic.id }),
  ]);

  return (
    <main className="mx-auto flex min-h-screen w-full max-w-2xl flex-col gap-8 px-4 py-16">
      <div>
        <Link href="/grammar" className="text-sm text-slate-500 underline">
          ← Все темы
        </Link>
        <h1 className="mt-2 text-2xl font-semibold">
          {topic.title}{" "}
          <span className="text-base font-normal text-slate-400">{topic.level}</span>
        </h1>
      </div>

      <article className="prose prose-slate max-w-none prose-p:leading-relaxed">
        <ReactMarkdown>{topic.content_md}</ReactMarkdown>
      </article>

      {resources && resources.length > 0 && (
        <section className="flex flex-col gap-2">
          <h2 className="text-lg font-medium">Материалы по теме</h2>
          <ul className="flex flex-col gap-1.5">
            {resources.map((resource) => (
              <li key={resource.id} className="text-sm">
                <a
                  href={resource.url}
                  target="_blank"
                  rel="noopener noreferrer"
                  className="underline"
                >
                  {resource.title}
                </a>{" "}
                <span className="text-slate-400">
                  ({RESOURCE_TYPE_LABEL[resource.type] ?? resource.type}
                  {resource.source ? `, ${resource.source}` : ""})
                </span>
              </li>
            ))}
          </ul>
        </section>
      )}

      <section className="flex flex-col gap-3">
        <h2 className="text-lg font-medium">Упражнения</h2>
        <ExerciseList exercises={exercises ?? []} />
      </section>
    </main>
  );
}
