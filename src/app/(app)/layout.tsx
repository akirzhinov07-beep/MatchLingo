import { redirect } from "next/navigation";

import { createClient } from "@/lib/supabase/server";

export default async function AppLayout({
  children,
}: {
  children: React.ReactNode;
}) {
  const supabase = await createClient();
  const {
    data: { user },
  } = await supabase.auth.getUser();

  if (!user) {
    redirect("/login");
  }

  const { data: profile } = await supabase
    .from("profiles")
    .select("display_name, target_level")
    .eq("id", user.id)
    .single();

  if (!profile || profile.display_name === "") {
    redirect("/profile");
  }

  if (!profile.target_level) {
    redirect("/level-test");
  }

  return <>{children}</>;
}
