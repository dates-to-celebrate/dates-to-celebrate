/*
  # Add Celebration Details and How to Celebrate

  ## Overview
  Adds the `how_to_celebrate` field to store celebration ideas and suggestions for users.

  ## Changes
  1. Add Column
    - `how_to_celebrate` (text) - Ideas and suggestions for celebrating each world celebration
  
  ## Notes
  - Existing description field already stores the "why" this day is celebrated
  - New field stores the "how" - practical celebration ideas
*/

-- Add how_to_celebrate column if it doesn't exist
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'global_celebrations' AND column_name = 'how_to_celebrate'
  ) THEN
    ALTER TABLE global_celebrations ADD COLUMN how_to_celebrate text DEFAULT '';
  END IF;
END $$;

-- Update celebrations with how_to_celebrate suggestions
UPDATE global_celebrations SET how_to_celebrate = 'Host a New Year party, make resolutions, watch fireworks, enjoy time with loved ones' WHERE name = 'New Year''s Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn basic Braille, donate to organizations supporting the visually impaired, raise awareness about accessibility' WHERE name = 'World Braille Day';
UPDATE global_celebrations SET how_to_celebrate = 'Host a trivia night with friends, share interesting facts on social media, learn something new' WHERE name = 'National Trivia Day';
UPDATE global_celebrations SET how_to_celebrate = 'Visit a bird sanctuary, learn about local bird species, set up bird feeders, support conservation efforts' WHERE name = 'National Bird Day';
UPDATE global_celebrations SET how_to_celebrate = 'Attend interfaith events, learn about different religions, promote understanding and tolerance' WHERE name = 'World Religion Day';
UPDATE global_celebrations SET how_to_celebrate = 'Participate in community service, learn about civil rights history, attend memorial events' WHERE name = 'Martin Luther King Jr. Day';
UPDATE global_celebrations SET how_to_celebrate = 'Support education initiatives, donate school supplies, volunteer to tutor, advocate for education access' WHERE name = 'International Day of Education';
UPDATE global_celebrations SET how_to_celebrate = 'Enjoy Australian BBQ, watch fireworks, attend community events, celebrate Australian culture' WHERE name = 'Australia Day';
UPDATE global_celebrations SET how_to_celebrate = 'Attend memorial services, educate yourself about the Holocaust, combat antisemitism' WHERE name = 'International Holocaust Remembrance Day';

UPDATE global_celebrations SET how_to_celebrate = 'Watch for the groundhog''s prediction, enjoy seasonal foods, celebrate with friends' WHERE name = 'Groundhog Day';
UPDATE global_celebrations SET how_to_celebrate = 'Wear orange ribbons, donate to cancer research, share survivor stories, promote early detection' WHERE name = 'World Cancer Day';
UPDATE global_celebrations SET how_to_celebrate = 'Order pizza with friends, try making homemade pizza, support local pizzerias' WHERE name = 'National Pizza Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn about evolution, visit natural history museums, read Darwin''s works' WHERE name = 'Darwin Day';
UPDATE global_celebrations SET how_to_celebrate = 'Exchange cards and gifts, enjoy romantic dinner, express love to those you care about' WHERE name = 'Valentine''s Day';
UPDATE global_celebrations SET how_to_celebrate = 'Perform random acts of kindness, pay it forward, volunteer, help strangers' WHERE name = 'Random Acts of Kindness Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn a new language, celebrate linguistic diversity, speak your mother tongue' WHERE name = 'International Mother Language Day';
UPDATE global_celebrations SET how_to_celebrate = 'Participate in scouting activities, learn about global issues, connect with scouts worldwide' WHERE name = 'World Thinking Day';

UPDATE global_celebrations SET how_to_celebrate = 'Visit wildlife reserves, donate to conservation, learn about endangered species, watch nature documentaries' WHERE name = 'World Wildlife Day';
UPDATE global_celebrations SET how_to_celebrate = 'Support women-owned businesses, attend women''s events, advocate for gender equality' WHERE name = 'International Women''s Day';
UPDATE global_celebrations SET how_to_celebrate = 'Eat pie, solve math problems, learn about π, share math jokes' WHERE name = 'Pi Day';
UPDATE global_celebrations SET how_to_celebrate = 'Wear green, enjoy Irish food and music, attend parades, celebrate Irish culture' WHERE name = 'St. Patrick''s Day';
UPDATE global_celebrations SET how_to_celebrate = 'Wear mismatched socks, learn about Down syndrome, support inclusion initiatives' WHERE name = 'World Down Syndrome Day';
UPDATE global_celebrations SET how_to_celebrate = 'Conserve water, fix leaks, learn about water issues, support clean water initiatives' WHERE name = 'World Water Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn about weather patterns, appreciate meteorologists, share weather photos' WHERE name = 'World Meteorological Day';
UPDATE global_celebrations SET how_to_celebrate = 'Turn off lights for one hour, raise environmental awareness, reduce energy consumption' WHERE name = 'Earth Hour';

UPDATE global_celebrations SET how_to_celebrate = 'Play pranks on friends and family, enjoy comedy, laugh together (keep it harmless!)' WHERE name = 'April Fools'' Day';
UPDATE global_celebrations SET how_to_celebrate = 'Wear blue, learn about autism, support autism organizations, promote acceptance' WHERE name = 'World Autism Awareness Day';
UPDATE global_celebrations SET how_to_celebrate = 'Read children''s books, donate books to schools, support literacy programs' WHERE name = 'International Children''s Book Day';
UPDATE global_celebrations SET how_to_celebrate = 'Get a health checkup, exercise, learn about health issues, support healthcare workers' WHERE name = 'World Health Day';
UPDATE global_celebrations SET how_to_celebrate = 'Adopt a pet, volunteer at shelters, spoil your pets, share pet photos' WHERE name = 'National Pet Day';
UPDATE global_celebrations SET how_to_celebrate = 'Plant trees, clean up litter, reduce plastic use, participate in environmental activities' WHERE name = 'Earth Day';
UPDATE global_celebrations SET how_to_celebrate = 'Read books, visit libraries, support authors, share book recommendations' WHERE name = 'World Book Day';
UPDATE global_celebrations SET how_to_celebrate = 'Watch penguin documentaries, donate to penguin conservation, learn about Antarctic wildlife' WHERE name = 'World Penguin Day';
UPDATE global_celebrations SET how_to_celebrate = 'Take a dance class, attend performances, dance with friends, share dance videos' WHERE name = 'International Dance Day';

UPDATE global_celebrations SET how_to_celebrate = 'Attend May Day festivals, support workers'' rights, celebrate spring with outdoor activities' WHERE name = 'May Day';
UPDATE global_celebrations SET how_to_celebrate = 'Share jokes and laughter, watch comedy shows, attend laughter yoga sessions' WHERE name = 'World Laughter Day';
UPDATE global_celebrations SET how_to_celebrate = 'Watch Star Wars movies, dress as characters, share favorite quotes, host themed parties' WHERE name = 'Star Wars Day';
UPDATE global_celebrations SET how_to_celebrate = 'Update passwords, enable two-factor authentication, learn about cybersecurity' WHERE name = 'World Password Day';
UPDATE global_celebrations SET how_to_celebrate = 'Thank firefighters, donate to fire departments, learn fire safety, honor fallen heroes' WHERE name = 'International Firefighters Day';
UPDATE global_celebrations SET how_to_celebrate = 'Donate blood, support Red Cross activities, volunteer for humanitarian causes' WHERE name = 'World Red Cross Day';
UPDATE global_celebrations SET how_to_celebrate = 'Spend time with mom, give gifts and cards, cook her favorite meal, express gratitude' WHERE name = 'Mother''s Day';
UPDATE global_celebrations SET how_to_celebrate = 'Visit museums, attend free exhibitions, support local museums, share museum photos' WHERE name = 'International Museum Day';
UPDATE global_celebrations SET how_to_celebrate = 'Plant bee-friendly flowers, avoid pesticides, support beekeepers, learn about pollination' WHERE name = 'World Bee Day';
UPDATE global_celebrations SET how_to_celebrate = 'Enjoy tea ceremonies, try different teas, learn about tea culture, visit tea gardens' WHERE name = 'International Tea Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn about turtle conservation, support protection efforts, visit aquariums' WHERE name = 'World Turtle Day';

UPDATE global_celebrations SET how_to_celebrate = 'Enjoy dairy products, learn about milk nutrition, support local dairy farmers' WHERE name = 'World Milk Day';
UPDATE global_celebrations SET how_to_celebrate = 'Spend quality time with parents, express appreciation, help with household tasks' WHERE name = 'Global Day of Parents';
UPDATE global_celebrations SET how_to_celebrate = 'Reduce waste, plant trees, participate in cleanups, adopt eco-friendly habits' WHERE name = 'World Environment Day';
UPDATE global_celebrations SET how_to_celebrate = 'Visit beaches, clean up ocean trash, learn about marine life, reduce plastic use' WHERE name = 'World Ocean Day';
UPDATE global_celebrations SET how_to_celebrate = 'Donate blood, thank donors, organize blood drives, raise awareness about blood donation' WHERE name = 'World Blood Donor Day';
UPDATE global_celebrations SET how_to_celebrate = 'Spend time with dad, give gifts and cards, enjoy activities together, express love' WHERE name = 'Father''s Day';
UPDATE global_celebrations SET how_to_celebrate = 'Practice yoga, attend classes, meditate, share yoga benefits, host group sessions' WHERE name = 'International Yoga Day';
UPDATE global_celebrations SET how_to_celebrate = 'Attend concerts, play instruments, share music, support musicians, enjoy diverse genres' WHERE name = 'World Music Day';
UPDATE global_celebrations SET how_to_celebrate = 'Connect with friends, send messages, plan hangouts, celebrate friendship bonds' WHERE name = 'International Day of Friendship';

UPDATE global_celebrations SET how_to_celebrate = 'Share jokes, watch comedy, laugh with friends, host joke-telling competitions' WHERE name = 'International Joke Day';
UPDATE global_celebrations SET how_to_celebrate = 'Watch UFO documentaries, stargaze, discuss extraterrestrial life, share UFO stories' WHERE name = 'World UFO Day';
UPDATE global_celebrations SET how_to_celebrate = 'Attend fireworks displays, BBQ with family, watch parades, celebrate American independence' WHERE name = 'Independence Day (USA)';
UPDATE global_celebrations SET how_to_celebrate = 'Indulge in chocolate treats, make chocolate desserts, visit chocolate shops, share with others' WHERE name = 'World Chocolate Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn about population issues, support family planning, discuss sustainable development' WHERE name = 'World Population Day';
UPDATE global_celebrations SET how_to_celebrate = 'Use emojis in messages, share favorite emojis, learn emoji meanings, play emoji games' WHERE name = 'World Emoji Day';
UPDATE global_celebrations SET how_to_celebrate = 'Play chess, attend tournaments, teach chess to beginners, solve chess puzzles' WHERE name = 'International Chess Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn about international justice, support human rights, advocate for accountability' WHERE name = 'World Day for International Justice';
UPDATE global_celebrations SET how_to_celebrate = 'Spend time with friends, exchange friendship bracelets, plan friend activities' WHERE name = 'International Friendship Day';

UPDATE global_celebrations SET how_to_celebrate = 'Try craft beers, visit breweries, learn about brewing, enjoy responsibly with friends' WHERE name = 'International Beer Day';
UPDATE global_celebrations SET how_to_celebrate = 'Spoil your cats, adopt cats, volunteer at shelters, share cat photos online' WHERE name = 'International Cat Day';
UPDATE global_celebrations SET how_to_celebrate = 'Donate to elephant conservation, learn about elephants, support anti-poaching efforts' WHERE name = 'World Elephant Day';
UPDATE global_celebrations SET how_to_celebrate = 'Support youth programs, mentor young people, celebrate youth achievements' WHERE name = 'International Youth Day';
UPDATE global_celebrations SET how_to_celebrate = 'Donate to humanitarian organizations, volunteer, thank humanitarian workers' WHERE name = 'World Humanitarian Day';
UPDATE global_celebrations SET how_to_celebrate = 'Take photos, share photography, learn photography skills, visit exhibitions' WHERE name = 'World Photography Day';
UPDATE global_celebrations SET how_to_celebrate = 'Adopt dogs, volunteer at shelters, spoil your dogs, share dog photos' WHERE name = 'International Dog Day';

UPDATE global_celebrations SET how_to_celebrate = 'Cook with coconuts, learn about coconut farming, try coconut products' WHERE name = 'World Coconut Day';
UPDATE global_celebrations SET how_to_celebrate = 'Donate to charities, volunteer, perform acts of charity, support causes you care about' WHERE name = 'International Day of Charity';
UPDATE global_celebrations SET how_to_celebrate = 'Read books, support literacy programs, donate books, volunteer to teach reading' WHERE name = 'International Literacy Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn about mental health, reach out to struggling individuals, share crisis hotline info' WHERE name = 'World Suicide Prevention Day';
UPDATE global_celebrations SET how_to_celebrate = 'Enjoy more chocolate treats, make chocolate recipes, share chocolate gifts' WHERE name = 'International Chocolate Day';
UPDATE global_celebrations SET how_to_celebrate = 'Participate in democratic processes, learn about democracy, advocate for voting rights' WHERE name = 'International Day of Democracy';
UPDATE global_celebrations SET how_to_celebrate = 'Talk like a pirate all day, watch pirate movies, dress as pirates, have fun' WHERE name = 'International Talk Like a Pirate Day';
UPDATE global_celebrations SET how_to_celebrate = 'Express gratitude to others, keep a gratitude journal, share appreciation' WHERE name = 'World Gratitude Day';
UPDATE global_celebrations SET how_to_celebrate = 'Travel to new places, support local tourism, explore your own city, share travel stories' WHERE name = 'World Tourism Day';
UPDATE global_celebrations SET how_to_celebrate = 'Get heart health checkups, exercise, eat healthy, learn about cardiovascular health' WHERE name = 'World Heart Day';

UPDATE global_celebrations SET how_to_celebrate = 'Enjoy coffee, try new coffee varieties, visit coffee shops, support coffee farmers' WHERE name = 'International Coffee Day';
UPDATE global_celebrations SET how_to_celebrate = 'Smile more, perform acts of kindness, share positivity, make others smile' WHERE name = 'World Smile Day';
UPDATE global_celebrations SET how_to_celebrate = 'Thank teachers, give appreciation gifts, support education, share teacher stories' WHERE name = 'World Teachers'' Day';
UPDATE global_celebrations SET how_to_celebrate = 'Adopt animals, donate to shelters, volunteer for animal welfare, share animal stories' WHERE name = 'World Animal Day';
UPDATE global_celebrations SET how_to_celebrate = 'Check in on mental health, seek support if needed, reduce stigma, practice self-care' WHERE name = 'World Mental Health Day';
UPDATE global_celebrations SET how_to_celebrate = 'Support girls'' education, advocate for girls'' rights, mentor young girls' WHERE name = 'International Day of the Girl Child';
UPDATE global_celebrations SET how_to_celebrate = 'Donate to food banks, reduce food waste, support sustainable agriculture' WHERE name = 'World Food Day';
UPDATE global_celebrations SET how_to_celebrate = 'Cook special meals, thank chefs, try new recipes, support local restaurants' WHERE name = 'International Chefs Day';
UPDATE global_celebrations SET how_to_celebrate = 'Dress in costumes, carve pumpkins, trick-or-treat, attend Halloween parties' WHERE name = 'Halloween';

UPDATE global_celebrations SET how_to_celebrate = 'Try vegan meals, learn about plant-based nutrition, share vegan recipes' WHERE name = 'World Vegan Day';
UPDATE global_celebrations SET how_to_celebrate = 'Advocate for justice, support accountability for crimes against journalists' WHERE name = 'International Day to End Impunity';
UPDATE global_celebrations SET how_to_celebrate = 'Perform kind acts, help others, spread positivity, encourage kindness' WHERE name = 'World Kindness Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn about diabetes, get health screenings, support diabetes research' WHERE name = 'World Diabetes Day';
UPDATE global_celebrations SET how_to_celebrate = 'Support student organizations, mentor students, celebrate educational achievements' WHERE name = 'International Students Day';
UPDATE global_celebrations SET how_to_celebrate = 'Watch meaningful TV programs, discuss media impact, support quality programming' WHERE name = 'World Television Day';
UPDATE global_celebrations SET how_to_celebrate = 'Share a thanksgiving meal, express gratitude, help those in need, spend time with family' WHERE name = 'Thanksgiving';

UPDATE global_celebrations SET how_to_celebrate = 'Wear red ribbons, learn about HIV/AIDS, support prevention and treatment programs' WHERE name = 'World AIDS Day';
UPDATE global_celebrations SET how_to_celebrate = 'Promote accessibility, support disability rights, learn about disabilities' WHERE name = 'International Day of Persons with Disabilities';
UPDATE global_celebrations SET how_to_celebrate = 'Volunteer for causes, thank volunteers, recognize volunteer contributions' WHERE name = 'International Volunteer Day';
UPDATE global_celebrations SET how_to_celebrate = 'Learn about human rights, advocate for rights, support human rights organizations' WHERE name = 'Human Rights Day';
UPDATE global_celebrations SET how_to_celebrate = 'Go hiking, learn about mountain ecosystems, support mountain conservation' WHERE name = 'International Mountain Day';
UPDATE global_celebrations SET how_to_celebrate = 'Reconnect with friends, send friendship messages, plan get-togethers' WHERE name = 'International Day of Friendship';
UPDATE global_celebrations SET how_to_celebrate = 'Attend church services, exchange gifts, spend time with family, enjoy festive meals' WHERE name = 'Christmas';
UPDATE global_celebrations SET how_to_celebrate = 'Give gifts to service workers, donate to charity, enjoy leftover festivities' WHERE name = 'Boxing Day';
UPDATE global_celebrations SET how_to_celebrate = 'Attend parties, watch countdown, make resolutions, celebrate with loved ones' WHERE name = 'New Year''s Eve';