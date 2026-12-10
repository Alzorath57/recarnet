-- Création de l'utilisateur de l'application Recarnet et de ses droits d'accès.
-- Principe du moindre privilège : uniquement les droits du CRUD, aucun droit sur la structure.
-- À lancer APRÈS schema.sql (les droits ne s'appliquent qu'aux tables déjà créées).

CREATE USER recarnet_app;

-- Droits d'entrer dans la base de données
GRANT CONNECT ON DATABASE carnet_recettes TO recarnet_app;

-- Droits d'entrée dans le schéma public
GRANT USAGE ON SCHEMA public TO recarnet_app;

-- Droits du CRUD sur les tables de la base de données
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO recarnet_app;

-- Droits d'utiliser les compteurs ID
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO recarnet_app;

-- Ensuite, connecté en super-utilisateur (postgres), définir le mot de passe avec : \password recarnet_app
-- Ne JAMAIS écrire le mot de passe dans ce fichier.