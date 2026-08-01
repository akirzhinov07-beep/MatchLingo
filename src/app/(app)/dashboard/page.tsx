import Link from "next/link";

import { logoutAction } from "@/server/actions/auth";
import { Button, buttonVariants } from "@/components/ui/button";
import { createClient } from "@/lib/supabase/server";

export default async function DashboardPage() {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  const { data: profile } = await supabase
    .from("profiles")
    .select("display_name, target_level, interests")
    .eq("id", user!.id)
    .single();

  return (
    <main className="mx-auto flex min-h-screen w-full max-w-lg flex-col justify-center gap-6 px-4">
      <div>
        <h1 className="text-2xl font-semibold">Привет, {profile?.display_name}!</h1>
        <p className="mt-1 text-sm text-slate-500">
          Ваш уровень: <span className="font-medium">{profile?.target_level}</span>
        </p>
        <p className="mt-1 text-sm text-slate-500">
          Интересы: {profile?.interests?.join(", ") || "—"}
        </p>
      </div>
      <Link href="/grammar" className={buttonVariants({ variant: "default" })}>
        Грамматика
      </Link>
      <p className="text-sm text-slate-500">
        Подбор собеседников и разбор ошибок скоро появятся здесь.
      </p>
      <form action={logoutAction}>
        <Button type="submit" variant="outline">
          Выйти
        </Button>
      </form>
    </main>
  );
}
