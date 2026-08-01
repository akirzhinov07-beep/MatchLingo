import { z } from "zod";

export const profileSchema = z.object({
  display_name: z.string().trim().min(2, "Минимум 2 символа").max(60),
  native_language: z.string().trim().min(2, "Укажите родной язык").max(60),
  interests: z
    .string()
    .trim()
    .transform((value) =>
      value
        .split(",")
        .map((v) => v.trim())
        .filter(Boolean),
    )
    .refine((interests) => interests.length > 0, "Укажите хотя бы один интерес"),
});

export type ProfileInput = z.infer<typeof profileSchema>;
