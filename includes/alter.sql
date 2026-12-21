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


/* create column to hold links to frog images*/
ALTER TABLE Species
    ADD COLUMN Images VARCHAR(500);

/*changing images that didn't work*/
UPDATE Species
    SET Images = 'Green_and_Black.png'
    WHERE speciesID = 3;

UPDATE Species
    SET Images = 'African_Clawed_Frog.png'
    WHERE speciesID = 9;

UPDATE Species
    SET Images = 'Northern_Lepoard_Frog.png'
    WHERE speciesID = 12;

UPDATE Species
    SET Images = 'Panamanian_Golden_Frog.png'
    WHERE speciesID = 16;

UPDATE Species
    SET Images = 'Lemur_Leaf_Frog.png'
    WHERE speciesID = 17;


/*create 3 wrong answers into Questions tables*/
ALTER TABLE Questions
    CHANGE COLUMN answers correct VARCHAR(500) NOT NULL,
    ADD COLUMN wrong1 VARCHAR(500) NOT NULL,
    ADD COLUMN wrong2 VARCHAR(500) NOT NULL,
    ADD COLUMN wrong3 VARCHAR(500) NOT NULL;

