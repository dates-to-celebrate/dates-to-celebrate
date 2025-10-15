/*
  # Add gift categories to gift suggestions

  1. Changes
    - Add `categories` column to `gift_suggestions` table (text array, default empty array)
      This will store the gift categories selected by the user for partner matching

  2. Purpose
    - Enable users to mark which gift categories they're interested in
    - Allow matching with partner offers based on categories
    - Support future affiliate program integration
*/

-- Add categories column to gift_suggestions table
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'gift_suggestions' AND column_name = 'categories'
  ) THEN
    ALTER TABLE gift_suggestions ADD COLUMN categories text[] DEFAULT '{}';
  END IF;
END $$;