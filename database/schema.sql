-- Comptes des utilisateurs : un compte par personne, identifié par son email
CREATE TABLE utilisateurs (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    mot_de_passe_hash VARCHAR(255) NOT NULL,
    date_creation TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    date_modification TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Recettes des utilisateurs : appartient à un seul utilisateur
CREATE TABLE recettes (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    utilisateur_id INTEGER NOT NULL REFERENCES utilisateurs(id) ON DELETE CASCADE,
    titre VARCHAR(255) NOT NULL,
    categorie VARCHAR(255) NOT NULL CHECK (categorie IN (
        'entrees',
        'plats_principaux',
        'accompagnements',
        'desserts_patisseries',
        'pains',
        'viennoiseries',
        'autre'
    )),
    rendement_quantite NUMERIC(10, 2),
    rendement_unite VARCHAR(255),
    image_url TEXT,
    date_creation TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    date_modification TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Ingredients de la recette : une ligne par ingrédient, rangés dans l'ordre par position
CREATE TABLE ingredients (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    recette_id INTEGER NOT NULL REFERENCES recettes(id) ON DELETE CASCADE,
    position INTEGER NOT NULL CHECK (position > 0),
    nom VARCHAR(255) NOT NULL,
    quantite NUMERIC(10, 2) CHECK (quantite > 0),
    unite VARCHAR(255),
    CONSTRAINT ingredient_position_unique UNIQUE (recette_id, position)
);

-- Etapes de la recette : une ligne par étape, rangés dans l'ordre par position
CREATE TABLE etapes (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    recette_id INTEGER NOT NULL REFERENCES recettes(id) ON DELETE CASCADE,
    position INTEGER NOT NULL CHECK (position > 0),
    texte TEXT NOT NULL,
    CONSTRAINT etape_position_unique UNIQUE (recette_id, position)
);

-- Recherche des recettes par utilisateur
CREATE INDEX recettes_utilisateur_id_idx ON recettes (utilisateur_id);