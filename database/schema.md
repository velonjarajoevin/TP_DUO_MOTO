# Schéma de la base

## Règles de gestion

- Une tournée est effectuée par un seul livreur avec une seule moto.
- Un livreur peut utiliser une autre moto un autre jour.
- Une tournée utilise un couple dépôt / zone présent dans `distance`.
- La fin d'une tournée doit être après son début.
- Les dates de panne sont inclusives : la moto est en panne du début à la fin.
- Les paramètres de salaire prennent effet à la date indiquée. Pour une journée, on utilise la dernière configuration dont la date d'application est antérieure ou égale à cette journée.
- Le versement minimum est propre à chaque moto.

## MLD

```text
MOTO(id PK, immatriculation UQ, versement_minimum)
LIVREUR(id PK, nom, prenom)
DEPOT(id PK, nom UQ)
ZONE(id PK, nom UQ)
DISTANCE(depot_id PK/FK, zone_id PK/FK, km)
TOURNEE(id PK, moto_id FK, livreur_id FK, depot_id FK, zone_id FK,
        date_debut, date_fin, recette, carburant)
PANNE(id PK, moto_id FK, date_debut, date_fin)
PARAMETRE_SALAIRE(id PK, pct_haut, pct_bas, date_application UQ)
```

La clé primaire composée de `DISTANCE` garantit une seule distance par couple
dépôt / zone. `TOURNEE(depot_id, zone_id)` référence ce couple.
