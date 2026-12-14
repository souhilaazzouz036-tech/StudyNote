# StudyNote — Application de gestion des études

## Informations générales

| Information | Description |
|---|---|
| Étudiante | Souhila Azzouz |
| Établissement | Collège Boréal — Toronto |
| Programme | Technique des systèmes informatiques |
| Cours | INF1083 — Développement d'application |
| Projet | Projet final Flutter |
| Année | 2026 |

## 1. Présentation du projet

StudyNote est une application multiplateforme développée avec Flutter et Dart. Elle a pour objectif de faciliter l'organisation des études en regroupant les cours, les tâches, les notes et les ressources pédagogiques dans une seule application.

Elle permet également de consulter les dates d'échéance des travaux et d'organiser les périodes de révision grâce à un mode concentration.

La conception graphique de l'application repose sur mon prototype Figma réalisé dans le cadre de l'atelier 3.

## 2. Objectifs du projet

- Faciliter l'organisation quotidienne des étudiants.
- Centraliser les informations relatives aux cours.
- Gérer les tâches et les dates d'échéance.
- Suivre la progression des travaux.
- Organiser les notes et les ressources pédagogiques.
- Améliorer la concentration pendant les révisions.
- Assurer la sauvegarde locale des données.
- Proposer une interface intuitive et agréable à utiliser.
- Assurer la compatibilité avec plusieurs plateformes.

## 3. Interfaces de l'application

StudyNote comprend sept interfaces principales.

| Interface | Description |
|---|---|
| Accueil | Accès aux principales fonctionnalités de l'application |
| Mes cours | Consultation des matières disponibles |
| Détail du cours | Consultation des informations et des ressources associées à une matière |
| Tâches | Création, modification, suppression et suivi des travaux |
| Calendrier | Consultation des dates d'échéance |
| Notes et ressources | Gestion des notes et des ressources pédagogiques |
| Mode concentration | Organisation des sessions de révision à l'aide d'un minuteur |

## 4. Fonctionnalités principales

### 4.1. Accueil

- Présentation générale de l'application.
- Accès aux principales fonctionnalités.
- Navigation entre les différentes interfaces.
- Accès rapide aux cours, aux tâches, au calendrier et aux notes.

### 4.2. Gestion des cours

L'application permet de consulter les différentes matières et d'accéder aux ressources associées à chacune d'elles.

Les matières disponibles sont :

- Réseaux
- Base de données
- Linux
- Windows Server

### 4.3. Gestion des tâches

- Ajouter une nouvelle tâche.
- Modifier une tâche existante.
- Supprimer une tâche avec confirmation.
- Associer une tâche à une matière.
- Définir une date d'échéance.
- Marquer une tâche comme terminée.
- Consulter la progression des travaux.
- Enregistrer les tâches localement.

### 4.4. Calendrier

- Consulter le calendrier mensuel.
- Naviguer entre les différents mois.
- Sélectionner une date.
- Afficher les tâches associées à une date.
- Actualiser automatiquement les échéances à partir des tâches enregistrées.

### 4.5. Notes et ressources

- Ajouter une note.
- Consulter le contenu d'une note.
- Modifier une note existante.
- Supprimer une note avec confirmation.
- Organiser les notes par matière.
- Consulter la date de création des notes.
- Ajouter et gérer les liens vers les documents PDF.
- Ouvrir les ressources pédagogiques dans le navigateur.
- Enregistrer les notes localement.

### 4.6. Mode concentration

Le mode concentration permet d'organiser les périodes de révision à l'aide d'un minuteur de 25 minutes.

Les fonctionnalités disponibles sont :

- Démarrage du minuteur.
- Mise en pause de la session.
- Reprise du compte à rebours.
- Réinitialisation du minuteur.
- Affichage de la progression.
- Notification visuelle à la fin de la session.

## 5. Technologies utilisées

| Technologie | Utilisation |
|---|---|
| Flutter | Développement de l'application multiplateforme |
| Dart | Langage de programmation |
| Figma | Conception et prototypage des interfaces |
| Visual Studio Code | Environnement de développement |
| Git | Gestion des versions du projet |
| GitHub | Hébergement du code source |
| SharedPreferences | Sauvegarde locale des données |
| JSON | Sérialisation et désérialisation des données |
| Flutter SVG | Affichage des icônes vectorielles |
| URL Launcher | Ouverture des liens vers les ressources pédagogiques |

## 6. Architecture du projet

Le projet repose sur une architecture modulaire permettant de séparer les modèles de données, les interfaces graphiques, les services et les composants réutilisables.

### 6.1. Structure du projet

```text
lib/
├── models/
│   ├── course.dart
│   ├── task.dart
│   └── note.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── courses_screen.dart
│   ├── course_detail_screen.dart
│   ├── tasks_screen.dart
│   ├── task_form_screen.dart
│   ├── calendar_screen.dart
│   ├── notes_screen.dart
│   ├── note_form_screen.dart
│   └── focus_screen.dart
│
├── services/
│   ├── task_service.dart
│   └── note_service.dart
│
├── widgets/
│   └── study_card.dart
│
└── main.dart

assets/
├── icons/
└── images/

pubspec.yaml
README.md
```

### 6.2. Organisation des composants

| Composant | Rôle |
|---|---|
| models | Définition des structures de données |
| screens | Gestion des interfaces et des formulaires |
| services | Gestion, récupération et sauvegarde des données |
| widgets | Composants graphiques réutilisables |
| assets | Ressources graphiques de l'application |
| main.dart | Point d'entrée et configuration de l'application |
| pubspec.yaml | Configuration des dépendances et des ressources |

Cette organisation facilite la lecture du code, la maintenance du projet et l'intégration de nouvelles fonctionnalités.

## 7. Gestion des données

StudyNote utilise SharedPreferences pour assurer la sauvegarde locale des données.

Les tâches et les notes sont converties au format JSON afin de permettre leur enregistrement et leur récupération.

### 7.1. Modèles de données

| Modèle | Données principales |
|---|---|
| Course | Nom, description et icône de la matière |
| Task | Identifiant, titre, matière, date d'échéance et statut |
| Note | Identifiant, titre, contenu, matière et date de création |

### 7.2. Sauvegarde locale

Les données enregistrées localement comprennent :

- Les tâches et leurs dates d'échéance.
- Le statut des tâches.
- Les notes associées aux différentes matières.
- Les liens vers les documents PDF.

### 7.3. Gestion dynamique

Les informations affichées dans l'application sont actualisées en fonction des modifications apportées aux données.

Lorsqu'une tâche est ajoutée, modifiée ou supprimée, le calendrier récupère les informations actualisées.

Cette gestion permet de maintenir la cohérence entre les différentes fonctionnalités de l'application.

## 8. Conception graphique

Les interfaces de StudyNote ont été conçues avec Figma avant leur développement avec Flutter.

La conception graphique privilégie la simplicité, la cohérence visuelle et la facilité de navigation.

Les couleurs violettes, les cartes arrondies et les icônes permettent de créer une identité visuelle uniforme.

### 8.1. Palette de couleurs

| Élément | Code couleur |
|---|---|
| Couleur principale | #7050D2 |
| Arrière-plan | #F6F3FF |
| Cartes | #FFFFFF |

### 8.2. Principes de conception

- Cohérence graphique entre les interfaces.
- Navigation simple et intuitive.
- Utilisation de composants réutilisables.
- Organisation claire des informations.
- Lisibilité des textes et des boutons.
- Adaptation de l'affichage aux différentes plateformes.

### 8.3. Prototype Figma

Le développement de StudyNote repose sur le prototype réalisé dans le cadre de l'atelier 3.

[Consulter mon prototype Figma](https://www.figma.com/design/WwDFwykDDuKw0QDatvnug1/Atelier-3---Cr%C3%A9ation-d%E2%80%99un-prototype-d%E2%80%99application?m=dev&t=SbS4vFHkqikI514e-1)

## 9. Installation et exécution

### 9.1. Prérequis

- Flutter SDK
- Dart SDK
- Git
- Visual Studio Code
- Google Chrome
- Android SDK pour l'exécution sur Android
- Visual Studio avec les outils de développement C++ pour l'exécution sur Windows

### 9.2. Clonage du dépôt GitHub

```bash
git clone https://github.com/souhilaazzouz036-tech/StudyNote.git
cd StudyNote
```

### 9.3. Installation des dépendances

```bash
flutter pub get
```

### 9.4. Vérification de l'environnement

```bash
flutter doctor
```

### 9.5. Exécution sur Web

Pour lancer l'application sur Google Chrome :

```bash
flutter run -d chrome --web-port=8080
```

### 9.6. Exécution sur Windows

Pour lancer l'application de bureau Windows :

```bash
flutter run -d windows
```

### 9.7. Exécution sur Android

Connecter un appareil Android ou démarrer un émulateur Android.

Afficher les appareils disponibles :

```bash
flutter devices
```

Lancer ensuite l'application :

```bash
flutter run
```

## 10. Tests et validation de l'application

Afin de vérifier le bon fonctionnement de StudyNote, j'ai effectué des tests sur trois plateformes : Web, Android et Windows.

Ces tests ont permis de vérifier la compatibilité multiplateforme de l'application, l'affichage des interfaces, la navigation et le fonctionnement des principales fonctionnalités.

### 10.1. Tests multiplateformes

| Plateforme | Environnement de test | Résultat |
|---|---|---|
| Web | Google Chrome | Test effectué |
| Android | Environnement Android | Test effectué |
| Windows | Application de bureau Windows | Test effectué |

### 10.2. Tests fonctionnels

| Fonctionnalité | Vérification effectuée |
|---|---|
| Navigation | Accès aux différentes interfaces |
| Gestion des cours | Consultation des matières et des ressources |
| Création des tâches | Ajout de nouvelles tâches |
| Modification des tâches | Actualisation des informations |
| Suppression des tâches | Suppression avec confirmation |
| Suivi des tâches | Affichage du statut et de la progression |
| Calendrier | Affichage des échéances enregistrées |
| Gestion des notes | Ajout, consultation, modification et suppression |
| Ressources PDF | Ouverture des liens dans le navigateur |
| Sauvegarde locale | Enregistrement et récupération des données |
| Formulaires | Validation des informations saisies |
| Mode concentration | Démarrage, pause, reprise et réinitialisation |
| Interface graphique | Affichage des cartes, des boutons et des icônes |

### 10.3. Résultats des tests

Les tests réalisés sur Web, Android et Windows ont permis de vérifier le fonctionnement général de StudyNote dans différents environnements.

Cette phase de validation porte notamment sur la navigation, la gestion des données, l'affichage des interfaces et l'utilisation des fonctionnalités principales.

La réalisation de ces tests permet de préparer l'application pour la livraison finale du projet.

## 11. Gestion des versions

Git et GitHub ont été utilisés pour conserver l'historique du développement de StudyNote.

Les différentes étapes du projet sont organisées en commits descriptifs correspondant aux modifications et aux fonctionnalités développées.

L'historique du projet comprend notamment :

- L'initialisation du projet Flutter.
- La configuration des dépendances.
- La création des modèles de données.
- Le développement des interfaces graphiques.
- L'intégration de la navigation.
- La création des formulaires.
- La gestion des tâches.
- La gestion des notes et des ressources.
- L'intégration de la sauvegarde locale.
- Le développement du calendrier.
- L'intégration du mode concentration.
- La rédaction et l'amélioration de la documentation.

Cette méthode permet de suivre l'évolution du projet et de conserver un historique des modifications apportées au code source.

### Dépôt GitHub

[Consulter le code source de StudyNote](https://github.com/souhilaazzouz036-tech/StudyNote)

### Historique des commits

[Consulter l'historique des commits](https://github.com/souhilaazzouz036-tech/StudyNote/commits/main/)

## 12. Difficultés rencontrées et solutions

Pendant le développement de StudyNote, j'ai rencontré plusieurs difficultés techniques.

| Difficulté rencontrée | Solution apportée |
|---|---|
| Conflits liés au stockage OneDrive | Déplacement du projet vers un dossier local |
| Conflits d'enregistrement des fichiers | Vérification et enregistrement des fichiers dans Visual Studio Code |
| Configuration des plugins Flutter | Activation du mode développeur de Windows |
| Gestion de la sauvegarde locale | Intégration de SharedPreferences |
| Synchronisation des tâches et du calendrier | Utilisation de ChangeNotifier |
| Conflit lié au port 8080 | Arrêt du processus Flutter précédent |
| Ouverture des ressources PDF | Intégration du package URL Launcher |
| Organisation du code source | Séparation des modèles, des services et des interfaces |

La résolution de ces difficultés m'a permis d'approfondir mes connaissances en développement d'application, en gestion des données et en résolution de problèmes techniques.

## 13. Perspectives d'amélioration

De nouvelles fonctionnalités pourraient être intégrées dans une prochaine version de StudyNote :

- Notifications de rappel des échéances.
- Recherche avancée des notes.
- Filtrage des tâches par statut.
- Personnalisation de la durée des sessions de concentration.
- Intégration d'un mode sombre.
- Statistiques des périodes de révision.
- Synchronisation des données entre plusieurs appareils.

## 14. Conclusion

La réalisation de StudyNote m'a permis de mettre en pratique les connaissances acquises dans le cadre du cours de développement d'application.

Ce projet regroupe plusieurs notions importantes, notamment la conception d'interfaces graphiques, la programmation avec Dart, la navigation, les formulaires, la gestion dynamique des données et la gestion des versions avec Git et GitHub.

La réalisation des tests sur Web, Android et Windows m'a également permis de mettre en pratique le développement multiplateforme avec Flutter.

StudyNote constitue une solution pratique pour faciliter l'organisation des études, la gestion des travaux et la planification des périodes de révision.

---

**Réalisé par : Souhila Azzouz**

Technique des systèmes informatiques

Collège Boréal — Toronto, Canada

Décembre 2026