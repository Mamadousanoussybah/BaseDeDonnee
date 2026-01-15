CREATE DATABASE BDCommandeGRXXX;
USE BDCommandeGRXXX;

CREATE TABLE Client (
ID_Client INT PRIMARY KEY AUTO_INCREMENT,
NOM VARCHAR(50) NOT NULL,
PRENOM VARCHAR(50) NOT NULL,
EMAIL VARCHAR(50) UNIQUE NOT NULL,
TELEPHONE VARCHAR(60) NOT NULL,
ADRESSE TEXT NOT NULL
);

 INSERT INTO Client (NOM, PRENOM, EMAIL, TELEPHONE, ADRESSE)
 VALUES
 ('Diallo','Rachid','diallo@gmail.com','625458596','122 henri bourassa,Chicoutimi'),
 ('Gellazca','Le chercheur', 'gellazca02@gmail.com', '625138545', '226 rue avenue,Montreal'),
 ('Keita','Mady', 'keita95@gmail.com', '664404441', '162 rue saint vincent ,Laval'),
 ('Barry','Oumou', 'barry55@gmail.com', '621221669', '695 rue belanger, Montreal'),
 ('Bah','Sanoussy', 'bah95@gmail.com', '0656789012', '3 place Bellecour, Lille');
 SELECT * FROM Client ;

SELECT * FROM Client WHERE NOM LIKE '%B%';

 CREATE TABLE Commande(
ID_Commande INT PRIMARY KEY AUTO_INCREMENT,
ID_Client INT,
DATE_Commande DATE NOT NULL,
STATUT ENUM('En attente', 'Expédiée', 'Livrée') DEFAULT 'En attente',
FOREIGN KEY(ID_Client) REFERENCES Client(Id_Client) ON DELETE CASCADE
 );
 
 INSERT INTO Commande (ID_Client, DATE_Commande, STATUT) 
VALUES
(1, '2024-02-01', 'Expédiée'),
(2, '2024-02-03', 'En attente'),
(3, '2024-02-05', 'Livrée'),
(4, '2024-02-06', 'Expédiée'),
(5, '2024-02-07', 'En attente');

SELECT * FROM Commande;
SELECT * FROM Commande WHERE STATUT LIKE 'En attente';
 
 CREATE TABLE Produit (
 ID_Produit INT PRIMARY KEY AUTO_INCREMENT,
 NOM_Produit VARCHAR(50) NOT NULL,
 DESCRIPTION VARCHAR(210) NOT NULL,
 PRIX DECIMAL (10,5) NOT NULL,
 STOCK INT NOT NULL
 );
 
INSERT INTO Produit (NOM_Produit, DESCRIPTION, PRIX, STOCK) 
VALUES
('Ordinateur portable HP', 'Un excellent ordinateur HP', 899.99, 20),
('Smartphone Samsung Galaxy', 'Un téléphone performant', 599.99, 30),
('Tablette iPad Air', 'Une tablette légère et puissante', 499.99, 15),
('Casque Bluetooth Sony', 'Casque avec une bonne autonomie', 149.99, 40),
('Clavier mécanique Logitech', 'Un clavier de gamer', 89.99, 50);

SELECT * FROM Produit;

SELECT * FROM Produit WHERE DESCRIPTION  LIKE '%Un téléphone performant%';
 
-- Création de la table ProduitCommande
CREATE TABLE ProduitCommande (
    ID_Commande INT,
    ID_Produit INT,
    QUANTITE INT NOT NULL,
    PRIX_UNITAIRE DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (ID_Commande, ID_Produit),
    FOREIGN KEY (ID_Commande) REFERENCES Commande(ID_Commande) ON DELETE CASCADE,
    FOREIGN KEY (ID_Produit) REFERENCES Produit(ID_Produit) ON DELETE CASCADE
);

-- Insertion des commandes de produits
INSERT INTO ProduitCommande (ID_Commande, ID_Produit, QUANTITE, PRIX_UNITAIRE)
VALUES
    (1, 1, 2, 899.99),
    (1, 3, 1, 499.99),
    (2, 2, 1, 599.99),
    (2, 4, 3, 149.99),
    (3, 5, 2, 89.99),
    (4, 1, 1, 899.99),
    (5, 3, 2, 499.99),
    (5, 2, 1, 599.99);

-- Vérification des commandes de produits
SELECT * FROM ProduitCommande;

-- Requête pour afficher les commandes contenant un iPad Air
SELECT c.ID_Commande, c.DATE_Commande, p.NOM_Produit, d.QUANTITE
FROM Commande c
JOIN ProduitCommande d ON c.ID_Commande = d.ID_Commande
JOIN Produit p ON d.ID_Produit = p.ID_Produit
WHERE p.NOM_Produit = 'Tablette iPad Air';

