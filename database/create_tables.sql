-- MySQL 8.0.16+ / MariaDB compatible schema for the motorcycle delivery project.
CREATE DATABASE IF NOT EXISTS livraison_moto
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE livraison_moto;

CREATE TABLE IF NOT EXISTS moto (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    immatriculation VARCHAR(20) NOT NULL UNIQUE,
    versement_minimum DECIMAL(12,2) NOT NULL DEFAULT 0,
    CONSTRAINT chk_moto_versement_minimum CHECK (versement_minimum >= 0)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS livreur (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS depot (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS zone (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- Une distance est définie pour chaque couple dépôt / zone.
CREATE TABLE IF NOT EXISTS distance (
    depot_id INT UNSIGNED NOT NULL,
    zone_id INT UNSIGNED NOT NULL,
    km DECIMAL(7,2) NOT NULL,
    PRIMARY KEY (depot_id, zone_id),
    CONSTRAINT chk_distance_km CHECK (km > 0),
    CONSTRAINT fk_distance_depot FOREIGN KEY (depot_id) REFERENCES depot(id),
    CONSTRAINT fk_distance_zone FOREIGN KEY (zone_id) REFERENCES zone(id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS tournee (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    moto_id INT UNSIGNED NOT NULL,
    livreur_id INT UNSIGNED NOT NULL,
    depot_id INT UNSIGNED NOT NULL,
    zone_id INT UNSIGNED NOT NULL,
    date_debut DATETIME NOT NULL,
    date_fin DATETIME NOT NULL,
    recette DECIMAL(12,2) NOT NULL DEFAULT 0,
    carburant DECIMAL(12,2) NOT NULL DEFAULT 0,
    INDEX idx_tournee_date (date_debut),
    INDEX idx_tournee_moto_date (moto_id, date_debut),
    INDEX idx_tournee_livreur_date (livreur_id, date_debut),
    CONSTRAINT chk_tournee_dates CHECK (date_fin > date_debut),
    CONSTRAINT chk_tournee_recette CHECK (recette >= 0),
    CONSTRAINT chk_tournee_carburant CHECK (carburant >= 0),
    CONSTRAINT fk_tournee_moto FOREIGN KEY (moto_id) REFERENCES moto(id),
    CONSTRAINT fk_tournee_livreur FOREIGN KEY (livreur_id) REFERENCES livreur(id),
    CONSTRAINT fk_tournee_distance FOREIGN KEY (depot_id, zone_id)
        REFERENCES distance(depot_id, zone_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS panne (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    moto_id INT UNSIGNED NOT NULL,
    date_debut DATE NOT NULL,
    date_fin DATE NOT NULL,
    INDEX idx_panne_moto_dates (moto_id, date_debut, date_fin),
    CONSTRAINT chk_panne_dates CHECK (date_fin >= date_debut),
    CONSTRAINT fk_panne_moto FOREIGN KEY (moto_id) REFERENCES moto(id)
) ENGINE=InnoDB;

-- Les paramètres sont historisés : ceux d'une journée sont les dernières
-- valeurs dont date_application est antérieure ou égale à cette journée.
CREATE TABLE IF NOT EXISTS parametre_salaire (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    pct_haut DECIMAL(5,2) NOT NULL DEFAULT 25.00,
    pct_bas DECIMAL(5,2) NOT NULL DEFAULT 8.00,
    date_application DATE NOT NULL UNIQUE,
    CONSTRAINT chk_pct_haut CHECK (pct_haut BETWEEN 0 AND 100),
    CONSTRAINT chk_pct_bas CHECK (pct_bas BETWEEN 0 AND 100)
) ENGINE=InnoDB;
