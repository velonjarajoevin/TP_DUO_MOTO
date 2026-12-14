-- Jeu de données d'exemple. À exécuter une seule fois après create_tables.sql.
USE livraison_moto;

INSERT INTO moto (id, immatriculation, versement_minimum) VALUES
    (1, 'MOTO-001', 40000.00),
    (2, 'MOTO-002', 45000.00),
    (3, 'MOTO-003', 40000.00),
    (4, 'MOTO-004', 50000.00);

INSERT INTO livreur (id, nom, prenom) VALUES
    (1, 'Rakoto', 'Aina'),
    (2, 'Rabe', 'Hery'),
    (3, 'Randria', 'Tiana'),
    (4, 'Razafy', 'Lala');

INSERT INTO depot (id, nom) VALUES
    (1, 'Analakely'),
    (2, 'Anosibe');

INSERT INTO zone (id, nom) VALUES
    (1, 'Ivandry'),
    (2, 'Ambohijatovo'),
    (3, 'Andohalo'),
    (4, 'Ankorondrano');

INSERT INTO distance (depot_id, zone_id, km) VALUES
    (1, 1, 8.50), (1, 2, 2.00), (1, 3, 3.50), (1, 4, 7.00),
    (2, 1, 10.00), (2, 2, 5.50), (2, 3, 6.00), (2, 4, 8.00);

-- Plusieurs tournées sur une même journée et sur deux mois (septembre/octobre).
-- Aina utilise MOTO-001 le 02/09, puis MOTO-003 le 04/09.
INSERT INTO tournee
    (id, moto_id, livreur_id, depot_id, zone_id, date_debut, date_fin, recette, carburant)
VALUES
    (1, 1, 1, 1, 1, '2026-09-02 08:00:00', '2026-09-02 09:30:00', 50000.00, 9000.00),
    (2, 1, 1, 1, 2, '2026-09-02 10:00:00', '2026-09-02 11:00:00', 25000.00, 4000.00),
    (3, 2, 2, 2, 4, '2026-09-02 08:15:00', '2026-09-02 10:00:00', 42000.00, 8000.00),
    (4, 3, 3, 1, 3, '2026-09-04 08:00:00', '2026-09-04 09:30:00', 38000.00, 7000.00),
    (5, 4, 4, 2, 2, '2026-09-04 08:30:00', '2026-09-04 10:00:00', 55000.00, 10000.00),
    (6, 1, 2, 1, 4, '2026-10-05 08:00:00', '2026-10-05 09:30:00', 46000.00, 8500.00),
    (7, 2, 1, 2, 1, '2026-10-05 08:15:00', '2026-10-05 10:00:00', 52000.00, 9500.00),
    (8, 3, 3, 1, 2, '2026-10-06 09:00:00', '2026-10-06 10:00:00', 30000.00, 5000.00),
    (9, 4, 4, 2, 3, '2026-10-06 09:15:00', '2026-10-06 10:45:00', 48000.00, 9000.00);

-- La première panne traverse septembre et octobre.
INSERT INTO panne (id, moto_id, date_debut, date_fin) VALUES
    (1, 1, '2026-09-30', '2026-10-03'),
    (2, 3, '2026-10-12', '2026-10-14');

INSERT INTO parametre_salaire (id, pct_haut, pct_bas, date_application) VALUES
    (1, 25.00, 8.00, '2000-01-01');
