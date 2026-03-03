create database hightech;

create table client(
    idClient INT,
    nom VARCHAR(100),
    prenom VARCHAR(100),
    email VARCHAR(150),
    adresse TEXT,
    telephone VARCHAR(20),
    primary key (idClient)
);
    
create table commande(
    idCommande INT,
    dateCommande DATETIME,
    total DECIMAL(10,2),
    idClient INT,
    primary key (idCommande),
    FOREIGN KEY (idClient) REFERENCES client(idClient)
);

create table categorie(
    idCategorie INT,
    nomCategorie VARCHAR(100),
    primary key (idCategorie)
);

create table produit(
    idProduit INT,
    nom VARCHAR(150),
    description TEXT,
    prix DECIMAL(10,2),
    stock INT,
    imageURL VARCHAR(255),
    idCategorie INT,
    primary key ( idProduit),
    FOREIGN KEY (idCategorie) REFERENCES categorie(idCategorie)
);

create table ligneCommande(
    idCommande INT,
    idProduit INT,
    quantite INT,
    prixUnitaire DECIMAL(10,2),
    PRIMARY KEY (idCommande, idProduit),
    FOREIGN KEY (idCommande) REFERENCES commande(idCommande),
    FOREIGN KEY (idProduit) REFERENCES produit(idProduit)
);
