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
