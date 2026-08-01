"use server";

import { createClient } from "@/lib/supabase/server";

export interface ExerciseActionState {
  error?: string;
  result?: {
    isCorrect: boolean;
    correctAnswer: string;
    explanation: string | null;
  };
}

export async function submitExerciseAnswerAction(
  _prevState: ExerciseActionState,
  formData: FormData,
): Promise<ExerciseActionState> {
  const exerciseId = formData.get("exercise_id");
  const answer = formData.get("answer");

  if (typeof exerciseId !== "string" || typeof answer !== "string" || answer.trim() === "") {
    return { error: "Выберите или введите ответ" };
  }

  const supabase = await createClient();
  const { data, error } = await supabase.rpc("submit_exercise_answer", {
    p_exercise_id: exerciseId,
    p_answer: answer,
  });

  const row = data?.[0];

  if (error || !row) {
    return { error: "Не удалось проверить ответ, попробуйте ещё раз" };
  }

  return {
    result: {
      isCorrect: row.is_correct,
      correctAnswer: row.correct_answer,
      explanation: row.explanation,
    },
  };
}
