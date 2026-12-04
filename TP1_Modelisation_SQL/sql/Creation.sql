CREATE DATABASE GestionDB;
GO

USE GestionDB;
GO

CREATE TABLE Vendeur
(
    emp_id   NCHAR(10) NOT NULL,
    emp_name NCHAR(40) NULL,

    CONSTRAINT PK_Vendeur
        PRIMARY KEY (emp_id)
);
GO


CREATE TABLE Region
(
    reg_id   NCHAR(10) NOT NULL,
    reg_name NCHAR(20) NULL,

    CONSTRAINT PK_Region
        PRIMARY KEY (reg_id)
);
GO


CREATE TABLE Produit
(
    prod_id   NCHAR(10) NOT NULL,
    prod_name NCHAR(100) NULL,
    category  NCHAR(30) NULL,

    CONSTRAINT PK_Produit
        PRIMARY KEY (prod_id)
);
GO


CREATE TABLE Commande
(
    ord_id   NUMERIC(10,0) NOT NULL,
    emp_id   NCHAR(10) NULL,
    reg_id   NCHAR(10) NULL,
    ord_date DATE NULL,

    CONSTRAINT PK_Commande
        PRIMARY KEY (ord_id),

    CONSTRAINT FK_Commande_Vendeur
        FOREIGN KEY (emp_id)
        REFERENCES Vendeur(emp_id),

    CONSTRAINT FK_Commande_Region
        FOREIGN KEY (reg_id)
        REFERENCES Region(reg_id)
);
GO


CREATE TABLE LigneCommande
(
    ord_id     NUMERIC(10,0) NOT NULL,
    prod_id    NCHAR(10) NOT NULL,
    quantity   NUMERIC(2,0) NULL,
    unit_price NUMERIC(10,0) NULL,

    CONSTRAINT PK_LigneCommande
        PRIMARY KEY (ord_id, prod_id),

    CONSTRAINT FK_LigneCommande_Commande
        FOREIGN KEY (ord_id)
        REFERENCES Commande(ord_id),

    CONSTRAINT FK_LigneCommande_Produit
        FOREIGN KEY (prod_id)
        REFERENCES Produit(prod_id),

    CONSTRAINT CK_LigneCommande_Quantite
        CHECK (quantity > 0),

    CONSTRAINT CK_LigneCommande_Prix
        CHECK (unit_price >= 0)
);
GO

INSERT INTO Region (reg_id, reg_name)
VALUES
    ('R01', 'Casablanca-Settat'),
    ('R02', 'Rabat-Sale'),
    ('R03', 'Marrakech-Safi'),
    ('R04', 'Fes-Meknes'),
    ('R05', 'Tanger-Tetouan'),
    ('R06', 'Souss-Massa'),
    ('R07', 'Beni Mellal'),
    ('R08', 'Oriental'),
    ('R09', 'Draa-Tafilalet'),
    ('R10', 'Guelmim');
GO


INSERT INTO Vendeur (emp_id, emp_name)
VALUES
    ('E01', 'Youssef Alami'),
    ('E02', 'Salma Bennani'),
    ('E03', 'Omar Idrissi'),
    ('E04', 'Imane Alaoui'),
    ('E05', 'Hamza El Amrani'),
    ('E06', 'Sara Chraibi'),
    ('E07', 'Mehdi Tazi'),
    ('E08', 'Lina Naciri'),
    ('E09', 'Ayoub Berrada'),
    ('E10', 'Nour Fassi');
GO


INSERT INTO Produit (prod_id, prod_name, category)
VALUES
    ('P01', 'Ordinateur portable',  'Informatique'),
    ('P02', 'Souris sans fil',      'Informatique'),
    ('P03', 'Clavier mecanique',    'Informatique'),
    ('P04', 'Ecran 24 pouces',      'Informatique'),

    ('P05', 'Bureau en bois',       'Mobilier'),
    ('P06', 'Chaise de bureau',     'Mobilier'),
    ('P07', 'Armoire de rangement', 'Mobilier'),

    ('P08', 'Ramette de papier',    'Fournitures'),
    ('P09', 'Boite de stylos',      'Fournitures'),
    ('P10', 'Cahier grand format',  'Fournitures');
GO



INSERT INTO Commande (ord_id, emp_id, reg_id, ord_date)
VALUES
    (1,  'E01', 'R01', '2025-01-05'),
    (2,  'E02', 'R02', '2025-01-08'),
    (3,  'E03', 'R03', '2025-01-12'),
    (4,  'E04', 'R04', '2025-01-18'),
    (5,  'E05', 'R05', '2025-02-03'),
    (6,  'E06', 'R06', '2025-02-10'),
    (7,  'E07', 'R07', '2025-02-16'),
    (8,  'E08', 'R08', '2025-03-01'),
    (9,  'E09', 'R09', '2025-03-09'),
    (10, 'E10', 'R10', '2025-03-15');
GO



INSERT INTO LigneCommande
    (ord_id, prod_id, quantity, unit_price)
VALUES
    /* Commande 1 : 1 produit */
    (1, 'P01', 1, 7200),

    /* Commande 2 : 2 produits */
    (2, 'P02', 3, 180),
    (2, 'P03', 1, 650),

    /* Commande 3 : 3 produits */
    (3, 'P04', 2, 1850),
    (3, 'P08', 5, 65),
    (3, 'P09', 2, 45),

    /* Commande 4 : 1 produit */
    (4, 'P05', 1, 2400),

    /* Commande 5 : 2 produits */
    (5, 'P06', 4, 1350),
    (5, 'P10', 10, 38),

    /* Commande 6 : 3 produits */
    (6, 'P01', 1, 7200),
    (6, 'P02', 2, 180),
    (6, 'P08', 3, 65),

    /* Commande 7 : 2 produits */
    (7, 'P07', 1, 3200),
    (7, 'P09', 6, 45),

    /* Commande 8 : 1 produit */
    (8, 'P03', 2, 650),

    /* Commande 9 : 3 produits */
    (9, 'P04', 1, 1850),
    (9, 'P06', 2, 1350),
    (9, 'P10', 8, 38),

    /* Commande 10 : 2 produits */
    (10, 'P01', 2, 7200),
    (10, 'P05', 1, 2400);
GO
