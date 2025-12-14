### 1. **MCD**
![Diagramme MCD](mcd_entreprise.png)

Le MCD représente les entités suivantes avec leurs relations :

#### **Entités :**
- **EMPLOYE** : Informations sur les employés
- **PROJET** : Détails des projets de l'entreprise
- **EQUIPE** : Équipes de travail
- **DEPARTEMENT** : Départements de l'entreprise

#### **Relations :**
- **Employé ↔ Projet** : `N-N` (relation plusieurs-à-plusieurs via TRAVAILLER_SUR)
- **Employé → Équipe** : `N-1` (chaque employé appartient à une seule équipe)
- **Équipe → Département** : `N-1` (chaque équipe appartient à un seul département)

---

### **MLD**

```
DEPARTEMENT(idDepartement, nomDepartement, localisation)
  PK: idDepartement

EQUIPE(idEquipe, nomEquipe, description, #idDepartement)
  PK: idEquipe
  FK: idDepartement → DEPARTEMENT

EMPLOYE(idEmploye, nom, prenom, poste, salaire, dateEmbauche, #idEquipe)
  PK: idEmploye
  FK: idEquipe → EQUIPE

PROJET(idProjet, nomProjet, budget, dateDebut, dateFin)
  PK: idProjet

TRAVAILLER_SUR(#idEmploye, #idProjet, dateAffectation)
  PK: (idEmploye, idProjet)
  FK: idEmploye → EMPLOYE
  FK: idProjet → PROJET
``` 

---

### 2. **Fichier SQL** (`solution_gestion_entreprise.sql`)

Le fichier SQL contient :

#### ✅ **Création des Tables**
- `DEPARTEMENT`
- `EQUIPE`
- `EMPLOYE`
- `PROJET`
- `TRAVAILLER_SUR` (table d'association)

#### ✅ **Requêtes CRUD**
- **Insertion** : Ajouter un nouvel employé
- **Mise à jour** : Changer le département d'une équipe
- **Suppression** : Supprimer un projet terminé
- **Consultation** : Lister les projets d'un employé avec détails équipe/département
