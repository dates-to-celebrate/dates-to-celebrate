/*
  # Add Top 100 World Celebration Days

  ## Overview
  This migration adds the top 100 most popular world celebration days including:
  - Major international awareness days
  - Fun food and beverage days
  - Popular cultural celebrations
  - Recognition days for various professions and causes

  ## Changes
  - Adds 100+ celebration entries to global_celebrations table
  - Covers all major categories: international_day, awareness_day, cultural, religious
*/

INSERT INTO global_celebrations (name, date, category, religion, culture, description) VALUES
  -- January
  ('New Year''s Day', '01-01', 'cultural', NULL, 'Global', 'Global celebration of the new year'),
  ('World Braille Day', '01-04', 'awareness_day', NULL, NULL, 'Recognizing the importance of Braille for the blind'),
  ('National Trivia Day', '01-04', 'international_day', NULL, NULL, 'Celebration of trivia and fun facts'),
  ('National Bird Day', '01-05', 'international_day', NULL, NULL, 'Celebrating birds and their habitats'),
  ('World Religion Day', '01-15', 'awareness_day', NULL, NULL, 'Promoting interfaith understanding'),
  ('Martin Luther King Jr. Day', '01-15', 'cultural', NULL, 'USA', 'Honoring civil rights leader MLK Jr.'),
  ('International Day of Education', '01-24', 'awareness_day', NULL, NULL, 'Celebrating education''s role in peace'),
  ('Australia Day', '01-26', 'cultural', NULL, 'Australia', 'Australian national day'),
  ('International Holocaust Remembrance Day', '01-27', 'awareness_day', NULL, NULL, 'Remembering Holocaust victims'),
  
  -- February
  ('Groundhog Day', '02-02', 'cultural', NULL, 'USA', 'Traditional weather prediction day'),
  ('World Cancer Day', '02-04', 'awareness_day', NULL, NULL, 'Raising cancer awareness'),
  ('National Pizza Day', '02-09', 'international_day', NULL, NULL, 'Celebration of pizza'),
  ('Darwin Day', '02-12', 'awareness_day', NULL, NULL, 'Celebrating Charles Darwin''s birthday'),
  ('Valentine''s Day', '02-14', 'cultural', NULL, 'Global', 'Celebration of love and romance'),
  ('Random Acts of Kindness Day', '02-17', 'international_day', NULL, NULL, 'Promoting kindness'),
  ('International Mother Language Day', '02-21', 'awareness_day', NULL, NULL, 'Promoting linguistic diversity'),
  ('World Thinking Day', '02-22', 'international_day', NULL, NULL, 'Global scouting day'),
  
  -- March
  ('World Wildlife Day', '03-03', 'awareness_day', NULL, NULL, 'Celebrating wild animals and plants'),
  ('International Women''s Day', '03-08', 'awareness_day', NULL, NULL, 'Celebrating women''s achievements'),
  ('Pi Day', '03-14', 'international_day', NULL, NULL, 'Celebrating mathematical constant π'),
  ('St. Patrick''s Day', '03-17', 'cultural', 'Christian', 'Ireland', 'Irish cultural celebration'),
  ('World Down Syndrome Day', '03-21', 'awareness_day', NULL, NULL, 'Raising Down syndrome awareness'),
  ('World Water Day', '03-22', 'awareness_day', NULL, NULL, 'Highlighting importance of freshwater'),
  ('World Meteorological Day', '03-23', 'international_day', NULL, NULL, 'Celebrating weather science'),
  ('Earth Hour', '03-25', 'awareness_day', NULL, NULL, 'Global environmental movement'),
  
  -- April
  ('April Fools'' Day', '04-01', 'cultural', NULL, 'Global', 'Day of pranks and jokes'),
  ('World Autism Awareness Day', '04-02', 'awareness_day', NULL, NULL, 'Raising autism awareness'),
  ('International Children''s Book Day', '04-02', 'international_day', NULL, NULL, 'Promoting children''s literature'),
  ('World Health Day', '04-07', 'awareness_day', NULL, NULL, 'Highlighting global health issues'),
  ('National Pet Day', '04-11', 'international_day', NULL, NULL, 'Celebrating pets'),
  ('Earth Day', '04-22', 'awareness_day', NULL, NULL, 'Environmental awareness day'),
  ('World Book Day', '04-23', 'international_day', NULL, NULL, 'Celebrating books and reading'),
  ('World Penguin Day', '04-25', 'international_day', NULL, NULL, 'Celebrating penguins'),
  ('International Dance Day', '04-29', 'international_day', NULL, NULL, 'Celebrating dance'),
  
  -- May
  ('May Day', '05-01', 'cultural', NULL, 'Global', 'Spring festival and workers'' day'),
  ('World Laughter Day', '05-01', 'international_day', NULL, NULL, 'Promoting world peace through laughter'),
  ('Star Wars Day', '05-04', 'international_day', NULL, NULL, 'Celebrating Star Wars franchise'),
  ('World Password Day', '05-04', 'awareness_day', NULL, NULL, 'Promoting password security'),
  ('International Firefighters Day', '05-04', 'awareness_day', NULL, NULL, 'Honoring firefighters'),
  ('World Red Cross Day', '05-08', 'awareness_day', NULL, NULL, 'Celebrating Red Cross movement'),
  ('Mother''s Day', '05-12', 'cultural', NULL, 'Global', 'Honoring mothers (date varies)'),
  ('International Museum Day', '05-18', 'international_day', NULL, NULL, 'Celebrating museums'),
  ('World Bee Day', '05-20', 'awareness_day', NULL, NULL, 'Raising awareness about bees'),
  ('International Tea Day', '05-21', 'international_day', NULL, NULL, 'Celebrating tea culture'),
  ('World Turtle Day', '05-23', 'international_day', NULL, NULL, 'Raising turtle awareness'),
  
  -- June
  ('World Milk Day', '06-01', 'international_day', NULL, NULL, 'Recognizing milk''s importance'),
  ('Global Day of Parents', '06-01', 'international_day', NULL, NULL, 'Honoring parents'),
  ('World Environment Day', '06-05', 'awareness_day', NULL, NULL, 'Encouraging environmental awareness'),
  ('World Ocean Day', '06-08', 'awareness_day', NULL, NULL, 'Celebrating world''s oceans'),
  ('World Blood Donor Day', '06-14', 'awareness_day', NULL, NULL, 'Thanking blood donors'),
  ('Father''s Day', '06-16', 'cultural', NULL, 'Global', 'Honoring fathers (date varies)'),
  ('International Yoga Day', '06-21', 'international_day', NULL, NULL, 'Celebrating yoga'),
  ('World Music Day', '06-21', 'international_day', NULL, NULL, 'Celebrating music'),
  ('International Day of Friendship', '06-30', 'international_day', NULL, NULL, 'Celebrating friendship'),
  
  -- July
  ('International Joke Day', '07-01', 'international_day', NULL, NULL, 'Sharing jokes and laughter'),
  ('World UFO Day', '07-02', 'international_day', NULL, NULL, 'Celebrating UFO awareness'),
  ('Independence Day (USA)', '07-04', 'cultural', NULL, 'USA', 'American independence celebration'),
  ('World Chocolate Day', '07-07', 'international_day', NULL, NULL, 'Celebrating chocolate'),
  ('World Population Day', '07-11', 'awareness_day', NULL, NULL, 'Raising awareness about population issues'),
  ('World Emoji Day', '07-17', 'international_day', NULL, NULL, 'Celebrating emojis'),
  ('International Chess Day', '07-20', 'international_day', NULL, NULL, 'Celebrating chess'),
  ('World Day for International Justice', '07-17', 'awareness_day', NULL, NULL, 'Promoting international justice'),
  ('International Friendship Day', '07-30', 'international_day', NULL, NULL, 'Celebrating friendship bonds'),
  
  -- August
  ('International Beer Day', '08-02', 'international_day', NULL, NULL, 'Celebrating beer culture'),
  ('International Cat Day', '08-08', 'international_day', NULL, NULL, 'Celebrating cats'),
  ('World Elephant Day', '08-12', 'awareness_day', NULL, NULL, 'Raising elephant awareness'),
  ('International Youth Day', '08-12', 'awareness_day', NULL, NULL, 'Celebrating young people'),
  ('World Humanitarian Day', '08-19', 'awareness_day', NULL, NULL, 'Honoring humanitarian workers'),
  ('World Photography Day', '08-19', 'international_day', NULL, NULL, 'Celebrating photography'),
  ('International Dog Day', '08-26', 'international_day', NULL, NULL, 'Celebrating dogs'),
  
  -- September
  ('World Coconut Day', '09-02', 'international_day', NULL, NULL, 'Celebrating coconuts'),
  ('International Day of Charity', '09-05', 'awareness_day', NULL, NULL, 'Recognizing charitable work'),
  ('International Literacy Day', '09-08', 'awareness_day', NULL, NULL, 'Highlighting literacy importance'),
  ('World Suicide Prevention Day', '09-10', 'awareness_day', NULL, NULL, 'Raising suicide prevention awareness'),
  ('International Chocolate Day', '09-13', 'international_day', NULL, NULL, 'Another chocolate celebration'),
  ('International Day of Democracy', '09-15', 'awareness_day', NULL, NULL, 'Promoting democracy'),
  ('International Talk Like a Pirate Day', '09-19', 'international_day', NULL, NULL, 'Fun pirate-themed day'),
  ('World Gratitude Day', '09-21', 'international_day', NULL, NULL, 'Expressing gratitude'),
  ('World Tourism Day', '09-27', 'international_day', NULL, NULL, 'Celebrating tourism'),
  ('World Heart Day', '09-29', 'awareness_day', NULL, NULL, 'Raising heart health awareness'),
  
  -- October
  ('International Coffee Day', '10-01', 'international_day', NULL, NULL, 'Celebrating coffee culture'),
  ('World Smile Day', '10-04', 'international_day', NULL, NULL, 'Promoting acts of kindness'),
  ('World Teachers'' Day', '10-05', 'awareness_day', NULL, NULL, 'Honoring teachers'),
  ('World Animal Day', '10-04', 'awareness_day', NULL, NULL, 'Raising animal welfare awareness'),
  ('World Mental Health Day', '10-10', 'awareness_day', NULL, NULL, 'Raising mental health awareness'),
  ('International Day of the Girl Child', '10-11', 'awareness_day', NULL, NULL, 'Promoting girls'' rights'),
  ('World Food Day', '10-16', 'awareness_day', NULL, NULL, 'Raising food security awareness'),
  ('International Chefs Day', '10-20', 'international_day', NULL, NULL, 'Celebrating chefs'),
  ('Halloween', '10-31', 'cultural', NULL, 'Global', 'Celebration with costumes and candy'),
  
  -- November
  ('World Vegan Day', '11-01', 'international_day', NULL, NULL, 'Celebrating vegan lifestyle'),
  ('International Day to End Impunity', '11-02', 'awareness_day', NULL, NULL, 'Promoting justice'),
  ('World Kindness Day', '11-13', 'international_day', NULL, NULL, 'Promoting kindness'),
  ('World Diabetes Day', '11-14', 'awareness_day', NULL, NULL, 'Raising diabetes awareness'),
  ('International Students Day', '11-17', 'international_day', NULL, NULL, 'Celebrating students'),
  ('World Television Day', '11-21', 'international_day', NULL, NULL, 'Recognizing television''s impact'),
  ('Thanksgiving', '11-28', 'cultural', NULL, 'USA', 'American gratitude celebration (date varies)'),
  
  -- December
  ('World AIDS Day', '12-01', 'awareness_day', NULL, NULL, 'Raising AIDS awareness'),
  ('International Day of Persons with Disabilities', '12-03', 'awareness_day', NULL, NULL, 'Promoting disability rights'),
  ('International Volunteer Day', '12-05', 'awareness_day', NULL, NULL, 'Recognizing volunteers'),
  ('Human Rights Day', '12-10', 'awareness_day', NULL, NULL, 'Celebrating human rights'),
  ('International Mountain Day', '12-11', 'awareness_day', NULL, NULL, 'Raising mountain awareness'),
  ('International Day of Friendship', '12-20', 'international_day', NULL, NULL, 'Celebrating friendships'),
  ('Christmas', '12-25', 'religious', 'Christian', 'Global', 'Christian celebration of Jesus'' birth'),
  ('Boxing Day', '12-26', 'cultural', NULL, 'Commonwealth', 'Traditional gift-giving day'),
  ('New Year''s Eve', '12-31', 'cultural', NULL, 'Global', 'Celebration of year''s end')
ON CONFLICT DO NOTHING;
