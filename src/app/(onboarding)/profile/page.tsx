import { ProfileForm } from "@/components/onboarding/profile-form";

export default function ProfilePage() {
  return (
    <main className="mx-auto flex min-h-screen w-full max-w-sm flex-col justify-center gap-6 px-4">
      <div>
        <h1 className="text-2xl font-semibold">Расскажите о себе</h1>
        <p className="mt-1 text-sm text-slate-500">
          Это поможет подобрать вам собеседников по интересам.
        </p>
      </div>
      <ProfileForm />
    </main>
  );
}
