"use client";

import { useActionState } from "react";

import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { updateProfileAction, type ProfileActionState } from "@/server/actions/profile";

const initialState: ProfileActionState = {};

export function ProfileForm() {
  const [state, formAction, pending] = useActionState(updateProfileAction, initialState);

  return (
    <form action={formAction} className="flex flex-col gap-4">
      <div className="flex flex-col gap-1.5">
        <Label htmlFor="display_name">Как вас зовут?</Label>
        <Input id="display_name" name="display_name" required />
      </div>
      <div className="flex flex-col gap-1.5">
        <Label htmlFor="native_language">Родной язык</Label>
        <Input id="native_language" name="native_language" placeholder="Русский" required />
      </div>
      <div className="flex flex-col gap-1.5">
        <Label htmlFor="interests">Интересы (через запятую)</Label>
        <Input
          id="interests"
          name="interests"
          placeholder="кино, путешествия, IT"
          required
        />
      </div>
      {state.error && <p className="text-sm text-red-600">{state.error}</p>}
      <Button type="submit" disabled={pending}>
        {pending ? "Сохраняем…" : "Далее: тест уровня"}
      </Button>
    </form>
  );
}
