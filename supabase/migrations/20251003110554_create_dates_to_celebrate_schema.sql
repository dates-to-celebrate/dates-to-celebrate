/*
  # Dates To Celebrate Database Schema

  ## Overview
  This migration creates the complete database schema for the Dates To Celebrate application,
  including user profiles, people tracking, important dates, and gift suggestions.

  ## Tables Created

  ### 1. profiles
  Extends Supabase auth.users with additional user profile information
  - `id` (uuid, primary key) - References auth.users
  - `email` (text) - User's email address
  - `full_name` (text) - User's full name
  - `is_premium` (boolean) - Whether user has premium subscription
  - `created_at` (timestamptz) - Account creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ### 2. people
  Stores information about people whose dates the user wants to track
  - `id` (uuid, primary key) - Unique identifier
  - `user_id` (uuid) - References profiles.id (owner of this person record)
  - `name` (text) - Name of the person
  - `relationship` (text) - Relationship to user (friend, family, etc.)
  - `photo_url` (text, optional) - Profile photo URL
  - `notes` (text, optional) - Additional notes
  - `created_at` (timestamptz) - Record creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ### 3. important_dates
  Stores important dates/events for each person
  - `id` (uuid, primary key) - Unique identifier
  - `person_id` (uuid) - References people.id
  - `user_id` (uuid) - References profiles.id (for easier querying)
  - `date_type` (text) - Type: birthday, anniversary, or custom
  - `date` (date) - The actual date (year optional for recurring)
  - `title` (text) - Custom title for the event
  - `recurring` (boolean) - Whether it repeats annually
  - `reminder_days` (integer) - Days before to remind (default 7)
  - `created_at` (timestamptz) - Record creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ### 4. gift_suggestions
  Stores gift ideas for people
  - `id` (uuid, primary key) - Unique identifier
  - `person_id` (uuid) - References people.id
  - `user_id` (uuid) - References profiles.id
  - `suggestion` (text) - The gift idea
  - `price_range` (text, optional) - Estimated price range
  - `purchased` (boolean) - Whether gift has been purchased
  - `for_date_id` (uuid, optional) - Links to specific important_date
  - `created_at` (timestamptz) - Record creation timestamp
  - `updated_at` (timestamptz) - Last update timestamp

  ## Security

  ### Row Level Security (RLS)
  All tables have RLS enabled with policies ensuring users can only access their own data.

  ### Policies
  Each table has four policies:
  - SELECT: Users can view their own records
  - INSERT: Users can create records for themselves
  - UPDATE: Users can update their own records
  - DELETE: Users can delete their own records

  ## Important Notes
  - Free tier users are limited to 2 people maximum (enforced in application logic)
  - Premium users can add up to 10 people
  - All timestamps use timestamptz for proper timezone handling
  - Cascading deletes ensure data integrity (deleting person deletes their dates and gifts)
*/

-- Create profiles table
CREATE TABLE IF NOT EXISTS profiles (
  id uuid PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
  email text NOT NULL,
  full_name text,
  is_premium boolean DEFAULT false,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own profile"
  ON profiles FOR SELECT
  TO authenticated
  USING (auth.uid() = id);

CREATE POLICY "Users can insert own profile"
  ON profiles FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update own profile"
  ON profiles FOR UPDATE
  TO authenticated
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can delete own profile"
  ON profiles FOR DELETE
  TO authenticated
  USING (auth.uid() = id);

-- Create people table
CREATE TABLE IF NOT EXISTS people (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id uuid NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  name text NOT NULL,
  relationship text DEFAULT '',
  photo_url text,
  notes text DEFAULT '',
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE people ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own people"
  ON people FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own people"
  ON people FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own people"
  ON people FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own people"
  ON people FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Create important_dates table
CREATE TABLE IF NOT EXISTS important_dates (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  person_id uuid NOT NULL REFERENCES people(id) ON DELETE CASCADE,
  user_id uuid NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  date_type text NOT NULL DEFAULT 'custom',
  date date NOT NULL,
  title text NOT NULL,
  recurring boolean DEFAULT true,
  reminder_days integer DEFAULT 7,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE important_dates ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own important dates"
  ON important_dates FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own important dates"
  ON important_dates FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own important dates"
  ON important_dates FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own important dates"
  ON important_dates FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Create gift_suggestions table
CREATE TABLE IF NOT EXISTS gift_suggestions (
  id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  person_id uuid NOT NULL REFERENCES people(id) ON DELETE CASCADE,
  user_id uuid NOT NULL REFERENCES profiles(id) ON DELETE CASCADE,
  suggestion text NOT NULL,
  price_range text DEFAULT '',
  purchased boolean DEFAULT false,
  for_date_id uuid REFERENCES important_dates(id) ON DELETE SET NULL,
  created_at timestamptz DEFAULT now(),
  updated_at timestamptz DEFAULT now()
);

ALTER TABLE gift_suggestions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own gift suggestions"
  ON gift_suggestions FOR SELECT
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own gift suggestions"
  ON gift_suggestions FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own gift suggestions"
  ON gift_suggestions FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own gift suggestions"
  ON gift_suggestions FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- Create indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_people_user_id ON people(user_id);
CREATE INDEX IF NOT EXISTS idx_important_dates_user_id ON important_dates(user_id);
CREATE INDEX IF NOT EXISTS idx_important_dates_person_id ON important_dates(person_id);
CREATE INDEX IF NOT EXISTS idx_gift_suggestions_user_id ON gift_suggestions(user_id);
CREATE INDEX IF NOT EXISTS idx_gift_suggestions_person_id ON gift_suggestions(person_id);