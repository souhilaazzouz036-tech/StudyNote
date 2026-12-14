# StudyNote — Application de gestion des études

## Informations générales

| Information | Description |
|---|---|
| Étudiante | Souhila Azzouz |
| Établissement | Collège Boréal — Toronto |
| Programme | Technique des systèmes informatiques |
| Cours | Développement d'application |
| Projet | Projet final Flutter |
| Année | 2026 |

## 1. Présentation du projet

StudyNote est une application mobile développée avec Flutter et Dart pour faciliter l'organisation des études.

Elle permet aux étudiants de gérer leurs cours, leurs tâches, leurs notes, leurs ressources pédagogiques et leurs dates d'échéance dans une seule application.

Elle comprend également un mode concentration permettant d'organiser les périodes de révision avec un minuteur de 25 minutes.

Ce projet est basé sur mon prototype Figma réalisé pendant l'atelier 3.

## 2. Objectifs du projet

- Faciliter l'organisation des études.
- Centraliser les cours et les ressources pédagogiques.
- Organiser les travaux et les dates limites.
- Suivre la progression des tâches.
- Gérer les notes par matière.
- Améliorer la concentration pendant les révisions.
- Sauvegarder les données localement.
- Proposer une interface simple et agréable à utiliser.

## 3. Interfaces principales

L'application comprend sept interfaces principales.

| Interface | Description |
|---|---|
| Accueil | Accès aux fonctionnalités principales |
| Mes cours | Consultation des matières |
| Détail du cours | Consultation des informations et des ressources |
| Tâches | Gestion et suivi des travaux |
| Calendrier | Consultation des dates d'échéance |
| Notes et ressources | Gestion des notes et des documents PDF |
| Mode concentration | Minuteur de révision de 25 minutes |

## 4. Fonctionnalités de l'application

### Accueil

- Présentation générale de l'application.
- Accès aux différentes interfaces.
- Navigation entre les fonctionnalités.

### Gestion des cours

- Consultation des différentes matières.
- Affichage des informations de chaque cours.
- Accès aux notes et aux ressources pédagogiques.

Les matières disponibles sont :

- Réseaux
- Base de données
- Linux
- Windows Server

### Gestion des tâches

- Ajouter une tâche.
- Modifier une tâche.
- Supprimer une tâche avec confirmation.
- Marquer une tâche comme terminée.
- Associer une tâche à une matière.
- Sélectionner une date limite.
- Consulter la progression des travaux.
- Sauvegarder les tâches localement.

### Calendrier

- Affichage mensuel du calendrier.
- Navigation entre les mois.
- Sélection d'une date.
- Consultation des échéances.
- Synchronisation automatique avec les tâches.

### Notes et ressources

- Ajouter une note.
- Consulter une note.
- Modifier une note.
- Supprimer une note avec confirmation.
- Organiser les notes par matière.
- Consulter la date de création.
- Ajouter et gérer les liens vers les documents PDF.
- Ouvrir les documents dans le navigateur.
- Sauvegarder les notes localement.

### Mode concentration

- Minuteur de 25 minutes.
- Démarrage du compte à rebours.
- Mise en pause.
- Reprise de la session.
- Réinitialisation du minuteur.
- Affichage de la progression.
- Message de fin de session.

## 5. Technologies utilisées

| Technologie | Utilisation |
|---|---|
| Flutter | Développement multiplateforme |
| Dart | Langage de programmation |
| Figma | Conception du prototype |
| Visual Studio Code | Environnement de développement |
| Git | Gestion des versions |
| GitHub | Publication du projet |
| SharedPreferences | Sauvegarde locale des données |
| JSON | Conversion et stockage des données |
| Flutter SVG | Affichage des icônes |
| URL Launcher | Ouverture des ressources PDF |

## 6. Architecture du projet

J'ai organisé mon projet en plusieurs dossiers afin de séparer les modèles, les interfaces, les services et les composants réutilisables.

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

screenshots/
├── accueil.png
├── cours.png
├── detail.png
├── taches.png
├── calendrier.png
├── notes.png
└── focus.png
```

### Organisation des dossiers

| Dossier | Rôle |
|---|---|
| models | Définition des objets de l'application |
| screens | Interfaces graphiques et formulaires |
| services | Gestion et sauvegarde des données |
| widgets | Composants graphiques réutilisables |
| assets | Images et icônes |
| screenshots | Captures d'écran de l'application |

Cette organisation facilite la maintenance du code et l'ajout de nouvelles fonctionnalités.

## 7. Gestion des données

J'ai utilisé SharedPreferences pour sauvegarder localement les données de l'application.

Les tâches et les notes sont converties au format JSON afin de faciliter leur enregistrement et leur récupération.

| Données | Informations enregistrées |
|---|---|
| Tâches | Titre, matière, date limite et statut |
| Notes | Titre, contenu, matière et date de création |
| Ressources PDF | Liens associés aux différentes matières |

Le calendrier récupère automatiquement les dates limites des tâches enregistrées.

Lorsqu'une tâche est ajoutée, modifiée ou supprimée, les informations du calendrier sont actualisées.

## 8. Conception graphique

Les interfaces de StudyNote ont été conçues avec Figma avant leur développement avec Flutter.

J'ai choisi une interface moderne avec des couleurs violettes, des cartes arrondies, des icônes et une navigation simple.

### Palette de couleurs

| Élément | Couleur |
|---|---|
| Couleur principale | #7050D2 |
| Arrière-plan | #F6F3FF |
| Cartes | #FFFFFF |

### Prototype Figma

[Consulter mon prototype Figma — Atelier 3](https://www.figma.com/design/WwDFwykDDuKw0QDatvnug1/Atelier-3---Cr%C3%A9ation-d%E2%80%99un-prototype-d%E2%80%99application?m=dev&t=SbS4vFHkqikI514e-1)

## 9. Captures d'écran de l'application

### 9.1. Accueil

La page d'accueil permet d'accéder aux principales fonctionnalités de StudyNote.

![Accueil](screenshots/accueil.png)

### 9.2. Mes cours

Cette interface présente les différentes matières disponibles dans l'application.

![Mes cours](screenshots/cours.png)

### 9.3. Détail du cours

Cette interface permet de consulter les informations et les ressources associées à une matière.

![Détail du cours](screenshots/detail.png)

### 9.4. Gestion des tâches

Cette interface permet d'ajouter, de modifier, de supprimer et de suivre les tâches.

![Gestion des tâches](screenshots/taches.png)

### 9.5. Calendrier

Le calendrier permet de consulter les dates limites des travaux enregistrés.

![Calendrier](screenshots/calendrier.png)

### 9.6. Notes et ressources

Cette interface permet de gérer les notes et les ressources pédagogiques par matière.

![Notes et ressources](screenshots/notes.png)

### 9.7. Mode concentration

Cette interface propose un minuteur de 25 minutes pour organiser les sessions de révision.

![Mode concentration](screenshots/focus.png)

## 10. Installation et exécution

### Prérequis

- Flutter SDK
- Dart SDK
- Git
- Visual Studio Code
- Google Chrome
- Environnement Android ou Windows selon la plateforme utilisée

### Cloner le projet

```bash
git clone https://github.com/souhilaazzouz036-tech/StudyNote.git
cd StudyNote
```

### Installer les dépendances

```bash
flutter pub get
```

### Vérifier l'environnement Flutter

```bash
flutter doctor
```

### Exécution sur Google Chrome

```bash
flutter run -d chrome --web-port=8080
```

### Exécution sur Windows

```bash
flutter run -d windows
```

### Exécution sur Android

Connecter un appareil Android ou démarrer un émulateur Android.

```bash
flutter devices
flutter run
```

## 11. Tests de l'application

Pendant le développement, j'ai effectué plusieurs tests fonctionnels sur Google Chrome afin de vérifier le fonctionnement de l'application.

| Fonctionnalité | Résultat observé |
|---|---|
| Navigation | Affichage des différentes interfaces |
| Gestion des tâches | Affichage des tâches et suivi de progression |
| Calendrier | Affichage des échéances enregistrées |
| Gestion des notes | Consultation et affichage des notes |
| Ressources PDF | Ouverture dans le navigateur |
| Minuteur | Démarrage et mise en pause |
| Interface graphique | Affichage des cartes, boutons et icônes |

Grâce à Flutter, l'application est conçue pour fonctionner sur plusieurs plateformes, notamment Web, Android et Windows.

## 12. Gestion des versions

J'ai utilisé Git et GitHub pour conserver l'historique du développement de mon application.

Les différentes étapes du projet ont été enregistrées progressivement avec des commits descriptifs.

Les commits permettent de suivre :

- L'initialisation du projet.
- La création des modèles.
- Le développement des interfaces.
- L'intégration de la navigation.
- La gestion des tâches.
- La gestion des notes.
- La sauvegarde locale des données.
- L'intégration du calendrier.
- Le développement du mode concentration.
- La documentation du projet.

### Dépôt GitHub

[Consulter mon projet StudyNote](https://github.com/souhilaazzouz036-tech/StudyNote)

## 13. Difficultés rencontrées

Pendant le développement de mon application, j'ai rencontré plusieurs difficultés techniques.

| Difficulté | Solution apportée |
|---|---|
| Problèmes liés à OneDrive | Déplacement du projet vers un dossier local |
| Conflits d'enregistrement | Vérification et enregistrement des fichiers |
| Configuration des plugins | Activation du mode développeur Windows |
| Sauvegarde des données | Utilisation de SharedPreferences |
| Synchronisation du calendrier | Utilisation de ChangeNotifier |
| Port 8080 déjà utilisé | Arrêt de l'ancien processus Flutter |
| Ouverture des PDF | Intégration de URL Launcher |
| Organisation du code | Séparation des modèles, services et interfaces |

Ces difficultés m'ont permis d'améliorer mes connaissances en développement d'application et en résolution de problèmes techniques.

## 14. Améliorations futures

Plusieurs fonctionnalités pourraient être ajoutées dans une prochaine version :

- Notifications de rappel des échéances.
- Personnalisation de la durée du minuteur.
- Mode sombre.
- Statistiques des sessions de révision.
- Synchronisation des données entre plusieurs appareils.

## 15. Conclusion

La réalisation de StudyNote m'a permis de mettre en pratique les connaissances acquises pendant mon cours de développement d'application.

J'ai travaillé sur la conception graphique, la programmation avec Dart, la navigation, les formulaires, la gestion des données et la gestion des versions avec Git et GitHub.

StudyNote représente une solution pratique pour faciliter l'organisation des études, gérer les travaux et améliorer les habitudes de révision.

---

**Réalisé par Souhila Azzouz**

Technique des systèmes informatiques

Collège Boréal — Toronto, Canada

Décembre 2026