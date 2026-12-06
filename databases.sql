/**********************************************************
* All of my CREATE TABLES and INSERT INTO statements for my backend database
* Deals with both user data and general frog data
* Date of inital commit: 06.12.26
**********************************************************/

DROP TABLE IF EXISTS Maintenance_log, Feeding_log,
Quiz_scores, Questions, Pets, Favorites, Facts,
Care_guides, Users, Species, Habitats;

CREATE TABLE Habitats (
    habitatID INT AUTO_INCREMENT PRIMARY KEY,
    location VARCHAR(50) NOT NULL,
    temp_celsius INT NOT NULL,
    humidity INT NOT NULL,
    category VARCHAR(50) NOT NULL
);

CREATE TABLE Species (
    speciesID INT AUTO_INCREMENT PRIMARY KEY,
    name TEXT NOT NULL,
    lifespan_wild VARCHAR(10) NOT NULL,
    lifespan_captive VARCHAR(10) NOT NULL,
    diet TEXT NOT NULL,
    coloration TEXT NOT NULL,
    size_cm_male INT NOT NULL,
    size_cm_female INT NOT NULL,
    weight_grams_male INT NOT NULL,
    weight_grams_female INT NOT NULL,
    habitatID INT,
    FOREIGN KEY (habitatID) REFERENCES Habitats(habitatID)
);

CREATE TABLE Users (
    userID INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(25) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    dob DATE NOT NULL,
    first_name TEXT NOT NULL,
    surname VARCHAR(50)
);

CREATE TABLE Care_guides (
    guideID INT AUTO_INCREMENT PRIMARY KEY,
    speciesID INT,
    link VARCHAR(200) NOT NULL,
    FOREIGN KEY (speciesID) REFERENCES Species(speciesID)
);

CREATE TABLE Facts (
    factID INT AUTO_INCREMENT PRIMARY KEY,
    speciesID INT,
    fact VARCHAR(500),
    FOREIGN KEY (speciesID) REFERENCES Species(speciesID)
);

CREATE TABLE Favorites (
    favoriteID INT AUTO_INCREMENT PRIMARY KEY,
    userID INT,
    speciesID INT,
    FOREIGN KEY (userID) REFERENCES Users(userID),
    FOREIGN KEY (speciesID) REFERENCES Species(speciesID)
);

CREATE TABLE Pets (
    petID INT AUTO_INCREMENT PRIMARY KEY,
    userID INT,
    speciesID INT,
    name TEXT NOT NULL,
    age INT NOT NULL,
    FOREIGN KEY (userID) REFERENCES Users(userID),
    FOREIGN KEY (speciesID) REFERENCES Species(speciesID)
);

CREATE TABLE Questions (
    questionID INT AUTO_INCREMENT PRIMARY KEY,
    questions VARCHAR(500) NOT NULL
);

CREATE TABLE Quiz_scores (
    quizID INT AUTO_INCREMENT PRIMARY KEY,
    userID INT,
    questionsID INT,
    score INT,
    FOREIGN KEY (userID) REFERENCES Users(userID),
    FOREIGN KEY (questionsID) REFERENCES Questions(questionID)
);

CREATE TABLE Feeding_log (
    feeding_logID INT AUTO_INCREMENT PRIMARY KEY,
    petID INT,
    date DATE,
    amount_grams INT,
    type TEXT,
    supplement VARCHAR(50),
    FOREIGN KEY (petID) REFERENCES Pets(petID)
);

CREATE TABLE Maintenance_log (
    maintenance_logID INT AUTO_INCREMENT PRIMARY KEY,
    petID INT,
    date DATE NOT NULL,
    temp_celsius INT NOT NULL,
    humidity INT NOT NULL,
    last_cleaned DATE,
    FOREIGN KEY (petID) REFERENCES Pets(petID)
);


/* adding extra columns before insertion*/
ALTER TABLE Habitats
    DELETE COLUMN temp_celcius, humidity;

ALTER TABLE Species
    MODIFY lifespan_wild VARCHAR(30) NULL,
    MODIFY lifespan_captive VARCHAR(30) NULL,
    MODIFY size_cm_male DECIMAL(6,2) NULL,
    MODIFY size_cm_female DECIMAL(6,2) NULL,
    MODIFY weight_grams_male DECIMAL(8,2) NULL,
    MODIFY weight_grams_female DECIMAL(8,2) NULL,
    ADD COLUMN scentific_name VARCHAR(200),
    ADD COLUMN temp_celcius INT,
    ADD COLUMN humidity INT;


ALTER TABLE Questions
    ADD COLUMN answers VARCHAR(500);

/*insert real frog data alongside fake user data*/

INSERT INTO Habitats (location, category) 
VALUES
('Central America and southern Mexico', 'Tropical forest canopy'),
('Australia and southern New Guinea',  'Woodland and forest'),
('Central America and northwestern Colombia', 'Tropical rainforest floor'),
('Nicaragua, Costa Rica and Panama',  'Humid tropical forest'),
('Guiana Shield, northern South America', 'Tropical rainforest floor'),
('Northern South America',  'Tropical forest floor'),
('Southern Africa', 'Seasonal grassland and savanna'),
('Eastern North America', 'Freshwater ponds and lakes'),
('Southern Africa', 'Freshwater ponds and streams'),
('Europe and western Asia', 'Temperate woodland and wetlands'),
('Canada, Alaska and northern United States', 'Temperate and boreal woodland'),
('Canada and northern United States','Grassland and freshwater wetlands'),
('Cameroon and Equatorial Guinea','Fast-flowing forest rivers'),
('Eastern Madagascar','Rainforest and swamp forest'),
('Central-eastern Madagascar','Swampy pandanus forest'),
('Western-central Panama','Wet and dry forest streams'),
('Costa Rica, Panama and Colombia', 'Humid forest vegetation'),
('Eastern USA and southeastern Canada', 'Woodland near freshwater'),
('Southeastern United States', 'Vegetated freshwater wetlands'),
('Southeastern United States', 'Woodland and breeding ponds');

INSERT INTO Species (name, lifespan_wild, lifespan_captive, diet, 
coloration, size_cm_male, size_cm_female, weight_grams_male, weight_grams_female, habitatID, temp_celcius, humidity) 
VALUES
('Red-eyed tree frog (Agalychnis callidryas)', '5 years', '4.1 years average', 'Insects and other small invertebrates', 'Green, red eyes, orange feet and blue flanks', 5, 6.5, 10, 10, 1, 26, 70),
('White’s tree frog (Litoria caerulea)', "7 to 10 years", '21 years recorded', 'Moths, locusts and other insects', 'Green to blue-gray with pale belly', 8, 11, 55, 80, 2, 27,55),
('Green and black poison dart frog (Dendrobates auratus)', '3 to 10 years', '10 to 18 years', 'Small arthropods', 'Black with green or blue markings', 3, 4, 3 , 7, 3, 24, 85),
('Strawberry poison dart frog (Oophaga pumilio)', '3 to 7 years', '8 to 15 years', 'Ants, mites and other tiny arthropods', 'Often red with blue legs; many color forms', 2, 2, 1, 2, 4, 24, 90),
('Dyeing poison dart frog (Dendrobates tinctorius)', '4 to 6 years', '10 to 15 years', 'Small arthropods', 'Variable blue, yellow and black patterns', 4, 5, 4, 7, 5, 25, 90),
('Yellow-banded poison dart frog (Dendrobates leucomelas)', '5 to 7 years', '10 to 15 years', 'Small insects and other arthropods', 'Yellow and black bands or spots', 3.5, 4.5, 3, 4, 6, 24, 90),
('African bullfrog (Pyxicephalus adspersus)', '15 to 20 years', '25 to 40 years', 'Invertebrates and small vertebrates', 'Olive green with pale to yellow underside', 20, 10, 750, 250, 7, 26, 70),
('American bullfrog (Lithobates catesbeianus)', '7 to 9 years', '10 to 16 years', 'Insects, fish and other small animals', 'Green to brown with mottling', 14, 17, 400, 600, 8,23, 70),
('African clawed frog (Xenopus laevis)', '15 to 16 years', '15 to 30 years', 'Aquatic invertebrates and other animal prey', 'Mottled olive-brown or gray', 5.5, 12, 60, 200, 9, 22, NULL),
( 'Common frog (Rana temporaria)', '5  to 10 years', '10 to 18 years', 'Insects, worms and slugs', 'Brown, olive or reddish with dark eye patch', 7, 9, 18, 28, 10, 17, 70),
( 'Wood frog (Lithobates sylvaticus)', '3 to 5 years', '8 to 12 years', 'Terrestrial invertebrates', 'Brown or reddish with dark eye mask', 4.2, 7, 7, 15, 11, 17, 70),
( 'Northern leopard frog (Lithobates pipiens)', '2 to 5 years', '6 to 9 years', 'Insects and other small animals', 'Green or brown with dark round spots', 7, 9.5, 20, 55, 12, 22, 60),
( 'Goliath frog (Conraua goliath)', '10 to 15 years', '17 to 21 years', 'Invertebrates and other small animals', 'Greenish brown with pale underside', 27, 20, 2000, 2500, 13, 20, 85),
( 'False tomato frog (Dyscophus guineti)', '4 to 6 years', '6 to 10 years', 'Insects and other invertebrates', 'Males yellow-orange; females red-orange', 6.25, 9.5, 30, 110, 14, 23, 70),
( 'Golden mantella (Mantella aurantiaca)', '2 to 8 years', '5 to 12 years', 'Ants, termites and other small insects', 'Bright orange, yellow or red', 2, 2.8, 1.5, 2.5, 15, 22, 85),
( 'Panamanian golden frog (Atelopus zeteki)', NULL, '9 to 15 years', 'Insects and small invertebrates', 'Yellow with variable black markings', 4.15, 5.4, 7.5, 9.5, 16, 24, 80),
( 'Lemur leaf frog (Agalychnis lemur)', '5 to 7 years', '5 to 10 years', 'Insects and other small invertebrates', 'Yellow-green by day and brown at night', 3.5, 4.5, 2, 4, 17, 23, 70),
( 'Gray tree frog (Hyla versicolor)', '7 to 9 years', '7 to 10 years', 'Insects, spiders and other invertebrates', 'Variable gray, green or brown', 4.2, 4.9, 7, 10, 18, 23, 60),
( 'American green tree frog (Hyla cinerea)', '2 to 5 years', '6 to 10 years', 'Insects', 'Green with pale lateral stripe', 4, 6, 2.5, 4.5, 19, 25, 60),
( 'Barking tree frog (Hyla gratiosa)', '5 to 7 years', '7 to 12 years', 'Insects and other invertebrates', 'Green or brown with dark spots', 6, 6, 17, 25, 20, 24, 70);

INSERT INTO Care_guides (speciesID, link) 
VALUES
(1,'https://animaldiversity.org/accounts/Agalychnis_callidryas/'),
(2,'https://nationalzoo.si.edu/animals/whites-tree-frog'),
(3,'https://animaldiversity.org/accounts/Dendrobates_auratus/'),
(4,'https://animaldiversity.org/accounts/Oophaga_pumilio/'),
(5,'https://animaldiversity.org/accounts/Dendrobates_tinctorius/'),
(6,'https://animaldiversity.org/accounts/Dendrobates_leucomelas/'),
(7,'https://animaldiversity.org/accounts/Pyxicephalus_adspersus/'),
(8,'https://animaldiversity.org/accounts/Lithobates_catesbeianus/'),
(9,'https://animaldiversity.org/accounts/Xenopus_laevis/'),
(10,'https://animaldiversity.org/accounts/Rana_temporaria/'),
(11,'https://animaldiversity.org/accounts/Lithobates_sylvaticus/'),
(12,'https://animaldiversity.org/accounts/Lithobates_pipiens/'),
(13,'https://animaldiversity.org/accounts/Conraua_goliath/'),
(14,'https://nationalzoo.si.edu/animals/tomato-frog'),
(15,'https://nationalzoo.si.edu/animals/golden-mantella-frog'),
(16,'https://nationalzoo.si.edu/animals/panamanian-golden-frog'),
(17,'https://nationalzoo.si.edu/animals/lemur-leaf-frog'),
(18,'https://nationalzoo.si.edu/animals/gray-tree-frog'),
(19,'https://animaldiversity.org/accounts/Hyla_cinerea/'),
(20,'https://animaldiversity.org/accounts/Hyla_gratiosa/');

INSERT INTO Facts (speciesID, fact) 
VALUES
(1, 'Eggs are laid on vegetation above water.'),
(2, 'A recorded captive individual lived 21 years.'),
(3, 'Males carry tadpoles to water.'),
(4, 'Mothers feed tadpoles unfertilized eggs.'),
(5, 'The blue color form was historically called Dendrobates azureus.'),
(6, 'Dark bands may break into spots with age.'),
(7, 'It can survive dry periods underground in a protective cocoon.'),
(8, 'Adults can reach about 20 cm in body length.'),
(9, 'It lacks a tongue and has claws on three hind toes.'),
(10, 'It breeds in freshwater and occurs in Ireland.'),
(11, 'It can survive partial freezing during winter.'),
(12, 'Tadpoles mainly consume algae and other small food particles.'),
(13, 'It is the largest living frog species.'),
(14, 'Females are generally larger and redder than males.'),
(15, 'It is active during daylight.'),
(16, 'Males use arm waving as a visual signal.'),
(17, 'Eggs are deposited on leaves over water.'),
(18, 'Adhesive toe pads help it climb trees.'),
(19, 'Females tend to be larger than males.'),
(20, 'It may become dormant during hot, dry conditions.');

-- Demo accounts are intentionally disabled; replace password values with PHP password_hash() output before login testing.
INSERT INTO Users (username, password, dob, first_name, surname) 
VALUES
('pondpal', 'password', '2001-04-12', 'Avery', 'Reed'),
('mosskeeper', 'happyFrog234', '1998-09-21', 'Jamie', 'Brooks'),
('frogfan', 'OurH0use11', '2003-02-14', 'Casey', 'Hill'),
('lilypad', '123456', '2000-07-08', 'Morgan', 'Lane'),
('toadally', 'toadally', '2002-11-03', 'Riley', 'Green');

INSERT INTO Favorites (userID, speciesID) 
VALUES
(1, 1),
(1, 2),
(1, 13),
(2, 3),
(2, 5),
(2, 6),
(3, 7),
(3, 9),
(3, 14),
(4, 10),
(4, 11),
(4, 17),
(5, 15),
(5, 16),
(5, 18),
(5, 20);

INSERT INTO Pets (userID, speciesID, name, age) 
VALUES
(1, 2, 'Mochi', 2),
(1, 2, 'Pickle', 1),
(2, 3, 'Jade', 3),
(2, 5, 'Indigo', 2),
(3, 14, 'Tommy', 2),
(4, 1, 'Kiwi', 1),
(5, 6, 'Bumble', 2);

INSERT INTO Questions (questions, answers) 
VALUES
('Which frog species is native to Australia and southern New Guinea?', 'White’s tree frog'),
('Where do red-eyed tree frogs typically lay their eggs?','On vegetation above water'),
('What does a strawberry poison dart frog mother feed her tadpoles?','Unfertilized eggs'),
('Which frog is the largest living frog species?', 'Goliath frog'),
('Which frog can survive partial freezing in winter?', 'Wood frog'),
('Which frog lacks a tongue and has claws on three hind toes?', 'African clawed frog'),
('What is the native island of the golden mantella?', 'Madagascar'),
('Which frog uses arm waving as a visual communication signal?', 'Panamanian golden frog'),
('What is the main adult diet of White’s tree frogs?', 'Insects'),
('How does the lemur leaf frog change color at night?', 'Green to brown'),
('What helps gray tree frogs grip trees?', 'Adhesive toe pads'),
('Which frog may survive dry periods in an underground cocoon?', 'African bullfrog'),
('What is the common name of Rana temporaria?', 'Common frog'),
('What are the typical colors of a yellow-banded poison dart frog?', 'Yellow and black'),
('Which sex of the false tomato frog is generally redder?', 'Female');

INSERT INTO Quiz_scores (userID, questionsID, score) 
VALUES
(1, 1, 1),
(1, 2, 1),
(1, 3, 1),
(1, 4, 0),
(1, 5, 1),
(1, 6, 1),
(1, 7, 1),
(1, 8, 1),
(1, 9, 0),
(1, 10, 1),
(1, 11, 1),
(1, 12, 1),
(1, 13, 1),
(1, 14, 0),
(1, 15, 1),
(2, 1, 1),
(2, 2, 1),
(2, 3, 0),
(2, 4, 1),
(2, 5, 1),
(2, 6, 1),
(2, 7, 1),
(2, 8, 0),
(2, 9, 1),
(2, 10, 1),
(2, 11, 1),
(2, 12, 1),
(2, 13, 0),
(2, 14, 1),
(2, 15, 1),
(3, 1, 1),
(3, 2, 0),
(3, 3, 1),
(3, 4, 1),
(3, 5, 1),
(3, 6, 1),
(3, 7, 0),
(3, 8, 1),
(3, 9, 1),
(3, 10, 1),
(3, 11, 1),
(3, 12, 0),
(3, 13, 1),
(3, 14, 1),
(3, 15, 1),
(4, 1, 0),
(4, 2, 1),
(4, 3, 1),
(4, 4, 1),
(4, 5, 1),
(4, 6, 0),
(4, 7, 1),
(4, 8, 1),
(4, 9, 1),
(4, 10, 1),
(4, 11, 0),
(4, 12, 1),
(4, 13, 1),
(4, 14, 1),
(4, 15, 1),
(5, 1, 1),
(5, 2, 1),
(5, 3, 1),
(5, 4, 1),
(5, 5, 0),
(5, 6, 1),
(5, 7, 1),
(5, 8, 1),
(5, 9, 1),
(5, 10, 0),
(5, 11, 1),
(5, 12, 1),
(5, 13, 1),
(5, 14, 1),
(5, 15, 0);

INSERT INTO Feeding_log (petID, date, amount_grams, type, supplement) 
VALUES
(1, '2026-12-01', 5, 'Crickets', 'calcium'),
(1, '2026-12-04', 9, 'Crickets', NULL),
(2, '2026-12-01', 10, 'Crickets', 'calcium'),
(2, '2026-12-04', 3, 'Crickets', 'calcium'),
(3, '2026-12-01', 2, 'Fruit flies', NULL),
(3, '2026-12-04', 4, 'Fruit flies', NULL),
(4, '2026-12-01', 5, 'Fruit flies', 'calcium'),
(4, '2026-12-04', 8, 'Fruit flies', NULL),
(5, '2026-12-01', 3, 'Crickets', NULL),
(5, '2026-12-04', 3, 'Crickets', NULL),
(6, '2026-12-01', 5, 'Crickets', 'calcium'),
(6, '2026-12-04', 7, 'Crickets', NULL),
(7, '2026-12-01', 5, 'Fruit flies', 'calcium'),
(7, '2026-12-04', 8, 'Fruit flies', NULL);

INSERT INTO Maintenance_log (petID, date, temp_celsius, humidity, last_cleaned) VALUES
(1, '2026-12-02', 23, 70, '2026-12-01'),
(1, '2026-12-05', 23, 73, '2026-12-01'),
(2, '2026-12-02', 24, 73, '2026-12-01'),
(2, '2026-12-05', 24, 76, '2026-12-01'),
(3, '2026-12-02', 25, 76, '2026-12-01'),
(3, '2026-12-05', 25, 79, '2026-12-01'),
(4, '2026-12-02', 23, 79, '2026-12-01'),
(4, '2026-12-05', 23, 82, '2026-12-01'),
(5, '2026-12-02', 24, 82, '2026-12-01'),
(5, '2026-12-05', 24, 65, '2026-12-01'),
(6, '2026-12-02', 25, 65, '2026-12-01'),
(6, '2026-12-05', 25, 68, '2026-12-01'),
(7, '2026-12-02', 23, 68, '2026-12-01'),
(7, '2026-12-05', 23, 71, '2026-12-01');



