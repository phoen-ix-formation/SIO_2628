DROP TABLE IF EXISTS produits;
DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS allergenes;
DROP TABLE IF EXISTS ingredients;
DROP TABLE IF EXISTS gammes;

CREATE TABLE gammes (
    id_gamme INT AUTO_INCREMENT PRIMARY KEY,
    libelle_gamme VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE ingredients (
    id_ingredient INT AUTO_INCREMENT PRIMARY KEY,
    libelle_ingredient VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE allergenes (
    id_allergene INT AUTO_INCREMENT PRIMARY KEY,
    libelle_allergene VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE clients (
    id_client INT AUTO_INCREMENT PRIMARY KEY,
    nom_client VARCHAR(160) NOT NULL,
    prenom_client VARCHAR(160),
    courriel VARCHAR(160) NOT NULL UNIQUE,
    code_postal VARCHAR(10),
    ville VARCHAR(160),
    date_inscription DATE NOT NULL
);

CREATE TABLE produits (
    reference VARCHAR(10) PRIMARY KEY,
    nom_produit VARCHAR(120) NOT NULL,
    prix_ttc DECIMAL(6,2) NOT NULL,
    poids_g INT,
    description TEXT,
    statut VARCHAR(12) NOT NULL DEFAULT 'actif',
    id_gamme INT NOT NULL,
    
    CONSTRAINT fk_produit_gamme FOREIGN KEY (id_gamme) REFERENCES gammes(id_gamme)
);

