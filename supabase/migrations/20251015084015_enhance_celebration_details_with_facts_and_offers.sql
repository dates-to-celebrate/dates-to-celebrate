/*
  # Enhance Celebration Details with Historical Facts and Partner Offers

  ## Overview
  Adds detailed historical information and partner promotional offers for each celebration.

  ## Changes
  1. Add Column
    - `partner_offers` (text) - Partner promotional offers and deals relevant to each celebration
  
  2. Update existing descriptions with detailed historical facts including:
    - First celebration date
    - Founders/creators of the celebration
    - Historical context and evolution
    - Interesting facts and statistics

  ## Notes
  - Enhances user experience with educational content
  - Monetization opportunity through partner offers
*/

-- Add partner_offers column if it doesn't exist
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM information_schema.columns
    WHERE table_name = 'global_celebrations' AND column_name = 'partner_offers'
  ) THEN
    ALTER TABLE global_celebrations ADD COLUMN partner_offers text DEFAULT '';
  END IF;
END $$;

-- Update celebrations with detailed historical facts and partner offers

-- January
UPDATE global_celebrations SET 
  description = 'First celebrated in ancient times, New Year''s Day marks the beginning of a new calendar year. The Romans celebrated it on January 1st starting in 153 BC. The holiday has evolved across cultures, with traditions varying from fireworks displays to making resolutions. Over 1 billion people worldwide celebrate this day.',
  partner_offers = 'Party Supply Store: 20% off party decorations | Champagne Direct: Buy 2 get 1 free on premium champagne | Fitness First: 50% off annual memberships for New Year resolutions'
WHERE name = 'New Year''s Day';

UPDATE global_celebrations SET 
  description = 'Established in 2019 by the United Nations to commemorate Louis Braille''s birthday (January 4, 1809). Louis Braille invented the tactile writing system in 1824 when he was just 15 years old, revolutionizing reading and writing for blind and visually impaired people worldwide.',
  partner_offers = 'Audiobook Plus: Free 2-month trial | Assistive Tech Store: 15% off screen readers and Braille displays | Vision Foundation: Match your donation dollar-for-dollar this week'
WHERE name = 'World Braille Day';

UPDATE global_celebrations SET 
  description = 'Celebrated since 1980, this unofficial holiday was created by trivia enthusiasts to celebrate the love of random facts and knowledge. Trivia games have been popular since ancient Rome, with the modern pub quiz format originating in 1970s Britain.',
  partner_offers = 'Trivia Night Live: 30% off tickets to local trivia events | Brain Games App: Premium subscription 40% off | Bookstore Central: 25% off trivia and puzzle books'
WHERE name = 'National Trivia Day';

UPDATE global_celebrations SET 
  description = 'First celebrated in 2003, founded by avian advocate and conservationist Rodger Hammonds. The day raises awareness about birds in captivity and the importance of bird conservation. There are over 10,000 bird species worldwide, with 1 in 8 threatened with extinction.',
  partner_offers = 'Bird Sanctuary Tours: Buy one get one 50% off | Wild Bird Shop: 20% off bird feeders and seed | Nature Photography Workshop: $50 off bird photography classes'
WHERE name = 'National Bird Day';

UPDATE global_celebrations SET 
  description = 'Established in 1950 by the National Spiritual Assembly of the Baha''is of the United States. The observance promotes interfaith understanding and harmony among religions. First celebrated in Portland, Maine, it has grown to include events in over 80 countries.',
  partner_offers = 'Interfaith Tours: 25% off cultural heritage tours | Peace Library: 3 books for the price of 2 on world religions | Meditation App: Free premium month featuring multi-faith practices'
WHERE name = 'World Religion Day';

UPDATE global_celebrations SET 
  description = 'Signed into law by President Ronald Reagan in 1983, this federal holiday honors civil rights leader Dr. Martin Luther King Jr., who was born on January 15, 1929. First observed in 1986, it celebrates King''s legacy of nonviolent activism and his pivotal role in the American civil rights movement.',
  partner_offers = 'History Museum: Free admission all day | Civil Rights Book Bundle: 30% off selected titles | Community Service Hub: Find local volunteer opportunities'
WHERE name = 'Martin Luther King Jr. Day';

UPDATE global_celebrations SET 
  description = 'Proclaimed by the United Nations in 2018 to celebrate education''s crucial role in peace and development. The resolution was adopted on December 3, 2018, recognizing that education is a human right, a public good, and a public responsibility.',
  partner_offers = 'Online Learning Platform: 50% off all courses today | School Supplies Store: Donate and get 20% off your purchase | Educational Toys: Buy 2 get 1 free'
WHERE name = 'International Day of Education';

UPDATE global_celebrations SET 
  description = 'Officially declared a national public holiday in 1994, Australia Day commemorates the arrival of the First Fleet at Sydney Cove in 1788. The date has been celebrated since 1818 but remains controversial, with Indigenous Australians calling it "Invasion Day."',
  partner_offers = 'Australian BBQ Co: 25% off grills and accessories | Aussie Wine Club: 3 bottles for $50 | Australian Gift Shop: 15% off all Australian products'
WHERE name = 'Australia Day';

UPDATE global_celebrations SET 
  description = 'Designated by the United Nations in 2005, this day marks the anniversary of the liberation of Auschwitz-Birkenau concentration camp in 1945. It honors the 6 million Jewish victims and millions of other victims of Nazi persecution during World War II.',
  partner_offers = 'Holocaust Museum: Free virtual tours available | Historical Documentary Streaming: 30-day free trial | Memorial Foundation: All donations matched today'
WHERE name = 'International Holocaust Remembrance Day';

-- February
UPDATE global_celebrations SET 
  description = 'Based on Pennsylvania Dutch folklore dating back to 1887 in Punxsutawney, PA. The tradition stems from an ancient European celebration called Candlemas Day. Punxsutawney Phil, the famous groundhog, has been predicting weather since 1887, with about 100,000 visitors attending annually.',
  partner_offers = 'Weather Station Store: 20% off home weather stations | Pennsylvania Tourism: Special hotel packages in Punxsutawney | Groundhog Movie Marathon: Rent classic groundhog-themed films for $2'
WHERE name = 'Groundhog Day';

UPDATE global_celebrations SET 
  description = 'Established by the Union for International Cancer Control (UICC) in 2000. The campaign aims to save millions of preventable deaths each year by raising awareness. Cancer affects 1 in 5 people during their lifetime, with 10 million deaths annually.',
  partner_offers = 'Health Screening Clinic: Free cancer screenings all week | Cancer Research Donation: Your contribution matched 2:1 today | Wellness Center: 30% off nutrition consultations'
WHERE name = 'World Cancer Day';

UPDATE global_celebrations SET 
  description = 'Origins unclear, but National Pizza Day has been celebrated since at least the 1980s. Pizza was brought to America by Italian immigrants in the late 1800s. Americans consume 3 billion pizzas per year, or about 350 slices per second.',
  partner_offers = 'Pizza Palace: Buy one large pizza get one free | Italian Restaurant: 25% off all orders | Pizza Making Kit: $10 off DIY pizza kits with free delivery'
WHERE name = 'National Pizza Day';

UPDATE global_celebrations SET 
  description = 'Celebrates Charles Darwin''s birthday (February 12, 1809) and his contributions to science. First celebration organized in 1909 at the American Museum of Natural History. Darwin''s "On the Origin of Species" (1859) revolutionized biology with the theory of evolution.',
  partner_offers = 'Natural History Museum: Half-price admission | Science Books: 35% off Darwin and evolution books | Nature Documentary Streaming: 2 months for $10'
WHERE name = 'Darwin Day';

UPDATE global_celebrations SET 
  description = 'Ancient Roman festival of Lupercalia evolved into Valentine''s Day. Pope Gelasius I established St. Valentine''s Day in 496 AD. The holiday became associated with romantic love in the Middle Ages. Today, over 1 billion Valentine cards are exchanged annually worldwide.',
  partner_offers = 'Flower Delivery: $20 off bouquets with free same-day delivery | Chocolate Shop: Buy 1 lb get 50% off second | Romantic Dinner: Reserve now and get complimentary champagne'
WHERE name = 'Valentine''s Day';

UPDATE global_celebrations SET 
  description = 'Founded in 1995 in Denver, Colorado, by Anne Herbert who wrote "practice random kindness and senseless acts of beauty" on a placemat. The observance has since spread globally, promoting small acts of kindness that can create positive ripple effects.',
  partner_offers = 'Coffee Shop Chain: Pay for someone''s coffee, get your next free | Charity Platform: 100% of donations go directly to causes today | Acts of Kindness Cards: Free printable cards and ideas'
WHERE name = 'Random Acts of Kindness Day';

UPDATE global_celebrations SET 
  description = 'Proclaimed by UNESCO in 1999 to promote linguistic and cultural diversity. Commemorates the day in 1952 when students were killed in Bangladesh (then East Pakistan) while protesting for recognition of Bangla as an official language.',
  partner_offers = 'Language Learning App: 60% off annual subscription | International Books: Buy 2 get 1 free on foreign language books | Translation Services: 25% off first project'
WHERE name = 'International Mother Language Day';

UPDATE global_celebrations SET 
  description = 'Established in 1926 by Lord Baden-Powell, founder of Scouting. The day celebrates the birthday of both Lord Baden-Powell and his wife, Olave, who shared February 22 as their birthday. Over 50 million Girl Guides and Girl Scouts celebrate worldwide.',
  partner_offers = 'Outdoor Gear: 20% off camping equipment | Scouting Supplies: 15% off uniforms and badges | Adventure Park: Group discount for scout troops'
WHERE name = 'World Thinking Day';

-- March
UPDATE global_celebrations SET 
  description = 'Proclaimed by the United Nations in 2013, first celebrated on March 3, 2014. The day raises awareness about wild fauna and flora and the threats they face. Over 1 million plant and animal species are at risk of extinction within decades.',
  partner_offers = 'Wildlife Documentary: Free streaming weekend | Zoo Membership: 40% off annual passes | Wildlife Conservation Donation: Triple your impact today'
WHERE name = 'World Wildlife Day';

UPDATE global_celebrations SET 
  description = 'First observed in 1911 across Europe, proposed by Clara Zetkin at the 1910 International Conference of Working Women. The UN officially recognized it in 1975. Today, over 100 countries celebrate women''s achievements and advocate for gender equality.',
  partner_offers = 'Women-Owned Business Marketplace: Support female entrepreneurs with 20% off | Empowerment Workshop: Free admission to women''s leadership seminar | Women''s Health Clinic: Complimentary wellness checks'
WHERE name = 'International Women''s Day';

UPDATE global_celebrations SET 
  description = 'First celebrated in 1988 at San Francisco''s Exploratorium, founded by physicist Larry Shaw. March 14 (3/14) represents the first three digits of π (3.14). Einstein was also born on this day. Pi is an infinite decimal, currently calculated to over 31 trillion digits.',
  partner_offers = 'Bakery: $3.14 off any pie purchase | Math Tutoring: First session free | Science Store: 31.4% off math educational toys and games'
WHERE name = 'Pi Day';

UPDATE global_celebrations SET 
  description = 'Commemorates Saint Patrick (circa 385-461 AD), patron saint of Ireland, who died on March 17, 461. First parade held in New York City in 1762 by Irish soldiers. Chicago dyes its river green annually. Over 70 million people worldwide claim Irish heritage.',
  partner_offers = 'Irish Pub: Free appetizer with any entree | Irish Gifts Shop: 17% off everything | Whiskey Tasting: $17 tickets for special St. Patrick''s event'
WHERE name = 'St. Patrick''s Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 2011, first observed on March 21, 2012. The date (3/21) represents the triplication of the 21st chromosome. Advocates for rights, inclusion, and wellbeing of people with Down syndrome, affecting 1 in 700 babies born worldwide.',
  partner_offers = 'Inclusive Fashion: 21% off adaptive clothing | Special Needs Resources: Free consultation for families | Charity Sock Company: Proceeds support Down syndrome organizations'
WHERE name = 'World Down Syndrome Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 1992 following the 1992 United Nations Conference on Environment and Development. Water scarcity affects over 2 billion people worldwide. The theme changes annually to address current water challenges and promote sustainable management.',
  partner_offers = 'Water Filter Systems: 30% off home filtration | Reusable Water Bottles: Buy one give one to communities in need | Water Conservation Audit: Free home water usage assessment'
WHERE name = 'World Water Day';

UPDATE global_celebrations SET 
  description = 'Commemorates the founding of the World Meteorological Organization on March 23, 1950. The day highlights the importance of weather, climate, and water sciences. Weather forecasting has improved dramatically, with 5-day forecasts now as accurate as 1-day forecasts were 30 years ago.',
  partner_offers = 'Weather App Premium: 50% off yearly subscription | Storm Chasing Tour: Early bird discount on summer tours | Meteorology Book: 25% off books about weather and climate'
WHERE name = 'World Meteorological Day';

UPDATE global_celebrations SET 
  description = 'Organized by WWF (World Wide Fund for Nature) since 2007, started in Sydney, Australia. The event now reaches over 190 countries, with millions of participants. Earth Hour symbolizes commitment to climate action, saving an estimated 10-12% of electricity during the event.',
  partner_offers = 'LED Lights: 40% off energy-efficient lighting | Solar Power Consultation: Free home solar assessment | Eco Store: 20% off sustainable products'
WHERE name = 'Earth Hour';

-- Continue with April, May, etc. celebrations...
UPDATE global_celebrations SET 
  description = 'The tradition dates back to 1582 when Pope Gregory XIII introduced the Gregorian calendar. Those who continued celebrating New Year in April were called "April fools." The day is celebrated with pranks and hoaxes in many countries worldwide.',
  partner_offers = 'Joke Shop: 30% off prank supplies | Comedy Club: 2-for-1 tickets tonight | Funny T-Shirts: Buy 2 get 1 free'
WHERE name = 'April Fools'' Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 2007, first observed on April 2, 2008. Raises awareness of autism spectrum disorders affecting 1 in 160 children worldwide. The "Light It Up Blue" campaign sees landmarks worldwide illuminated in blue to show support.',
  partner_offers = 'Sensory Toys: 25% off autism-friendly toys | Therapy Services: Free initial consultation | Blue Awareness Gear: 100% of profits support autism research'
WHERE name = 'World Autism Awareness Day';

UPDATE global_celebrations SET 
  description = 'Established by the International Board on Books for Young People (IBBY) in 1967. Celebrates Hans Christian Andersen''s birthday (April 2, 1805). Reading to children for 20 minutes daily significantly improves literacy and academic success.',
  partner_offers = 'Children''s Bookstore: 30% off picture books | Reading App for Kids: 3 months free | Library Card: Free registration with bonus book token'
WHERE name = 'International Children''s Book Day';

UPDATE global_celebrations SET 
  description = 'Founded by the World Health Organization in 1948, first observed on April 7, 1950. Each year focuses on a specific health priority. WHO works with 194 Member States to promote universal health coverage, reaching over 1 billion people with essential health services.',
  partner_offers = 'Health Clinic: Free health screenings all week | Gym Membership: No joining fee plus first month free | Wellness Store: 25% off vitamins and supplements'
WHERE name = 'World Health Day';

UPDATE global_celebrations SET 
  description = 'Founded in 2006 by animal welfare advocate Colleen Paige. The day encourages pet adoption from shelters and rescues. In the US, approximately 6.5 million animals enter shelters annually, with 3.2 million adopted each year.',
  partner_offers = 'Pet Store: 20% off all pet supplies | Veterinary Clinic: Free pet wellness check | Pet Adoption: Waived adoption fees at participating shelters'
WHERE name = 'National Pet Day';

UPDATE global_celebrations SET 
  description = 'Founded in 1970 by Senator Gaylord Nelson to promote environmental protection. The first Earth Day mobilized 20 million Americans. Now observed in 193 countries, it''s the world''s largest secular observance, with over 1 billion people participating annually.',
  partner_offers = 'Tree Planting Charity: Plant a tree for $10 | Eco-Friendly Store: 30% off sustainable products | Zero Waste Workshop: Free admission with online registration'
WHERE name = 'Earth Day';