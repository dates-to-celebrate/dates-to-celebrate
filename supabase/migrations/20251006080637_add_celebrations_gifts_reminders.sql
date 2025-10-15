/*
  # Add Global Celebrations, Partner Gifts, and Enhanced Reminders

  ## Overview
  This migration extends the database to support:
  - Global celebration days (world holidays, religious events, cultural celebrations)
  - International awareness days (coffee day, pizza day, etc.)
  - Partner gift suggestions with commission tracking
  - Custom reminder rules for important dates
  - User preferences for celebration filtering

  ## New Tables

  ### 1. global_celebrations
  Pre-populated database of world celebrations
  - `id` (uuid, primary key)
  - `name` (text) - Name of the celebration
  - `date` (text) - Date in MM-DD format for recurring events
  - `category` (text) - Type: religious, cultural, international_day, awareness_day
  - `religion` (text, optional) - Christian, Muslim, Jewish, Hindu, Buddhist, etc.
  - `culture` (text, optional) - Country or culture code
  - `description` (text) - Description of the celebration
  - `created_at` (timestamptz)

  ### 2. user_celebration_preferences
  User's selected celebration categories to display
  - `id` (uuid, primary key)
  - `user_id` (uuid) - References profiles.id
  - `show_religious` (boolean) - Show religious celebrations
  - `religions` (text[]) - Array of religions to show
  - `show_cultural` (boolean) - Show cultural celebrations
  - `cultures` (text[]) - Array of cultures to show
  - `show_international_days` (boolean) - Show international awareness days
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 3. partner_gifts
  Curated gift suggestions from partners with affiliate links
  - `id` (uuid, primary key)
  - `title` (text) - Gift name/title
  - `description` (text) - Gift description
  - `image_url` (text) - Product image
  - `price` (decimal) - Gift price
  - `currency` (text) - Currency code (default USD)
  - `partner_name` (text) - Partner/store name
  - `affiliate_link` (text) - Affiliate/commission link
  - `commission_rate` (decimal) - Commission percentage
  - `category` (text) - Gift category (birthday, anniversary, etc.)
  - `tags` (text[]) - Searchable tags
  - `active` (boolean) - Whether gift is currently available
  - `created_at` (timestamptz)
  - `updated_at` (timestamptz)

  ### 4. reminder_rules
  Custom reminder schedules for important dates
  - `id` (uuid, primary key)
  - `important_date_id` (uuid) - References important_dates.id
  - `user_id` (uuid) - References profiles.id
  - `rule_type` (text) - Type: fixed, countdown, custom
  - `days_before` (integer) - Days before event to remind
  - `frequency` (text) - daily, weekly, monthly
  - `active` (boolean) - Whether rule is active
  - `created_at` (timestamptz)

  ## Modified Tables

  ### important_dates
  - Added `reminder_rule_preset` (text) - Options: default, intensive, custom
  - default: 7 days before
  - intensive: 30 days, then weekly, then daily in last week

  ## Security

  All tables have RLS enabled with appropriate policies.

  ## Important Notes
  - Global celebrations are read-only for all users
  - Partner gifts are managed by admins only
  - Users can only manage their own reminder rules
  - Commission tracking happens via affiliate links
*/

-- Create global_celebrations table
CREATE TABLE IF NOT EXISTS global_celebrations (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  name text NOT NULL,
  date text NOT NULL,
  category text NOT NULL DEFAULT 'cultural',
  religion text,
  culture text,
  description text DEFAULT '',
  created_at timestamptz DEFAULT now()
);

ALTER TABLE global_celebrations ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view global celebrations"
  ON global_celebrations FOR SELECT
  TO authenticated
  USING (true);

-- Create user_celebration_preferences table
CREATE TABLE IF NOT EXISTS user_celebration_preferences (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  show_religious boolean DEFAULT false,
  religions text[] DEFAULT '{}',
  show_cultural boolean DEFAULT false,
  cultures text[] DEFAULT '{}',
  show_international_days boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now(),
  UNIQUE(user_id)
);

ALTER TABLE user_celebration_preferences ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own celebration preferences"
  ON user_celebration_preferences FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own celebration preferences"
  ON user_celebration_preferences FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own celebration preferences"
  ON user_celebration_preferences FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own celebration preferences"
  ON user_celebration_preferences FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Create partner_gifts table
CREATE TABLE IF NOT EXISTS partner_gifts (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  title text NOT NULL,
  description text DEFAULT '',
  image_url text,
  price decimal(10, 2) DEFAULT 0,
  currency text DEFAULT 'USD',
  partner_name text NOT NULL,
  affiliate_link text NOT NULL,
  commission_rate decimal(5, 2) DEFAULT 0,
  category text DEFAULT 'general',
  tags text[] DEFAULT '{}',
  active boolean DEFAULT true,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE partner_gifts ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view active partner gifts"
  ON partner_gifts FOR SELECT
  TO authenticated
  USING (active = true);

-- Create reminder_rules table
CREATE TABLE IF NOT EXISTS reminder_rules (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  important_date_id uuid NOT NULL REFERENCES important_dates(id) ON DELETE CASCADE,
  user_id uuid NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  rule_type text NOT NULL DEFAULT 'fixed',
  days_before integer NOT NULL,
  frequency text DEFAULT 'once',
  active boolean DEFAULT true,
  created_at timestamptz DEFAULT now()
);

ALTER TABLE reminder_rules ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own reminder rules"
  ON reminder_rules FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own reminder rules"
  ON reminder_rules FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own reminder rules"
  ON reminder_rules FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own reminder rules"
  ON reminder_rules FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Add reminder_rule_preset column to important_dates
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'important_dates' AND column_name = 'reminder_rule_preset'
  ) THEN
    ALTER TABLE important_dates ADD COLUMN reminder_rule_preset text DEFAULT 'default';
  END IF;
END $$;

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_global_celebrations_category ON global_celebrations(category);
CREATE INDEX IF NOT EXISTS idx_global_celebrations_date ON global_celebrations(date);
CREATE INDEX IF NOT EXISTS idx_partner_gifts_category ON partner_gifts(category);
CREATE INDEX IF NOT EXISTS idx_partner_gifts_active ON partner_gifts(active);
CREATE INDEX IF NOT EXISTS idx_reminder_rules_date_id ON reminder_rules(important_date_id);

-- Insert some sample global celebrations
INSERT INTO global_celebrations (name, date, category, religion, description) VALUES
  ('Christmas', '12-25', 'religious', 'Christian', 'Christian celebration of the birth of Jesus Christ'),
  ('Easter', '04-09', 'religious', 'Christian', 'Christian celebration of the resurrection of Jesus (date varies)'),
  ('Eid al-Fitr', '04-10', 'religious', 'Muslim', 'Islamic celebration marking the end of Ramadan (date varies)'),
  ('Eid al-Adha', '06-16', 'religious', 'Muslim', 'Islamic festival of sacrifice (date varies)'),
  ('Diwali', '11-01', 'religious', 'Hindu', 'Hindu festival of lights (date varies)'),
  ('Hanukkah', '12-07', 'religious', 'Jewish', 'Jewish festival of lights (date varies)'),
  ('Rosh Hashanah', '09-16', 'religious', 'Jewish', 'Jewish New Year (date varies)'),
  ('Vesak', '05-23', 'religious', 'Buddhist', 'Buddhist celebration of Buddha''s birthday (date varies)'),
  ('Chinese New Year', '02-01', 'cultural', NULL, 'Traditional Chinese celebration of the lunar new year (date varies)'),
  ('Thanksgiving', '11-28', 'cultural', NULL, 'American and Canadian holiday of gratitude (date varies)'),
  ('Halloween', '10-31', 'cultural', NULL, 'Western celebration with costumes and trick-or-treating'),
  ('Valentine''s Day', '02-14', 'cultural', NULL, 'Celebration of love and romance'),
  ('New Year''s Day', '01-01', 'cultural', NULL, 'Global celebration of the new year'),
  ('International Coffee Day', '10-01', 'international_day', NULL, 'Celebration of coffee and coffee culture'),
  ('World Pizza Day', '02-09', 'international_day', NULL, 'Celebration of pizza around the world'),
  ('International Women''s Day', '03-08', 'awareness_day', NULL, 'Celebration of women''s achievements and rights'),
  ('Earth Day', '04-22', 'awareness_day', NULL, 'Environmental awareness day'),
  ('World Book Day', '04-23', 'awareness_day', NULL, 'Celebration of books and reading'),
  ('International Friendship Day', '07-30', 'awareness_day', NULL, 'Celebration of friendship'),
  ('World Chocolate Day', '07-07', 'international_day', NULL, 'Celebration of chocolate'),
  ('International Beer Day', '08-02', 'international_day', NULL, 'Celebration of beer culture'),
  ('International Dog Day', '08-26', 'international_day', NULL, 'Celebration of dogs'),
  ('International Cat Day', '08-08', 'international_day', NULL, 'Celebration of cats'),
  ('World Television Day', '11-21', 'international_day', NULL, 'Recognition of television''s impact'),
  ('International Kissing Day', '07-06', 'international_day', NULL, 'Celebration of kissing')
ON CONFLICT DO NOTHING;

-- Insert some sample partner gifts
INSERT INTO partner_gifts (title, description, price, partner_name, affiliate_link, category, tags) VALUES
  ('Personalized Photo Album', 'Beautiful leather-bound photo album with custom engraving', 49.99, 'Amazon', 'https://amazon.com/example', 'birthday', ARRAY['photos', 'memories', 'personalized']),
  ('Spa Gift Set', 'Luxury spa set with bath bombs, lotions, and candles', 39.99, 'Sephora', 'https://sephora.com/example', 'birthday', ARRAY['relaxation', 'beauty', 'self-care']),
  ('Smart Watch', 'Fitness tracking smartwatch with heart rate monitor', 199.99, 'Best Buy', 'https://bestbuy.com/example', 'birthday', ARRAY['tech', 'fitness', 'gadget']),
  ('Gourmet Chocolate Box', 'Artisan chocolate collection from Belgium', 59.99, 'Godiva', 'https://godiva.com/example', 'anniversary', ARRAY['chocolate', 'gourmet', 'romantic']),
  ('Wine & Cheese Gift Basket', 'Premium wine paired with artisan cheeses', 89.99, 'Wine.com', 'https://wine.com/example', 'anniversary', ARRAY['wine', 'gourmet', 'romantic']),
  ('Diamond Necklace', 'Elegant diamond pendant necklace', 299.99, 'Kay Jewelers', 'https://kay.com/example', 'anniversary', ARRAY['jewelry', 'diamond', 'romantic'])
ON CONFLICT DO NOTHING;