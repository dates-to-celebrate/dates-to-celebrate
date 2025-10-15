/*
  # Final Enhancement of Celebration Details (Part 3 - Fixed)

  ## Overview
  Completes adding historical facts and partner offers for July through December celebrations.

  ## Changes
  Final updates for remaining celebrations with detailed facts and partner offers
*/

-- July through December
UPDATE global_celebrations SET 
  description = 'Origins unclear, but celebrated since at least the 1990s. Laughter therapy and joke-telling have ancient roots. Studies show laughing 100 times equals 15 minutes on an exercise bike. Humor reduces stress and strengthens the immune system.',
  partner_offers = 'Comedy Club: Half-price tickets | Joke Book Collection: 3 for $20 | Stand-Up Workshop: $40 off beginners comedy class'
WHERE name = 'International Joke Day';

UPDATE global_celebrations SET 
  description = 'Commemorates the alleged Roswell UFO incident on July 2, 1947. Over 50% of Americans believe intelligent alien life exists. Over 100,000 UFO sightings reported annually worldwide. The search for extraterrestrial intelligence continues scientifically.',
  partner_offers = 'Planetarium: 30% off cosmic shows | Telescope Store: $100 off beginner telescopes | Space Documentary: Free streaming marathon'
WHERE name = 'World UFO Day';

UPDATE global_celebrations SET 
  description = 'Commemorates July 4, 1776, when the Declaration of Independence was adopted. The holiday became federal in 1870. Americans consume 150 million hot dogs, 700 million pounds of chicken, and spend $7.5 billion on food and fireworks annually.',
  partner_offers = 'BBQ Supply: 40% off grills and accessories | Fireworks Store: Buy $50 get $20 free | American Flag Shop: 20% off all patriotic items'
WHERE name = 'Independence Day (USA)';

UPDATE global_celebrations SET 
  description = 'Celebrated since 2009, commemorating the birth date of Cadbury Chocolate. Chocolate consumption dates to 1900 BC in Mesoamerica. Today, over 7 million tons produced annually. Dark chocolate has heart health benefits when consumed in moderation.',
  partner_offers = 'Chocolate Factory Tour: 30% off tickets and free samples | Artisan Chocolates: Buy $30 get $10 free | Chocolate Making Class: Half-price workshop today'
WHERE name = 'World Chocolate Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 1989 to focus on population issues. World population reached 8 billion in 2022. Current growth rate is 1% annually. Sustainable development requires addressing population dynamics and resource management.',
  partner_offers = 'Family Planning Clinic: Free consultations all week | Global Health Charity: Donations matched 3:1 today | Demographics Documentary: Free educational streaming'
WHERE name = 'World Population Day';

UPDATE global_celebrations SET 
  description = 'Created in 2014 by Emojipedia founder Jeremy Burge. July 17 represents the calendar emoji on iOS. Over 3,500 emojis exist in Unicode. 92% of online users use emojis. Over 10 billion emojis sent daily on Facebook Messenger alone.',
  partner_offers = 'Emoji Merchandise: 30% off emoji-themed products | Custom Emoji Design: Create your own emoji for $10 | Phone Cases: Buy emoji case get screen protector free'
WHERE name = 'World Emoji Day';

UPDATE global_celebrations SET 
  description = 'Established by FIDE (World Chess Federation) in 1966, commemorating FIDE founding on July 20, 1924. Chess has existed for 1,500 years. Over 605 million adults play chess regularly. The number of possible chess games exceeds atoms in the observable universe.',
  partner_offers = 'Chess Set: 40% off premium wooden sets | Chess Lessons: First 3 online lessons for $30 | Chess Tournament: $10 entry with prizes'
WHERE name = 'International Chess Day';

UPDATE global_celebrations SET 
  description = 'Commemorates the adoption of the Rome Statute on July 17, 1998, establishing the International Criminal Court. The ICC pursues accountability for genocide, war crimes, and crimes against humanity in over 120 member countries.',
  partner_offers = 'International Law Course: Free webinar on global justice | Human Rights Books: 25% off legal and justice titles | Documentary Access: Free streaming of ICC documentaries'
WHERE name = 'World Day for International Justice';

UPDATE global_celebrations SET 
  description = 'Originally proposed in 1958 by Joyce Hall, founder of Hallmark Cards. The UN designated July 30 as International Day of Friendship in 2011. Strong friendships can increase happiness by 50% and reduce the risk of early death by 50%.',
  partner_offers = 'Restaurant: Bring a friend, both get 25% off | Friendship Experiences: 2-for-1 on activities and adventures | Photo Gifts: Free shipping on personalized friendship items'
WHERE name = 'International Friendship Day';

-- August
UPDATE global_celebrations SET 
  description = 'Founded in 2007 in California, now celebrated in over 207 countries. Beer is one of the oldest beverages, dating to 5,000 BC. There are over 100 beer styles. The craft beer industry has grown 400% in the past decade.',
  partner_offers = 'Brewery Tours: 30% off tours and tastings | Beer Making Kit: $25 off home brewing starter | Beer Club: First month free with subscription'
WHERE name = 'International Beer Day';

UPDATE global_celebrations SET 
  description = 'Created in 2002 by the International Fund for Animal Welfare. Cats have been domesticated for 10,000 years. Over 600 million domestic cats worldwide. Cat videos account for 15% of all internet traffic. Cats can reduce stress and lower blood pressure.',
  partner_offers = 'Pet Store: 25% off all cat supplies | Cat Adoption: Fees waived at participating shelters | Cat Grooming: Half-price grooming services'
WHERE name = 'International Cat Day';

UPDATE global_celebrations SET 
  description = 'Launched in 2012 by elephant conservation organizations. Elephants are highly intelligent, with excellent memory. African elephant populations declined 30% between 2007-2014. There are 3 species: African savanna, African forest, and Asian elephants.',
  partner_offers = 'Wildlife Safari: $200 off elephant conservation tours | Elephant Adoption: Sponsor an elephant for $50/year | Elephant Books: 30% off elephant photography and conservation books'
WHERE name = 'World Elephant Day';

UPDATE global_celebrations SET 
  description = 'Declared by the UN in 1999, first celebrated August 12, 2000. Over 1.8 billion young people aged 10-24 globally, the largest youth generation in history. Youth engagement is crucial for achieving sustainable development goals.',
  partner_offers = 'Youth Programs: Free registration for summer programs | Educational Platform: 50% off online courses for students under 25 | Sports Center: Youth memberships 40% off'
WHERE name = 'International Youth Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 2008 to honor humanitarian workers killed or injured in service. Since 1997, over 4,500 aid workers have been attacked, with 1,500+ killed. Humanitarian aid reaches over 100 million people annually in crisis zones.',
  partner_offers = 'Humanitarian Organizations: All donations matched dollar-for-dollar | Emergency Response Training: Free first aid for disasters course | Relief Fund: Give $25, provide meals for 10 people'
WHERE name = 'World Humanitarian Day';

UPDATE global_celebrations SET 
  description = 'Established by professional photographer Korske Ara in 1991. Photography was invented in 1826 by Joseph Nicéphore Niépce. Over 1.4 trillion photos taken annually. Smartphone cameras have democratized photography worldwide.',
  partner_offers = 'Photography Prints: 50% off professional photo printing | Camera Store: $150 off DSLR cameras | Photography Workshop: Half-price weekend intensive course'
WHERE name = 'World Photography Day';

UPDATE global_celebrations SET 
  description = 'Founded in 2004 by animal behaviorist Colleen Paige. Dogs were domesticated 15,000-40,000 years ago. Over 900 million dogs worldwide. Dog ownership reduces heart disease risk by 36% and can detect diseases like cancer.',
  partner_offers = 'Pet Store: 30% off dog supplies and toys | Dog Training: First 3 sessions for $99 | Dog Grooming Spa: Full service 40% off'
WHERE name = 'International Dog Day';

-- September
UPDATE global_celebrations SET 
  description = 'Established by the Asian and Pacific Coconut Community in 2009. Coconuts provide food, drink, oil, and materials for over 1 billion people. Called the tree of life, coconut palms have 360+ uses. The industry generates $10+ billion annually.',
  partner_offers = 'Coconut Products: 25% off coconut oil, water, and snacks | Tropical Restaurant: Free coconut dessert with meal | Beauty Store: Coconut skincare products buy 2 get 1 free'
WHERE name = 'World Coconut Day';

UPDATE global_celebrations SET 
  description = 'Declared by the UN in 2012 to commemorate Mother Teresa death on September 5, 1997. Charitable giving reached $485 billion in the US in 2021. Volunteering and charity work improve mental health and increase life satisfaction by 40%.',
  partner_offers = 'Charity Platform: Zero fees on all donations today | Volunteer Match: Find local opportunities to give back | Charity Shop: 100% of sales go to featured causes'
WHERE name = 'International Day of Charity';

UPDATE global_celebrations SET 
  description = 'Proclaimed by UNESCO in 1966, first celebrated in 1967. Currently, 773 million adults and youth lack basic literacy skills. Literacy is a human right and foundation for lifelong learning, impacting health, income, and social participation.',
  partner_offers = 'Literacy Program: Free tutoring for adults learning to read | Book Donation: Buy one book, donate one to literacy programs | E-Reader: $40 off with literacy app included free'
WHERE name = 'International Literacy Day';

UPDATE global_celebrations SET 
  description = 'Established by the International Association for Suicide Prevention in 2003, supported by WHO. Over 700,000 people die by suicide annually - one every 40 seconds. Suicide is preventable with timely, evidence-based interventions and support.',
  partner_offers = 'Mental Health App: Free premium access for 6 months | Counseling Services: First 3 sessions discounted 50% | Crisis Support Training: Free online certification course'
WHERE name = 'World Suicide Prevention Day';

UPDATE global_celebrations SET 
  description = 'Another celebration for chocolate lovers (complementing July 7). The global chocolate market is valued at $130+ billion. Switzerland has the highest per capita consumption at 19 pounds per person annually. Chocolate contains mood-boosting compounds.',
  partner_offers = 'Chocolate Subscription: First box free | Chocolate Tasting Event: 2-for-1 tickets | Chocolate Spa: 30% off chocolate-infused treatments'
WHERE name = 'International Chocolate Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 2007 to examine democracy state worldwide. 96 countries are democracies, representing 49% of the global population. Democratic governance requires free elections, rule of law, and citizen participation.',
  partner_offers = 'Civic Engagement Platform: Free voter registration assistance | Political Science Courses: 40% off democracy studies | Democracy Books: Buy 2 get 1 free'
WHERE name = 'International Day of Democracy';

UPDATE global_celebrations SET 
  description = 'Created in 1995 by John Baur and Mark Summers in Oregon. Started as a joke, it became a global phenomenon. Pirates of the Caribbean franchise boosted popularity. The day raises funds for various charities worldwide.',
  partner_offers = 'Costume Shop: 30% off pirate costumes and accessories | Pirate Ship Tours: $10 off tickets | Restaurant: Talk like a pirate get free appetizer'
WHERE name = 'International Talk Like a Pirate Day';

UPDATE global_celebrations SET 
  description = 'Founded in 1977 by the United Nations Meditation Group. Research shows gratitude practices increase happiness by 25%, improve sleep, and strengthen relationships. Keeping a gratitude journal for 21 days creates lasting positive changes.',
  partner_offers = 'Gratitude Journal: 35% off beautiful journals | Mindfulness App: 3 months free premium | Thankfulness Cards: Free printable gratitude cards'
WHERE name = 'World Gratitude Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN World Tourism Organization in 1980. Tourism accounts for 10% of global GDP and 1 in 10 jobs worldwide. International tourist arrivals reached 1.5 billion in 2019, generating $1.7 trillion in exports.',
  partner_offers = 'Travel Booking: $100 off international flights | Hotel Deals: Up to 40% off boutique hotels | Travel Insurance: 25% off annual coverage'
WHERE name = 'World Tourism Day';

UPDATE global_celebrations SET 
  description = 'Established by the World Heart Federation in 2000. Cardiovascular disease causes 17.9 million deaths annually - 31% of all deaths globally. 80% of premature heart disease is preventable through healthy lifestyle choices.',
  partner_offers = 'Heart Screening: Free cardiovascular health assessment | Gym Membership: Heart health program included free | Healthy Meal Delivery: First week 50% off heart-healthy meals'
WHERE name = 'World Heart Day';

-- October, November, December
UPDATE global_celebrations SET 
  description = 'Established by the International Coffee Organization in 2015, though celebrated informally since the 1980s. Coffee is the world second most traded commodity after oil. Over 2.25 billion cups consumed daily worldwide.',
  partner_offers = 'Coffee Shop: Buy one get one free | Coffee Subscription: First month $10 | Coffee Maker: 35% off premium espresso machines'
WHERE name = 'International Coffee Day';

UPDATE global_celebrations SET 
  description = 'First celebrated in 1999, founded by Harvey Ball, creator of the smiley face. Smiling releases endorphins, reduces stress, and can increase lifespan by 7 years. Smiling is contagious - seeing someone smile activates mirror neurons.',
  partner_offers = 'Dental Whitening: $100 off professional treatments | Photography: Free smile portrait session | Comedy Show: 2-for-1 tickets to spread smiles'
WHERE name = 'World Smile Day';

UPDATE global_celebrations SET 
  description = 'Established by UNESCO in 1994, first celebrated October 5, 1994. Honors teachers contributions to education and development. Over 70 million teachers worldwide. Teacher shortages affect 69 million students globally.',
  partner_offers = 'Teachers Store: 30% off classroom supplies | Restaurant: Teachers eat free with ID | Thank-a-Teacher: Free greeting cards and gift service'
WHERE name = 'World Teachers'' Day';

UPDATE global_celebrations SET 
  description = 'Celebrated since 1931, following an ecologists convention in Florence, Italy. Coincides with the feast day of St. Francis of Assisi, patron saint of animals. Over 8.7 million animal species exist, with extinction rates 1,000x faster than natural.',
  partner_offers = 'Animal Shelter: Adoption fees waived | Pet Insurance: First month free | Wildlife Documentary: Free streaming all week'
WHERE name = 'World Animal Day';

UPDATE global_celebrations SET 
  description = 'Established by the World Federation for Mental Health in 1992. Mental health conditions affect 1 in 4 people globally. Depression and anxiety cost the global economy $1 trillion annually. Treatment is effective but underfunded.',
  partner_offers = 'Therapy Sessions: Sliding scale fees available | Mental Health App: 6 months free premium | Wellness Retreat: Early bird 40% off'
WHERE name = 'World Mental Health Day';

UPDATE global_celebrations SET 
  description = 'Declared by the UN in 2011, first observed October 11, 2012. 1.1 billion girls worldwide face discrimination, violence, and unequal opportunities. Educated girls earn 25% more and are 6x less likely to marry as children.',
  partner_offers = 'Girls Education Fund: Donations provide school supplies | Empowerment Workshop: Free admission for girls | Book Bundle: 30% off books about inspiring women'
WHERE name = 'International Day of the Girl Child';

UPDATE global_celebrations SET 
  description = 'Established by the UN Food and Agriculture Organization in 1979. 828 million people face hunger worldwide. Food waste accounts for 8% of greenhouse gas emissions. One-third of all food produced is wasted.',
  partner_offers = 'Food Bank: Match donations 2:1 today | Meal Kit Service: First box free for new customers | Farmers Market: 20% bonus on purchases benefiting hunger relief'
WHERE name = 'World Food Day';

UPDATE global_celebrations SET 
  description = 'Launched by WorldChefs in 2004. Celebrates chefs role in feeding the world and promoting healthy eating. There are 13 million professional chefs worldwide. Chef profession is one of fastest growing careers globally.',
  partner_offers = 'Cooking Class: 50% off professional chef-led classes | Kitchen Store: 30% off chef knives and tools | Restaurant: Chef special menu 25% off'
WHERE name = 'International Chefs Day';

UPDATE global_celebrations SET 
  description = 'Originated from Celtic festival Samhain over 2,000 years ago. Irish immigrants brought Halloween to America in the 1840s. Americans spend $10+ billion annually on Halloween. Second highest grossing commercial holiday after Christmas.',
  partner_offers = 'Costume Store: 40% off all costumes and accessories | Candy: Buy $20 get $10 free | Halloween Party Supplies: 30% off decorations'
WHERE name = 'Halloween';

UPDATE global_celebrations SET 
  description = 'Founded by the UK Vegan Society in 1994 to commemorate its 50th anniversary. Veganism grew 600% in the US from 2014-2019. Plant-based food market expected to reach $162 billion by 2030.',
  partner_offers = 'Vegan Restaurant: 25% off all menu items | Plant-Based Meal Kit: First 2 deliveries half price | Vegan Cookbook: Buy 2 get 1 free'
WHERE name = 'World Vegan Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 2013 to address impunity for crimes against journalists. 1,200+ journalists killed in past decade. 87% of these murders remain unsolved. Press freedom is essential for democracy and human rights.',
  partner_offers = 'Journalism Support Fund: Donations protect at-risk journalists | News Subscription: 50% off annual digital access | Documentary: Free streaming on press freedom'
WHERE name = 'International Day to End Impunity';

UPDATE global_celebrations SET 
  description = 'Introduced in 1998 by the World Kindness Movement. Acts of kindness release oxytocin, reduce anxiety, and increase self-esteem. Kindness is contagious - witnessing kindness makes people 3x more likely to help others.',
  partner_offers = 'Coffee Shop: Buy kindness for next customer, get yours free | Kindness Challenge: Free app with daily kindness missions | Charity: Random acts gift cards available'
WHERE name = 'World Kindness Day';

UPDATE global_celebrations SET 
  description = 'Established in 1991 by the International Diabetes Federation and WHO. 537 million adults have diabetes (1 in 10). Number expected to reach 783 million by 2045. 90% of cases are type 2, largely preventable.',
  partner_offers = 'Health Screening: Free diabetes testing all week | Fitness Center: Diabetes management program 50% off | Healthy Food Delivery: First week free for diabetics'
WHERE name = 'World Diabetes Day';

UPDATE global_celebrations SET 
  description = 'Commemorates the 1939 Nazi attack on students in Prague. Honors students as agents of change. 258 million children and youth are out of school worldwide. Education is key to breaking poverty cycles.',
  partner_offers = 'Student Discounts: Extra 20% off at participating retailers | Study App: Premium features free for students | Online Courses: 60% off with valid student ID'
WHERE name = 'International Students Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 1996 to recognize television impact. Over 1.7 billion TV households worldwide. Average American watches 3+ hours daily. Streaming services revolutionizing television consumption patterns.',
  partner_offers = 'Streaming Services: 3 months for price of 1 | TV Sale: Up to 50% off smart TVs | Antenna: Free installation with purchase'
WHERE name = 'World Television Day';

UPDATE global_celebrations SET 
  description = 'US tradition since 1621 when Pilgrims and Native Americans shared harvest feast. Became national holiday in 1863 under President Lincoln. Americans consume 46 million turkeys, 80 million pounds of cranberries on Thanksgiving.',
  partner_offers = 'Grocery Store: Turkey and fixings bundle 30% off | Restaurant: Traditional Thanksgiving dinner $25/person | Pie Shop: Order 2 pies get 1 free'
WHERE name = 'Thanksgiving';

UPDATE global_celebrations SET 
  description = 'First commemorated in 1988, established by WHO and UNAIDS. 38.4 million people living with HIV globally. 25.4 million accessing treatment. AIDS-related deaths declined 52% since 2010 peak.',
  partner_offers = 'Health Clinic: Free HIV testing and counseling | Red Ribbon Campaign: 100% of merchandise sales to AIDS research | Support Group: Free resources and community'
WHERE name = 'World AIDS Day';

UPDATE global_celebrations SET 
  description = 'Proclaimed by the UN in 1992, first observed December 3, 1992. Over 1 billion people (15% of global population) live with disabilities. Accessibility and inclusion improve communities for everyone.',
  partner_offers = 'Accessibility Audit: Free home accessibility assessment | Adaptive Equipment: 25% off assistive devices | Inclusive Design Course: Free certification program'
WHERE name = 'International Day of Persons with Disabilities';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 1985. 140 million volunteers worldwide contribute $400+ billion in economic value annually. Volunteering improves mental health, builds skills, and strengthens communities.',
  partner_offers = 'Volunteer Platform: Find opportunities matching your interests | Corporate Volunteering: Free team building volunteer events | Volunteer Gear: 30% off branded apparel'
WHERE name = 'International Volunteer Day';

UPDATE global_celebrations SET 
  description = 'Commemorates adoption of Universal Declaration of Human Rights on December 10, 1948. Document translated into 500+ languages. Establishes fundamental rights for all people regardless of background.',
  partner_offers = 'Human Rights Course: Free online certification | Advocacy Tools: Free resources for activists | Human Rights Books: 35% off essential reading'
WHERE name = 'Human Rights Day';

UPDATE global_celebrations SET 
  description = 'Established by the UN in 2003. Mountains provide water for 50% of humanity and are home to 15% of global population. Climate change threatens mountain ecosystems and communities dependent on them.',
  partner_offers = 'Mountain Gear: 30% off hiking and climbing equipment | Mountain Tours: Early booking 25% off guided expeditions | Mountain Photography: Half-price workshop'
WHERE name = 'International Mountain Day';

UPDATE global_celebrations SET 
  description = 'December date complements June celebration. Strong friendships are linked to 50% increased survival rate, reduced stress, and improved overall wellbeing. Quality relationships matter more than quantity.',
  partner_offers = 'Experience Gifts: 2-for-1 on friend activities | Friendship Jewelry: Matching sets 40% off | Photo Books: Free shipping on friendship memory albums'
WHERE name = 'International Day of Friendship';

UPDATE global_celebrations SET 
  description = 'Celebrates birth of Jesus Christ around 4 BC, though exact date unknown. Modern Christmas traditions emerged in 19th century. Over 2 billion people celebrate. Americans spend average $1,000 on Christmas annually.',
  partner_offers = 'Gift Store: 35% off everything | Christmas Dinner: Reserve now, save 25% | Holiday Lights Tour: Family packages 40% off'
WHERE name = 'Christmas';

UPDATE global_celebrations SET 
  description = 'Originated in UK during Queen Victoria reign. Traditionally, servants received gift boxes from employers day after Christmas. Celebrated in Commonwealth countries. Popular shopping day with major sales.',
  partner_offers = 'Boxing Day Sales: Up to 70% off at major retailers | Online Shopping: Free shipping no minimum | Gift Cards: Buy $100 get $20 bonus'
WHERE name = 'Boxing Day';

UPDATE global_celebrations SET 
  description = 'Celebrations date back 4,000 years to ancient Babylon. Modern celebration with fireworks, parties, and countdown to midnight popularized globally. Times Square ball drop attracts 1 million people annually.',
  partner_offers = 'Party Supplies: 40% off decorations and favors | Restaurant: Prix fixe dinner with champagne toast | Hotels: New Year package deals available'
WHERE name = 'New Year''s Eve';