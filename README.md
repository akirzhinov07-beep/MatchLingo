# MatchLingo

Онлайн-платформа для практики английского: подбор собеседников по интересам,
видеозвонки, разбор ошибок речи и грамматический курс по уровням CEFR.

Это первая часть (foundation pass): каркас Next.js, схема Supabase, вход/регистрация
и онбординг с тестом уровня. Подбор собеседников, звонки, транскрипция и оплата
будут добавлены отдельными следующими этапами.

## Стек

- Next.js 15 (App Router) + React 19, TypeScript
- Tailwind CSS
- Supabase (Postgres + Auth), через `@supabase/ssr`
- React Hook Form + Zod

## Локальный запуск

1. Установите зависимости:

   ```bash
   pnpm install
   ```

2. Скопируйте `.env.local.example` в `.env.local` и заполните значениями
   вашего Supabase-проекта (URL и anon key — Project Settings → API):

   ```bash
   cp .env.local.example .env.local
   ```

3. Поднимите локальный Supabase (нужен Docker) и примените миграции:

   ```bash
   pnpm exec supabase start
   pnpm exec supabase db reset
   ```

   Команда выведет локальные `API URL` и `anon key` — впишите их в `.env.local`.

4. Запустите dev-сервер:

   ```bash
   pnpm dev
   ```

   Откройте [http://localhost:3000](http://localhost:3000).

## Проверки

```bash
pnpm lint
pnpm exec tsc --noEmit
pnpm build
```
