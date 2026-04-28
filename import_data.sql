-- Script pour importer les données de data.sql dans la base hcr2_db
-- Ce script vide les tables existantes et importe les nouvelles données

BEGIN;

-- Désactiver les contraintes de clé étrangère
SET CONSTRAINTS ALL DEFERRED;

-- Vider les tables dans l'ordre correct (respecter les dépendances)
TRUNCATE TABLE public._tuningsetupparts CASCADE;
TRUNCATE TABLE public._tuningsetup CASCADE;
TRUNCATE TABLE public._tuningpart CASCADE;
TRUNCATE TABLE public._worldrecord CASCADE;
TRUNCATE TABLE public._pendingsubmission CASCADE;
TRUNCATE TABLE public._player CASCADE;
TRUNCATE TABLE public._vehicle CASCADE;
TRUNCATE TABLE public._map CASCADE;
TRUNCATE TABLE public._news CASCADE;
TRUNCATE TABLE public._sqlite_sequence CASCADE;

COMMIT;

-- Maintenant les données peuvent être importées via COPY
-- Les instructions COPY sont dans data.sql