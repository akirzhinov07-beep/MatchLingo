import Link from "next/link";

import { LoginForm } from "@/components/auth/login-form";

export default function LoginPage() {
  return (
    <main className="mx-auto flex min-h-screen w-full max-w-sm flex-col justify-center gap-6 px-4">
      <div>
        <h1 className="text-2xl font-semibold">Вход в MatchLingo</h1>
        <p className="mt-1 text-sm text-slate-500">
          Нет аккаунта?{" "}
          <Link href="/register" className="text-slate-900 underline">
            Зарегистрироваться
          </Link>
        </p>
      </div>
      <LoginForm />
    </main>
  );
}
