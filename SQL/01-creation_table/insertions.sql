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

