CREATE SCHEMA IF NOT EXISTS utilisateur;


-- =====================================================
-- 1. TABLES DE RÉFÉRENCE
-- =====================================================

CREATE TABLE IF NOT EXISTS utilisateur.utilisateurs (
    id_utilisateur BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS utilisateur.loisirs (
    id_loisir BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_loisir TEXT NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS catalogue.genres (
    id_genre BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nom_genre TEXT NOT NULL UNIQUE
);

-- =====================================================
-- 2. ASSOCIATIONS ET PRÉFÉRENCES DÉCLARÉES
-- =====================================================

CREATE TABLE IF NOT EXISTS utilisateur.loisir_utilisateurs (
    id_loisir_utilisateur BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_loisir BIGINT NOT NULL
        REFERENCES utilisateur.loisirs(id_loisir),
    id_utilisateur BIGINT NOT NULL
        REFERENCES utilisateur.utilisateurs(id_utilisateur),

    UNIQUE (id_loisir, id_utilisateur)
);

CREATE TABLE IF NOT EXISTS utilisateur.genre_utilisateur (
    id_genre_utilisateur BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_genre BIGINT NOT NULL
        REFERENCES catalogue.genres(id_genre),
    id_utilisateur BIGINT NOT NULL
        REFERENCES utilisateur.utilisateurs(id_utilisateur),

    UNIQUE (id_utilisateur, id_genre)
);

-- =====================================================
-- 3. EXÉCUTIONS DU MODÈLE
-- =====================================================

CREATE TABLE IF NOT EXISTS utilisateur.calcul_modele (
    id_calcul BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_utilisateur BIGINT NOT NULL
        REFERENCES utilisateur.utilisateurs(id_utilisateur),
    mlflow_run_id TEXT UNIQUE,
    date_calcul TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================
-- 4. PRÉFÉRENCES APPRISES PAR LE MODÈLE
-- =====================================================

CREATE TABLE IF NOT EXISTS utilisateur.genre_favoris_utilisateur (
    id_favoris BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    id_calcul BIGINT NOT NULL
        REFERENCES utilisateur.calcul_modele(id_calcul),
    id_genre BIGINT NOT NULL
        REFERENCES catalogue.genres(id_genre),
    score NUMERIC(5,4) NOT NULL,

    UNIQUE (id_calcul, id_genre),
    CHECK (score >= 0 AND score <= 1)
);
