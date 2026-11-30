-- Contrainte pour date de deces 

ALTER TABLE personne ADD CONSTRAINT chk_date_deces CHECK (date_deces IS NULL OR date_deces > date_naissance);


-- Colonne numero telephone sur une personne , nullable 

ALTER TABLE personne ADD COLUMN numero_telephone VARCHAR(20) DEFAULT NULL;