"use client";

import { useActionState } from "react";

import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { cn } from "@/lib/utils";
import {
  submitExerciseAnswerAction,
  type ExerciseActionState,
} from "@/server/actions/grammar";

interface Exercise {
  id: string;
  type: "multiple_choice" | "free_text";
  prompt: string;
  options: { id: string; text: string }[] | null;
}

const initialState: ExerciseActionState = {};

function ExerciseItem({ exercise, index }: { exercise: Exercise; index: number }) {
  const [state, formAction, pending] = useActionState(
    submitExerciseAnswerAction,
    initialState,
  );

  return (
    <li className="flex flex-col gap-3 rounded-md border border-slate-200 p-4">
      <p className="text-sm font-medium text-slate-700">
        {index + 1}. {exercise.prompt}
      </p>
      <form action={formAction} className="flex flex-col gap-3">
        <input type="hidden" name="exercise_id" value={exercise.id} />
        {exercise.type === "multiple_choice" && exercise.options ? (
          <div className="flex flex-col gap-1.5">
            {exercise.options.map((option) => (
              <label
                key={option.id}
                className="flex items-center gap-2 rounded-md border border-slate-200 px-3 py-2 text-sm hover:bg-slate-50 has-[:checked]:border-slate-900"
              >
                <input
                  type="radio"
                  name="answer"
                  value={option.id}
                  required
                  className="accent-slate-900"
                />
                {option.text}
              </label>
            ))}
          </div>
        ) : (
          <Input name="answer" placeholder="Ваш ответ" required />
        )}
        {state.error && <p className="text-sm text-red-600">{state.error}</p>}
        {state.result && (
          <p
            className={cn(
              "text-sm",
              state.result.isCorrect ? "text-emerald-600" : "text-red-600",
            )}
          >
            {state.result.isCorrect ? "Верно!" : `Неверно. Правильный ответ: ${state.result.correctAnswer}`}
            {state.result.explanation && ` — ${state.result.explanation}`}
          </p>
        )}
        <Button type="submit" size="sm" disabled={pending || !!state.result}>
          {pending ? "Проверяем…" : state.result ? "Отвечено" : "Проверить"}
        </Button>
      </form>
    </li>
  );
}

export function ExerciseList({ exercises }: { exercises: Exercise[] }) {
  if (exercises.length === 0) {
    return <p className="text-sm text-slate-500">Упражнений пока нет.</p>;
  }

  return (
    <ul className="flex flex-col gap-4">
      {exercises.map((exercise, index) => (
        <ExerciseItem key={exercise.id} exercise={exercise} index={index} />
      ))}
    </ul>
  );
}
