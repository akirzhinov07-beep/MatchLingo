import { LevelTestForm } from "@/components/onboarding/level-test-form";
import { createClient } from "@/lib/supabase/server";

export default async function LevelTestPage() {
  const supabase = await createClient();
  const { data: questions, error } = await supabase.rpc("get_level_test_questions");

  return (
    <main className="mx-auto flex min-h-screen w-full max-w-lg flex-col justify-center gap-6 px-4 py-16">
      <div>
        <h1 className="text-2xl font-semibold">Тест уровня английского</h1>
        <p className="mt-1 text-sm text-slate-500">
          Ответьте на вопросы, чтобы мы определили ваш уровень (A1–C2).
        </p>
      </div>
      {error || !questions ? (
        <p className="text-sm text-red-600">Не удалось загрузить вопросы теста.</p>
      ) : (
        <LevelTestForm questions={questions} />
      )}
    </main>
  );
}
