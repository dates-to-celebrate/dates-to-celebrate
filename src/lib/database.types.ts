export type Database = {
  public: {
    Tables: {
      profiles: {
        Row: {
          id: string;
          email: string;
          full_name: string | null;
          is_premium: boolean;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id: string;
          email: string;
          full_name?: string | null;
          is_premium?: boolean;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          id?: string;
          email?: string;
          full_name?: string | null;
          is_premium?: boolean;
          created_at?: string;
          updated_at?: string;
        };
      };
      people: {
        Row: {
          id: string;
          user_id: string;
          name: string;
          relationship: string;
          photo_url: string | null;
          notes: string;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id?: string;
          user_id: string;
          name: string;
          relationship?: string;
          photo_url?: string | null;
          notes?: string;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          id?: string;
          user_id?: string;
          name?: string;
          relationship?: string;
          photo_url?: string | null;
          notes?: string;
          created_at?: string;
          updated_at?: string;
        };
      };
      important_dates: {
        Row: {
          id: string;
          person_id: string;
          user_id: string;
          date_type: string;
          date: string;
          title: string;
          recurring: boolean;
          reminder_days: number;
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id?: string;
          person_id: string;
          user_id: string;
          date_type?: string;
          date: string;
          title: string;
          recurring?: boolean;
          reminder_days?: number;
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          id?: string;
          person_id?: string;
          user_id?: string;
          date_type?: string;
          date?: string;
          title?: string;
          recurring?: boolean;
          reminder_days?: number;
          created_at?: string;
          updated_at?: string;
        };
      };
      gift_suggestions: {
        Row: {
          id: string;
          person_id: string;
          user_id: string;
          suggestion: string;
          price_range: string;
          purchased: boolean;
          for_date_id: string | null;
          categories: string[];
          created_at: string;
          updated_at: string;
        };
        Insert: {
          id?: string;
          person_id: string;
          user_id: string;
          suggestion: string;
          price_range?: string;
          purchased?: boolean;
          for_date_id?: string | null;
          categories?: string[];
          created_at?: string;
          updated_at?: string;
        };
        Update: {
          id?: string;
          person_id?: string;
          user_id?: string;
          suggestion?: string;
          price_range?: string;
          purchased?: boolean;
          for_date_id?: string | null;
          categories?: string[];
          created_at?: string;
          updated_at?: string;
        };
      };
      global_celebrations: {
        Row: {
          id: string;
          name: string;
          date: string;
          category: string;
          religion: string | null;
          culture: string | null;
          description: string;
          how_to_celebrate: string;
          partner_offers: string;
          created_at: string;
        };
        Insert: {
          id?: string;
          name: string;
          date: string;
          category: string;
          religion?: string | null;
          culture?: string | null;
          description?: string;
          how_to_celebrate?: string;
          partner_offers?: string;
          created_at?: string;
        };
        Update: {
          id?: string;
          name?: string;
          date?: string;
          category?: string;
          religion?: string | null;
          culture?: string | null;
          description?: string;
          how_to_celebrate?: string;
          partner_offers?: string;
          created_at?: string;
        };
      };
    };
  };
};
