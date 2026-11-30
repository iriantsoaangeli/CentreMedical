
-- Table tediavin ramose :
-- Etat civil , medecin , patient , role 


CREATE TABLE personne (
    id SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    date_naissance DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    sexe ENUM('M', 'F') NOT NULL,
    date_deces DATE DEFAULT NULL,
    adresse VARCHAR(255) DEFAULT NULL,
    matrimoine ENUM('divorce', 'marie', 'veuf') DEFAULT NULL,
);



CREATE TABLE role(
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL
) ;

CREATE TABLE specialite(
    id SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL
) ;

CREATE TABLE medecin(
    id SERIAL PRIMARY KEY,
    personne_id INT NOT NULL,
    id_specialite INT NOT NULL,
    CONSTRAINT fk_specialite FOREIGN KEY (specialite_id) REFERENCES specialite(id),
    FOREIGN KEY (personne_id) REFERENCES personne(id)
);

CREATE TABLE patient(
    id SERIAL PRIMARY KEY,
    personne_id INT NOT NULL,
    date_inscription DATE NOT NULL,
    id_medecin INT NOT NULL,
    CONSTRAINT fk_medecin FOREIGN KEY (id_medecin) REFERENCES medecin(id),
    FOREIGN KEY (personne_id) REFERENCES personne(id)
) ;


CREATE Table user(
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    role_id INT NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id)
);