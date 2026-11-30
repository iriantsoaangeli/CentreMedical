-- Contrainte pour date de deces 

ALTER TABLE personne ADD CONSTRAINT chk_date_deces CHECK (date_deces IS NULL OR date_deces > date_naissance);


-- Colonne numero telephone sur une personne , nullable 

ALTER TABLE personne ADD COLUMN numero_telephone VARCHAR(20) DEFAULT NULL;

-- =====================================================================
-- Donnees de test
-- Les FK sont resolues par email / libelle pour ne pas dependre des id SERIAL
-- =====================================================================

-- Roles
INSERT INTO role (libelle) VALUES
    ('patient'),
    ('medecin');

-- Specialites
INSERT INTO specialite (libelle) VALUES
    ('Generaliste'),
    ('Pediatrie'),
    ('Cardiologie'),
    ('Dermatologie'),
    ('Gynecologie');

-- Personnes : medecins
INSERT INTO personne (nom, prenom, date_naissance, email, sexe, date_deces, adresse, matrimoine, numero_telephone) VALUES
    ('Rakoto',       'Jean',     '1975-03-12', 'jean.rakoto@centremedical.mg',      'M', NULL, 'Lot II A 45 Analakely, Antananarivo',   'marie',   '0341234567'),
    ('Rasoanirina',  'Hanta',    '1982-07-25', 'hanta.rasoanirina@centremedical.mg', 'F', NULL, 'Lot IVG 12 Ankorondrano, Antananarivo', 'marie',   '0329876543'),
    ('Andrianarivo', 'Tiana',    '1979-11-02', 'tiana.andrianarivo@centremedical.mg','M', NULL, 'Lot VB 8 Ivandry, Antananarivo',        'divorce', '0335551122'),
    ('Ravelonjato',  'Mialy',    '1988-01-30', 'mialy.ravelonjato@centremedical.mg', 'F', NULL, 'Lot III M 3 Ambohijatovo, Antananarivo', NULL,     '0347778899');

-- Personnes : patients
INSERT INTO personne (nom, prenom, date_naissance, email, sexe, date_deces, adresse, matrimoine, numero_telephone) VALUES
    ('Randria',       'Faly',      '1990-05-14', 'faly.randria@gmail.com',        'M', NULL,         'Lot 67 Ampefiloha, Antananarivo',     'marie',   '0341112233'),
    ('Razafy',        'Noro',      '1985-09-08', 'noro.razafy@gmail.com',         'F', NULL,         'Lot 12 Isotry, Antananarivo',         'divorce', '0324445566'),
    ('Rabe',          'Toky',      '2015-02-20', 'toky.rabe@gmail.com',           'M', NULL,         'Lot 5 Andravoahangy, Antananarivo',   NULL,      NULL),
    ('Rasoa',         'Lalao',     '1950-12-01', 'lalao.rasoa@gmail.com',         'F', NULL,         'Lot 23 Mahamasina, Antananarivo',     'veuf',    '0336667788'),
    ('Rajaonarison',  'Hery',      '1942-06-17', 'hery.rajaonarison@gmail.com',   'M', '2025-08-10', 'Lot 9 Antanimena, Antananarivo',      'marie',   NULL),
    ('Ramanantsoa',   'Fanja',     '1998-04-03', 'fanja.ramanantsoa@gmail.com',   'F', NULL,         NULL,                                  NULL,      '0349990011'),
    ('Rakotomalala',  'Mamy',      '1970-10-22', 'mamy.rakotomalala@gmail.com',   'M', NULL,         'Lot 41 Behoririka, Antananarivo',     'marie',   '0321239876'),
    ('Rahariniaina',  'Voahangy',  '2019-08-11', 'voahangy.rahariniaina@gmail.com','F', NULL,        'Lot 2 Ankadifotsy, Antananarivo',     NULL,      NULL);

-- Medecins
INSERT INTO medecin (personne_id, id_specialite)
SELECT p.id, s.id FROM personne p, specialite s
WHERE (p.email, s.libelle) IN (
    ('jean.rakoto@centremedical.mg',       'Generaliste'),
    ('hanta.rasoanirina@centremedical.mg', 'Pediatrie'),
    ('tiana.andrianarivo@centremedical.mg','Cardiologie'),
    ('mialy.ravelonjato@centremedical.mg', 'Dermatologie')
);

-- Patients (medecin resolu par l'email de la personne medecin)
INSERT INTO patient (personne_id, date_inscription, id_medecin)
SELECT pp.id, v.date_inscription::DATE, m.id
FROM (VALUES
    ('faly.randria@gmail.com',          '2024-01-15', 'jean.rakoto@centremedical.mg'),
    ('noro.razafy@gmail.com',           '2024-03-02', 'mialy.ravelonjato@centremedical.mg'),
    ('toky.rabe@gmail.com',             '2024-06-20', 'hanta.rasoanirina@centremedical.mg'),
    ('lalao.rasoa@gmail.com',           '2023-11-05', 'tiana.andrianarivo@centremedical.mg'),
    ('hery.rajaonarison@gmail.com',     '2022-09-14', 'tiana.andrianarivo@centremedical.mg'),
    ('fanja.ramanantsoa@gmail.com',     '2025-02-10', 'jean.rakoto@centremedical.mg'),
    ('mamy.rakotomalala@gmail.com',     '2025-07-01', 'jean.rakoto@centremedical.mg'),
    ('voahangy.rahariniaina@gmail.com', '2026-10-18', 'hanta.rasoanirina@centremedical.mg')
) AS v(email_patient, date_inscription, email_medecin)
JOIN personne pp ON pp.email = v.email_patient
JOIN personne pm ON pm.email = v.email_medecin
JOIN medecin m   ON m.personne_id = pm.id;

-- Utilisateurs (mots de passe en clair : a remplacer par des hash quand l'auth sera en place)
INSERT INTO usr (username, password, role_id)
SELECT v.username, v.password, r.id
FROM (VALUES
    ('jrakoto',    'medecin123', 'medecin'),
    ('hrasoanirina','medecin123', 'medecin'),
    ('frandria',   'patient123', 'patient'),
    ('nrazafy',    'patient123', 'patient')
) AS v(username, password, libelle)
JOIN role r ON r.libelle = v.libelle;
