"use server";

import { redirect } from "next/navigation";

import { createClient } from "@/lib/supabase/server";
import { profileSchema } from "@/lib/validation/profile";

export interface ProfileActionState {
  error?: string;
}

export async function updateProfileAction(
  _prevState: ProfileActionState,
  formData: FormData,
): Promise<ProfileActionState> {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) {
    redirect("/login");
  }

  const parsed = profileSchema.safeParse({
    display_name: formData.get("display_name"),
    native_language: formData.get("native_language"),
    interests: formData.get("interests"),
  });

  if (!parsed.success) {
    return { error: parsed.error.issues[0]?.message ?? "Некорректные данные" };
  }

  const { error } = await supabase
    .from("profiles")
    .update({
      display_name: parsed.data.display_name,
      native_language: parsed.data.native_language,
      interests: parsed.data.interests,
    })
    .eq("id", user.id);

  if (error) {
    return { error: "Не удалось сохранить профиль, попробуйте ещё раз" };
  }

  redirect("/level-test");
}
