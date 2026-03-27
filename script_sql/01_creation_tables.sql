CREATE TABLE Etudiant (
    id_etudiant SERIAL PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Formation (
    id_formation SERIAL PRIMARY KEY,
    nom_formation VARCHAR(50) NOT NULL,
    duree_prevue_h INTEGER NOT NULL
);

CREATE TABLE Intervenant (
    id_intervenant SERIAL PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL
);

CREATE TABLE Module (
    id_module SERIAL PRIMARY KEY,
    nom_module VARCHAR(50) NOT NULL,
    duree_h INTEGER NOT NULL,
    id_formation INTEGER NOT NULL,
    id_intervenant INTEGER,
    FOREIGN KEY (id_formation) REFERENCES Formation(id_formation) ON DELETE CASCADE,
    FOREIGN KEY (id_intervenant) REFERENCES Intervenant(id_intervenant) ON DELETE SET NULL
);

CREATE TABLE Inscription (
    id_etudiant INTEGER NOT NULL,
    id_formation INTEGER NOT NULL,
    statut VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_etudiant, id_formation),
    FOREIGN KEY (id_etudiant) REFERENCES Etudiant(id_etudiant) ON DELETE CASCADE,
    FOREIGN KEY (id_formation) REFERENCES Formation(id_formation) ON DELETE CASCADE
);

CREATE TABLE Evaluation (
    id_etudiant INTEGER NOT NULL,
    id_module INTEGER NOT NULL,
    note NUMERIC(4,2),
    PRIMARY KEY (id_etudiant, id_module),
    FOREIGN KEY (id_etudiant) REFERENCES Etudiant(id_etudiant) ON DELETE CASCADE,
    FOREIGN KEY (id_module) REFERENCES Module(id_module) ON DELETE CASCADE
);