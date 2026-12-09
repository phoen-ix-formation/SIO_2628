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
