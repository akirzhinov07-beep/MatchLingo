// Hand-authored to match supabase/migrations/*.sql. Regenerate with:
//   supabase gen types typescript --local > src/types/database.ts
// after running migrations locally, and keep this file in sync going forward.

export type CefrLevel = "A1" | "A2" | "B1" | "B2" | "C1" | "C2";

export interface Database {
  public: {
    Tables: {
      profiles: {
        Row: {
          id: string;
          display_name: string;
          native_language: string | null;
          target_level: CefrLevel | null;
          interests: string[];
          timezone: string | null;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id: string;
          display_name?: string;
          native_language?: string | null;
          target_level?: CefrLevel | null;
          interests?: string[];
          timezone?: string | null;
        };
        Update: {
          display_name?: string;
          native_language?: string | null;
          target_level?: CefrLevel | null;
          interests?: string[];
          timezone?: string | null;
        };
        Relationships: [];
      };
      level_test_attempts: {
        Row: {
          id: string;
          user_id: string;
          started_at: string;
          completed_at: string | null;
          result_level: CefrLevel | null;
          score: number | null;
        };
        Insert: {
          id?: string;
          user_id: string;
          started_at?: string;
          completed_at?: string | null;
          result_level?: CefrLevel | null;
          score?: number | null;
        };
        Update: {
          completed_at?: string | null;
          result_level?: CefrLevel | null;
          score?: number | null;
        };
        Relationships: [];
      };
      level_test_answers: {
        Row: {
          id: string;
          attempt_id: string;
          question_id: string;
          selected_option_id: string;
          is_correct: boolean;
        };
        Insert: {
          id?: string;
          attempt_id: string;
          question_id: string;
          selected_option_id: string;
          is_correct: boolean;
        };
        Update: {
          selected_option_id?: string;
          is_correct?: boolean;
        };
        Relationships: [];
      };
    };
    Views: Record<string, never>;
    Functions: {
      get_level_test_questions: {
        Args: Record<string, never>;
        Returns: {
          id: string;
          level: CefrLevel;
          prompt: string;
          options: { id: string; text: string }[];
          skill: string;
        }[];
      };
      submit_level_test_attempt: {
        Args: {
          p_answers: { question_id: string; selected_option_id: string }[];
        };
        Returns: {
          id: string;
          user_id: string;
          started_at: string;
          completed_at: string | null;
          result_level: CefrLevel | null;
          score: number | null;
        };
      };
    };
    Enums: {
      cefr_level: CefrLevel;
    };
    CompositeTypes: Record<string, never>;
  };
}
