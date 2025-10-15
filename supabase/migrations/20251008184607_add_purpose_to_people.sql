/*
  # Add Purpose Field to People Table

  ## Overview
  Add a purpose field to the people table to track the reason for tracking this person
  (birthday, name day, anniversary, etc.). This field is mandatory and will be used
  for segmentation and email communications.

  ## Changes
  - Add `purpose` column to `people` table (text, not null, default 'Birthday')

  ## Important Notes
  - Purpose is mandatory for all new entries
  - Existing records will default to 'Birthday'
  - Used for email segmentation and personalized communications
*/

-- Add purpose column to people table
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'people' AND column_name = 'purpose'
  ) THEN
    ALTER TABLE people ADD COLUMN purpose text NOT NULL DEFAULT 'Birthday';
  END IF;
END $$;
