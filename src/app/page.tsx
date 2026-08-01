import Link from "next/link";

import { buttonVariants } from "@/components/ui/button";

export default function Home() {
  return (
    <main className="mx-auto flex min-h-screen w-full max-w-2xl flex-col items-center justify-center gap-6 px-4 text-center">
      <h1 className="text-4xl font-semibold tracking-tight">MatchLingo</h1>
      <p className="max-w-md text-slate-500">
        Находите собеседников для практики английского, проверяйте уровень,
        изучайте грамматику и получайте разбор своих ошибок после звонков.
      </p>
      <div className="flex gap-3">
        <Link href="/register" className={buttonVariants({ variant: "default" })}>
          Начать
        </Link>
        <Link href="/login" className={buttonVariants({ variant: "outline" })}>
          Войти
        </Link>
      </div>
    </main>
  );
}
