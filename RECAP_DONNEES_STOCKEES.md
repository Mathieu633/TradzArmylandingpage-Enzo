# 📊 Récapitulatif des données stockées dans Supabase

## ✅ Ce qui sera enregistré dans la table `quiz_responses`

### 📝 Coordonnées de l'utilisateur
- **firstname** : Prénom de l'utilisateur
- **email** : Adresse email
- **phone** : Numéro de téléphone
- **instagram** : Compte Instagram (@username)

### ❓ Réponses au quiz (6 questions)

Pour chaque question, deux informations sont stockées :

1. **Réponse numérique** (answer_1 à answer_6) : L'index de la réponse choisie (0, 1, 2, 3...)
2. **Réponse textuelle** (answer_1_text à answer_6_text) : Le texte complet de la réponse choisie

#### Question 1 : "Que connais-tu du trading ?"
- `answer_1` : Index (0-3)
- `answer_1_text` : Texte de la réponse

#### Question 2 : "Quelle est ta tranche d'âge ?"
- `answer_2` : Index (0-4)
- `answer_2_text` : Texte de la réponse

#### Question 3 : "Quel est ton objectif avec ce business ?"
- `answer_3` : Index (0-3)
- `answer_3_text` : Texte de la réponse

#### Question 4 : "Qu'est-ce qui se passe dans ta vie en ce moment ?"
- `answer_4` : Index (0-3)
- `answer_4_text` : Texte de la réponse

#### Question 5 : "Quel est ton statut actuel ?"
- `answer_5` : Index (0-5)
- `answer_5_text` : Texte de la réponse

#### Question 6 : "Combien pourrais-tu investir ?"
- `answer_6` : Index (0-3)
- `answer_6_text` : Texte de la réponse

### 📅 Métadonnées
- **id** : Identifiant unique (UUID)
- **created_at** : Date et heure de l'enregistrement (automatique)

---

## 🔍 Comment voir les données dans Supabase

1. Allez sur https://supabase.com
2. Connectez-vous à votre projet
3. Cliquez sur **"Table Editor"** dans le menu de gauche
4. Sélectionnez la table **`quiz_responses`**
5. Vous verrez tous les enregistrements avec :
   - Les coordonnées complètes
   - Les réponses numériques ET textuelles
   - La date de création

---

## 📤 Export des données

Dans Supabase, vous pouvez :
- **Voir les données** : Table Editor
- **Exporter en CSV** : Cliquez sur "..." → "Export CSV"
- **Filtrer** : Utilisez les filtres pour chercher par email, date, etc.

---

## ✅ Vérification

Une fois la table créée et Supabase configuré dans `index.html`, chaque fois qu'un utilisateur :
1. ✅ Répond au quiz (6 questions)
2. ✅ Remplit le formulaire (prénom, email, téléphone, Instagram)
3. ✅ Clique sur "SUIVANT"

→ **Toutes ces données seront automatiquement enregistrées dans Supabase !**

