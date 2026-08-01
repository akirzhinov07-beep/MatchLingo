"use client";

import { useActionState } from "react";

import { Button } from "@/components/ui/button";
import { submitLevelTestAction, type LevelTestActionState } from "@/server/actions/level-test";

interface Question {
  id: string;
  prompt: string;
  options: { id: string; text: string }[];
}

const initialState: LevelTestActionState = {};

export function LevelTestForm({ questions }: { questions: Question[] }) {
  const [state, formAction, pending] = useActionState(submitLevelTestAction, initialState);

  return (
    <form action={formAction} className="flex flex-col gap-8">
      {questions.map((question, index) => (
        <fieldset key={question.id} className="flex flex-col gap-2">
          <legend className="text-sm font-medium text-slate-700">
            {index + 1}. {question.prompt}
          </legend>
          <div className="flex flex-col gap-1.5">
            {question.options.map((option) => (
              <label
                key={option.id}
                className="flex items-center gap-2 rounded-md border border-slate-200 px-3 py-2 text-sm hover:bg-slate-50 has-[:checked]:border-slate-900"
              >
                <input
                  type="radio"
                  name={`answer-${question.id}`}
                  value={option.id}
                  required
                  className="accent-slate-900"
                />
                {option.text}
              </label>
            ))}
          </div>
        </fieldset>
      ))}
      {state.error && <p className="text-sm text-red-600">{state.error}</p>}
      <Button type="submit" disabled={pending}>
        {pending ? "Считаем результат…" : "Завершить тест"}
      </Button>
    </form>
  );
}
