DROP TABLE IF EXISTS composer_coffret;
DROP TABLE IF EXISTS lignes_commande;
DROP TABLE IF EXISTS contenir;
DROP TABLE IF EXISTS composer;
DROP TABLE IF EXISTS avis;
DROP TABLE IF EXISTS commandes;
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

CREATE TABLE commandes (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATE NOT NULL,
    canal VARCHAR(12) NOT NULL,
    id_client INT, 								-- nullable, car commande sans client acceptée
    
    CONSTRAINT fk_commande_client FOREIGN KEY (id_client) REFERENCES clients(id_client)
);

CREATE TABLE avis (
    id_avis INT AUTO_INCREMENT PRIMARY KEY,
    note TINYINT(5) NOT NULL,
    commentaire TEXT,
    date_avis DATE NOT NULL,
    reference VARCHAR(10) NOT NULL,
    id_client INT,
    
    CONSTRAINT fk_avis_produit FOREIGN KEY (reference) REFERENCES produits(reference),
    CONSTRAINT fk_avis_client FOREIGN KEY (id_client) REFERENCES clients(id_client)
);

CREATE TABLE composer (
    reference VARCHAR(10),
    id_ingredient INT,
    
    PRIMARY KEY(reference, id_ingredient),
    CONSTRAINT fk_composer_produit FOREIGN KEY (reference) REFERENCES produits(reference),
    CONSTRAINT fk_composer_ingredient FOREIGN KEY (id_ingredient) REFERENCES ingredients(id_ingredient)
);

CREATE TABLE contenir (
    reference VARCHAR(10),
    id_allergene INT,
    
    PRIMARY KEY(reference, id_allergene),
    CONSTRAINT fk_contenir_produit FOREIGN KEY (reference) REFERENCES produits(reference),
    CONSTRAINT fk_contenir_allergene FOREIGN KEY (id_allergene) REFERENCES allergenes(id_allergene)
);

CREATE TABLE lignes_commande (
    id_commande INT,
    reference VARCHAR(10),
    quantite INT NOT NULL,
    prix_unitaire DECIMAL(6,2) NOT NULL,
    
    PRIMARY KEY(id_commande, reference),
    CONSTRAINT fk_lignes_commande_commande FOREIGN KEY (id_commande) REFERENCES commandes(id_commande),
    CONSTRAINT fk_lignes_commande_produit FOREIGN KEY (reference) REFERENCES produits(reference)
);

CREATE TABLE composer_coffret (
    reference_coffret VARCHAR(10),
    reference_produit VARCHAR(10),
    quantite INT NOT NULL DEFAULT 1,
    
    PRIMARY KEY(reference_coffret, reference_produit),
    CONSTRAINT fk_coffret_coffret FOREIGN KEY (reference_coffret) REFERENCES produits(reference),
    CONSTRAINT fk_coffret_produit FOREIGN KEY (reference_produit) REFERENCES produits(reference)
);