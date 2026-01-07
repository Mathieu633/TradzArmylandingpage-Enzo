-- Création de la table quiz_responses pour la landing page associé
-- À exécuter dans l'éditeur SQL de Supabase
-- 
-- Cette table stocke :
-- - Les coordonnées de l'utilisateur (prénom, email, téléphone, Instagram)
-- - Les réponses au quiz (numériques et textuelles pour les 6 questions)
-- - La date de création de l'enregistrement

CREATE TABLE IF NOT EXISTS quiz_responses (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    
    -- Coordonnées de l'utilisateur
    firstname TEXT NOT NULL,        -- Prénom
    email TEXT NOT NULL,            -- Email
    phone TEXT NOT NULL,            -- Téléphone
    instagram TEXT NOT NULL,        -- @Instagram
    
    -- Réponses au quiz (indices numériques des réponses choisies)
    answer_1 INTEGER,               -- Réponse question 1 (index)
    answer_2 INTEGER,               -- Réponse question 2 (index)
    answer_3 INTEGER,               -- Réponse question 3 (index)
    answer_4 INTEGER,               -- Réponse question 4 (index)
    answer_5 INTEGER,               -- Réponse question 5 (index)
    answer_6 INTEGER,               -- Réponse question 6 (index)
    
    -- Réponses au quiz (texte des réponses choisies)
    answer_1_text TEXT,             -- Réponse question 1 (texte complet)
    answer_2_text TEXT,             -- Réponse question 2 (texte complet)
    answer_3_text TEXT,             -- Réponse question 3 (texte complet)
    answer_4_text TEXT,             -- Réponse question 4 (texte complet)
    answer_5_text TEXT,             -- Réponse question 5 (texte complet)
    answer_6_text TEXT,             -- Réponse question 6 (texte complet)
    
    -- Date de création
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Créer un index sur l'email pour faciliter les recherches
CREATE INDEX IF NOT EXISTS idx_quiz_responses_email ON quiz_responses(email);

-- Créer un index sur created_at pour trier par date
CREATE INDEX IF NOT EXISTS idx_quiz_responses_created_at ON quiz_responses(created_at);

-- Activer Row Level Security (RLS) pour la sécurité
ALTER TABLE quiz_responses ENABLE ROW LEVEL SECURITY;

-- Créer une politique pour permettre l'insertion (nécessaire pour que le site puisse enregistrer les données)
CREATE POLICY "Allow public insert" ON quiz_responses
    FOR INSERT
    TO public
    WITH CHECK (true);

-- Créer une politique pour permettre la lecture (si vous voulez que les utilisateurs puissent voir leurs données)
-- Vous pouvez supprimer cette politique si vous ne voulez pas que les utilisateurs voient leurs données
CREATE POLICY "Allow public select" ON quiz_responses
    FOR SELECT
    TO public
    USING (true);

