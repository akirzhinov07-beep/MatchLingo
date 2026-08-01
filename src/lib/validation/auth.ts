import { z } from "zod";

export const registerSchema = z.object({
  email: z.string().trim().email("Введите корректный email"),
  password: z.string().min(8, "Минимум 8 символов"),
});

export type RegisterInput = z.infer<typeof registerSchema>;

export const loginSchema = z.object({
  email: z.string().trim().email("Введите корректный email"),
  password: z.string().min(1, "Введите пароль"),
});

export type LoginInput = z.infer<typeof loginSchema>;
