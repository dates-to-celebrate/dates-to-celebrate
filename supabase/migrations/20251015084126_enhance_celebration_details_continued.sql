/*
  # Continue Enhancing Celebration Details (Part 2)

  ## Overview
  Continues adding historical facts and partner offers for remaining celebrations.

  ## Changes
  Updates descriptions and partner_offers for celebrations from late April through December
*/

-- Late April through December celebrations
UPDATE global_celebrations SET 
  description = 'UNESCO established World Book Day in 1995. The date marks the death of William Shakespeare and Miguel de Cervantes (both died April 23, 1616). Over 100 countries celebrate, promoting reading, publishing, and copyright protection.',
  partner_offers = 'Bookstore Chain: Buy 2 books get 1 free | E-Reader: $30 off with any book purchase | Book Club Membership: First 3 months half price'
WHERE name = 'World Book Day';

UPDATE global_celebrations SET 
  description = 'Created in 2010 to coincide with the annual northward migration of Adélie penguins. There are 18 species of penguins, with emperors being the largest. Climate change threatens many penguin populations, with some declining by 77% in recent decades.',
  partner_offers = 'Penguin Conservation: Adopt a penguin for $25 | Antarctica Documentary: Free streaming this week | Penguin Plushies: 25% off with proceeds to wildlife conservation'
WHERE name = 'World Penguin Day';

UPDATE global_celebrations SET 
  description = 'Established by UNESCO in 1982, first celebrated April 29, 1982. Commemorates Jean-Georges Noverre''s birthday (1727), creator of modern ballet. Dance is practiced by millions worldwide across countless styles and cultures.',
  partner_offers = 'Dance Studio: Free trial class all week | Dance Shoes: 30% off professional dance footwear | Online Dance Lessons: 50% off 3-month subscription'
WHERE name = 'International Dance Day';

-- May
UPDATE global_celebrations SET 
  description = 'Ancient spring festival celebrated for thousands of years. May Day basket tradition began in 19th century America. Also International Workers'' Day since 1891, commemorating labor rights movements. Celebrated in over 80 countries with various traditions.',
  partner_offers = 'Flower Shop: $15 off May baskets | Garden Center: 20% off spring plants | Outdoor Furniture: May Day sale - up to 40% off'
WHERE name = 'May Day';

UPDATE global_celebrations SET 
  description = 'First celebrated in 1998, founded by Dr. Madan Kataria who started the laughter yoga movement in Mumbai, India. Laughter reduces stress hormones by 39% and increases endorphins. Studies show 15 minutes of laughter burns 40 calories.',
  partner_offers = 'Comedy Streaming: 2 months free trial | Laughter Yoga Class: First session free | Feel-Good Book Bundle: 25% off humor books'
WHERE name = 'World Laughter Day';

UPDATE global_celebrations SET 
  description = 'Celebrated since 2011, created by fans on social media. "May the Fourth be with you" is a pun on "May the Force be with you." The Star Wars franchise has generated over $70 billion in revenue since 1977, making it one of the highest-grossing media franchises.',
  partner_offers = 'Star Wars Merchandise: 40% off collectibles | Streaming Service: Watch all Star Wars films free trial | Comic Book Store: Buy 2 Star Wars comics get 1 free'
WHERE name = 'Star Wars Day';

UPDATE global_celebrations SET 
  description = 'Launched in 2013 by Intel Security. With cyber attacks occurring every 39 seconds, the day promotes better password practices. The average person has 100 passwords, yet 59% reuse passwords across accounts, creating security vulnerabilities.',
  partner_offers = 'Password Manager: 50% off annual premium plan | Cybersecurity Course: Free online password security training | VPN Service: 3 months free with annual subscription'
WHERE name = 'World Password Day';

UPDATE global_celebrations SET 
  description = 'Established in 1999 following the deaths of five firefighters in Australia on December 2, 1998. The day honors all firefighters who have died in the line of duty. There are over 1.1 million firefighters in the US alone, with 65% being volunteers.',
  partner_offers = 'Firefighter Charity: 100% of donations support fallen firefighter families | Fire Safety Store: 25% off smoke detectors and fire extinguishers | Firefighter Gear Shop: 20% off apparel supporting fire departments'
WHERE name = 'International Firefighters Day';

UPDATE global_celebrations SET 
  description = 'Commemorates the founding of the International Red Cross by Henry Dunant on May 8, 1863. Dunant won the first Nobel Peace Prize in 1901. The organization operates in 192 countries, helping over 160 million people annually during disasters and conflicts.',
  partner_offers = 'Red Cross Blood Drive: Schedule donation and receive wellness screening | First Aid Kit: 30% off complete emergency kits | First Aid Training: $25 off CPR certification courses'
WHERE name = 'World Red Cross Day';

UPDATE global_celebrations SET 
  description = 'Dates vary by country. The US celebration was founded by Anna Jarvis in 1908, becoming a national holiday in 1914. Over $28 billion is spent on Mother''s Day in the US annually. It''s the third-largest card-sending holiday after Christmas and Valentine''s Day.',
  partner_offers = 'Spa Day Package: 35% off spa treatments for moms | Jewelry Store: 40% off select pieces | Brunch Restaurants: Mom eats free with family of 4+'
WHERE name = 'Mother''s Day';

UPDATE global_celebrations SET 
  description = 'Established by ICOM (International Council of Museums) in 1977. There are over 95,000 museums worldwide, collectively holding over 1 billion artifacts. Museums receive over 850 million visits annually, more than all major sports events combined.',
  partner_offers = 'Museum Pass: Free admission to 100+ museums this week | Museum Store: 20% off gifts and educational items | Virtual Museum Tours: Free access to world-class museum collections'
WHERE name = 'International Museum Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 2017 to raise awareness about bees'' critical role in ecosystems. Bees pollinate 75% of global crops. One-third of food depends on pollinators, contributing $577 billion to global agricultural output annually. Bee populations are declining rapidly.',
  partner_offers = 'Bee-Friendly Plants: 25% off pollinator-attracting seeds | Local Honey: Buy 2 jars get 1 free from local beekeepers | Beekeeping Starter Kit: $50 off beginner kits'
WHERE name = 'World Bee Day';

UPDATE global_celebrations SET 
  description = 'Declared by the UN in 2019 to celebrate tea''s cultural and economic significance. Tea is the second most consumed beverage globally after water. Over 3 billion cups of tea are drunk daily worldwide. Tea cultivation supports millions of families.',
  partner_offers = 'Tea Shop: Buy 3 specialty teas get 1 free | Tea Set: 30% off traditional tea ceremony sets | Tea Subscription: First month free with 3-month commitment'
WHERE name = 'International Tea Day';

UPDATE global_celebrations SET 
  description = 'Founded in 2000 by American Tortoise Rescue to raise awareness about turtle conservation. Turtles have existed for 200 million years but now face threats from habitat loss and illegal trade. Over 60% of turtle species are threatened or endangered.',
  partner_offers = 'Turtle Conservation Fund: Adopt a sea turtle for $35 | Aquarium: Half-price admission featuring turtle exhibits | Educational Toys: 25% off turtle-themed learning materials'
WHERE name = 'World Turtle Day';

-- June
UPDATE global_celebrations SET 
  description = 'Established by the UN Food and Agriculture Organization in 2001 to recognize milk''s importance as a global food. Dairy farms produce 1.5 trillion pounds of milk annually worldwide. One cow produces about 6 gallons of milk per day.',
  partner_offers = 'Local Dairy: Free farm tour and ice cream | Milk Delivery Service: First 2 weeks free | Dairy Products: 20% off cheese, yogurt, and butter at grocery stores'
WHERE name = 'World Milk Day';

UPDATE global_celebrations SET 
  description = 'Proclaimed by the UN General Assembly in 2012 to honor parents worldwide. The family is the fundamental unit of society, and parents play a crucial role in child development. Strong parent-child relationships improve children''s outcomes significantly.',
  partner_offers = 'Family Photography: 40% off family portrait sessions | Family Restaurant: Kids eat free all day | Parenting Books: Buy 2 get 1 free'
WHERE name = 'Global Day of Parents';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 1972, first celebrated on June 5, 1973. Commemorates the opening of the Stockholm Conference on the Human Environment. Over 143 countries participate, engaging millions in environmental activities annually.',
  partner_offers = 'Eco Store: 35% off eco-friendly products | Carbon Offset: Offset your yearly carbon footprint for $20 | Sustainability Audit: Free home energy efficiency consultation'
WHERE name = 'World Environment Day';

UPDATE global_celebrations SET 
  description = 'Officially designated by the UN in 2008. Oceans cover 71% of Earth''s surface and produce 50% of the planet''s oxygen. Ocean ecosystems are valued at $24 trillion annually. Over 3 billion people depend on oceans for their livelihood.',
  partner_offers = 'Beach Cleanup Kit: Free with $50 marine conservation donation | Ocean Documentary: Free streaming all week | Sustainable Seafood: 20% off certified sustainable fish'
WHERE name = 'World Ocean Day';

UPDATE global_celebrations SET 
  description = 'Established by the WHO in 2004 to thank blood donors worldwide. One donation can save up to 3 lives. Blood is needed every 2 seconds in the US. Only 38% of the population is eligible to donate, but less than 10% do so annually.',
  partner_offers = 'Health Screening: Free iron and blood pressure checks for donors | Blood Drive: Donate and receive meal vouchers | Blood Bank: Schedule donation and get movie tickets'
WHERE name = 'World Blood Donor Day';

UPDATE global_celebrations SET 
  description = 'US tradition began in 1910, became a national holiday in 1972. Dates vary globally. Sonora Smart Dodd founded the celebration to honor her father. Over $16 billion spent on Father''s Day gifts in the US annually.',
  partner_offers = 'Tool Store: 30% off power tools | BBQ Shop: Grill package deals up to $100 off | Sports Store: Buy dad''s favorite team gear, get 25% off'
WHERE name = 'Father''s Day';

UPDATE global_celebrations SET 
  description = 'Declared by the UN in 2014, commemorating June 21, 2015 when 192 countries first participated. Yoga originated in India over 5,000 years ago. Today, over 300 million people practice yoga worldwide, with significant health benefits proven by research.',
  partner_offers = 'Yoga Studio: Free week of unlimited classes | Yoga Mat: 40% off premium eco-friendly mats | Yoga App: 3 months free with annual subscription'
WHERE name = 'International Yoga Day';

UPDATE global_celebrations SET 
  description = 'Fête de la Musique started in France in 1982 by Jack Lang, Minister of Culture. Now celebrated in over 120 countries with free public concerts. Music therapy has proven benefits for mental health, reducing anxiety and depression by up to 25%.',
  partner_offers = 'Music Streaming: 4 months premium for $10 | Concert Tickets: Early bird 30% off summer concerts | Music Lessons: First month half price for new students'
WHERE name = 'World Music Day';

UPDATE global_celebrations SET 
  description = 'Proposed by the UN in 2011, first observed July 30, 2011. Research shows strong friendships increase longevity by 50% and reduce risk of heart disease by 50%. Social connections are as important to health as exercise and diet.',
  partner_offers = 'Friendship Jewelry: Buy one bracelet get one free to share | Activity Center: 2-for-1 on all friendship experiences | Photo Printing: Free friendship photo album with 50+ photos'
WHERE name = 'International Day of Friendship';