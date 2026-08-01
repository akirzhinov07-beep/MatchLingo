import Link from "next/link";

import { RegisterForm } from "@/components/auth/register-form";

export default function RegisterPage() {
  return (
    <main className="mx-auto flex min-h-screen w-full max-w-sm flex-col justify-center gap-6 px-4">
      <div>
        <h1 className="text-2xl font-semibold">Регистрация в MatchLingo</h1>
        <p className="mt-1 text-sm text-slate-500">
          Уже есть аккаунт?{" "}
          <Link href="/login" className="text-slate-900 underline">
            Войти
          </Link>
        </p>
      </div>
      <RegisterForm />
    </main>
  );
}
