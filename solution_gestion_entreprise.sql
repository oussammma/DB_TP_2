-- ============================================
-- 1. CRÉATION DES TABLES
-- ============================================

-- Table DEPARTEMENT
CREATE TABLE DEPARTEMENT (
    idDepartement INT PRIMARY KEY AUTO_INCREMENT,
    nomDepartement VARCHAR(100) NOT NULL,
    localisation VARCHAR(150) NOT NULL
);

-- Table EQUIPE
CREATE TABLE EQUIPE (
    idEquipe INT PRIMARY KEY AUTO_INCREMENT,
    nomEquipe VARCHAR(100) NOT NULL,
    description TEXT,
    idDepartement INT NOT NULL,
    CONSTRAINT fk_equipe_departement 
        FOREIGN KEY (idDepartement) 
        REFERENCES DEPARTEMENT(idDepartement)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- Table EMPLOYE
CREATE TABLE EMPLOYE (
    idEmploye INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    poste VARCHAR(100) NOT NULL,
    salaire DECIMAL(10, 2) NOT NULL CHECK (salaire > 0),
    dateEmbauche DATE NOT NULL,
    idEquipe INT NOT NULL,
    CONSTRAINT fk_employe_equipe 
        FOREIGN KEY (idEquipe) 
        REFERENCES EQUIPE(idEquipe)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

-- Table PROJET
CREATE TABLE PROJET (
    idProjet INT PRIMARY KEY AUTO_INCREMENT,
    nomProjet VARCHAR(150) NOT NULL,
    budget DECIMAL(12, 2) NOT NULL CHECK (budget > 0),
    dateDebut DATE NOT NULL,
    dateFin DATE,
    CONSTRAINT chk_dates_projet 
        CHECK (dateFin IS NULL OR dateFin >= dateDebut)
);

-- Table TRAVAILLER_SUR
CREATE TABLE TRAVAILLER_SUR (
    idEmploye INT NOT NULL,
    idProjet INT NOT NULL,
    dateAffectation DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (idEmploye, idProjet),
    CONSTRAINT fk_travailler_employe 
        FOREIGN KEY (idEmploye) 
        REFERENCES EMPLOYE(idEmploye)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    CONSTRAINT fk_travailler_projet 
        FOREIGN KEY (idProjet) 
        REFERENCES PROJET(idProjet)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- ============================================
-- 2. REQUÊTES CRUD
-- ============================================

-- ----------------
-- INSERTION
-- ----------------
-- Requête pour ajouter un nouvel employé dans une équipe donnée

INSERT INTO EMPLOYE (nom, prenom, poste, salaire, dateEmbauche, idEquipe)
VALUES ('Alami', 'Mohammed', 'Développeur', 8500.00, '2024-01-15', 1);

-- Exemple avec vérification de l'existence de l'équipe
INSERT INTO EMPLOYE (nom, prenom, poste, salaire, dateEmbauche, idEquipe)
SELECT 'Benjelloun', 'Fatima', 'Chef de Projet', 12000.00, '2024-02-01', idEquipe
FROM EQUIPE
WHERE nomEquipe = 'Équipe Développement'
LIMIT 1;


-- ----------------
-- MISE À JOUR
-- ----------------
-- Requête pour changer le département auquel appartient une équipe

UPDATE EQUIPE
SET idDepartement = 2
WHERE idEquipe = 3;

-- Exemple avec le nom de l'équipe et du département
UPDATE EQUIPE
SET idDepartement = (
    SELECT idDepartement 
    FROM DEPARTEMENT 
    WHERE nomDepartement = 'Informatique'
)
WHERE nomEquipe = 'Équipe Backend';


-- ----------------
-- SUPPRESSION
-- ----------------
-- Requête pour supprimer un projet terminé

DELETE FROM PROJET
WHERE dateFin IS NOT NULL 
  AND dateFin < CURRENT_DATE;

-- Supprimer un projet spécifique terminé
DELETE FROM PROJET
WHERE idProjet = 5 
  AND dateFin IS NOT NULL 
  AND dateFin < CURRENT_DATE;


-- ----------------
-- CONSULTATION
-- ----------------
-- Requête pour lister tous les projets d'un employé donné,
-- avec les détails de son équipe et de son département

SELECT 
    e.idEmploye,
    e.nom,
    e.prenom,
    e.poste,
    p.idProjet,
    p.nomProjet,
    p.budget,
    p.dateDebut,
    p.dateFin,
    ts.dateAffectation,
    eq.idEquipe,
    eq.nomEquipe,
    eq.description AS descriptionEquipe,
    d.idDepartement,
    d.nomDepartement,
    d.localisation
FROM EMPLOYE e
INNER JOIN EQUIPE eq ON e.idEquipe = eq.idEquipe
INNER JOIN DEPARTEMENT d ON eq.idDepartement = d.idDepartement
LEFT JOIN TRAVAILLER_SUR ts ON e.idEmploye = ts.idEmploye
LEFT JOIN PROJET p ON ts.idProjet = p.idProjet
WHERE e.idEmploye = 1
ORDER BY p.dateDebut DESC;

-- Variante : Recherche par nom et prénom
SELECT 
    e.nom,
    e.prenom,
    p.nomProjet,
    p.dateDebut,
    p.dateFin,
    eq.nomEquipe,
    d.nomDepartement
FROM EMPLOYE e
INNER JOIN EQUIPE eq ON e.idEquipe = eq.idEquipe
INNER JOIN DEPARTEMENT d ON eq.idDepartement = d.idDepartement
LEFT JOIN TRAVAILLER_SUR ts ON e.idEmploye = ts.idEmploye
LEFT JOIN PROJET p ON ts.idProjet = p.idProjet
WHERE e.nom = 'Alami' AND e.prenom = 'Mohammed';