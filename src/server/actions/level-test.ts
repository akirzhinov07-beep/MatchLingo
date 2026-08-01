"use server";

import { redirect } from "next/navigation";

import { createClient } from "@/lib/supabase/server";

export interface LevelTestActionState {
  error?: string;
}

export async function submitLevelTestAction(
  _prevState: LevelTestActionState,
  formData: FormData,
): Promise<LevelTestActionState> {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) {
    redirect("/login");
  }

  const answers = Array.from(formData.entries())
    .filter(([key]) => key.startsWith("answer-"))
    .map(([key, value]) => ({
      question_id: key.slice("answer-".length),
      selected_option_id: String(value),
    }));

  if (answers.length === 0) {
    return { error: "Ответьте хотя бы на один вопрос" };
  }

  const { error } = await supabase.rpc("submit_level_test_attempt", {
    p_answers: answers,
  });

  if (error) {
    return { error: "Не удалось сохранить результаты теста, попробуйте ещё раз" };
  }

  redirect("/dashboard");
}
