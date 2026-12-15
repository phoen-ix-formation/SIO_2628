INSERT INTO gammes (libelle_gamme)
VALUES ("Accessoires"),
	   ("Baumes et soins"),
       ("Coffrets cadeaux"),
       ("Savons saponifiés à froid"),
       ("Shampoings solides"),
       ("Soins du visage");

INSERT INTO produits (reference, nom_produit, prix_ttc, poids_g, id_gamme)
VALUES ("SAV-001", "Savon à l'huile d'olive", 6.50, 100, 4);

ALTER TABLE produits
MODIFY statut ENUM("actif", "rupture", "saisonnier", "retire") NOT NULL DEFAULT "actif";

UPDATE commandes SET canal = "en_ligne" WHERE id_commande = 1;

ALTER TABLE commandes
MODIFY canal ENUM("boutique", "marche", "revendeur", "en_ligne") NOT NULL;

ALTER TABLE produits
    MODIFY prix_ttc DECIMAL(6,2) UNSIGNED NOT NULL,
    MODIFY poids_g INT UNSIGNED;
    
ALTER TABLE lignes_commande
	MODIFY quantite INT UNSIGNED NOT NULL,
    MODIFY prix_unitaire DECIMAL(6,2) UNSIGNED NOT NULL;

ALTER TABLE avis
	MODIFY note TINYINT(5) UNSIGNED NOT NULL;