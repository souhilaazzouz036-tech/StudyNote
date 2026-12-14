# StudyNote — Gestion des études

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

StudyNote est une application que j'ai développée avec Flutter et Dart pour faciliter l'organisation des études.

Elle permet de gérer les cours, les travaux, les notes et les dates d'échéance dans une seule application. Elle propose également un mode concentration pour mieux organiser les périodes de révision.

J'ai réalisé cette application à partir de mon prototype Figma créé pendant l'atelier 3.

## 2. Objectifs du projet

- Faciliter l'organisation des études.
- Centraliser les cours et les ressources pédagogiques.
- Organiser les tâches et les dates limites.
- Suivre la progression des travaux.
- Améliorer la concentration pendant les révisions.
- Conserver les données localement.

## 3. Interfaces de l'application

Mon application comprend sept interfaces principales.

| Interface | Description |
|---|---|
| Accueil | Accès aux différentes fonctionnalités de l'application |
| Mes cours | Consultation des matières |
| Détail du cours | Accès aux informations et aux ressources d'une matière |
| Tâches | Gestion et suivi des travaux |
| Calendrier | Consultation des dates d'échéance |
| Notes et ressources | Gestion des notes et des documents pédagogiques |
| Mode concentration | Session de révision de 25 minutes |

## 4. Fonctionnalités principales

### Gestion des tâches

- Ajouter une tâche.
- Modifier une tâche existante.
- Supprimer une tâche avec confirmation.
- Marquer une tâche comme terminée.
- Associer une matière à une tâche.
- Sélectionner une date limite.
- Consulter le nombre de tâches terminées.
- Suivre la progression des travaux.

### Calendrier

- Afficher les jours du mois.
- Naviguer entre les différents mois.
- Sélectionner une date.
- Afficher les travaux associés à une date.
- Synchroniser automatiquement les échéances avec les tâches enregistrées.

### Notes et ressources

- Consulter les notes par matière.
- Ajouter une nouvelle note.
- Modifier le titre et le contenu d'une note.
- Supprimer une note avec confirmation.
- Consulter la date de création d'une note.
- Ajouter, modifier et supprimer un lien vers un document PDF.
- Ouvrir les documents pédagogiques dans le navigateur.

### Mode concentration

- Démarrer une session de 25 minutes.
- Mettre le minuteur en pause.
- Reprendre une session.
- Réinitialiser le minuteur.
- Suivre la progression de la session.
- Afficher un message à la fin de la session.

## 5. Technologies utilisées

| Technologie | Utilisation |
|---|---|
| Flutter | Développement de l'application |
| Dart | Langage de programmation |
| Figma | Conception du prototype |
| Visual Studio Code | Environnement de développement |
| Git | Gestion des versions |
| GitHub | Publication du projet |
| SharedPreferences | Sauvegarde locale des données |
| Flutter SVG | Affichage des icônes |
| URL Launcher | Ouverture des ressources PDF |

## 6. Architecture du projet

J'ai organisé mon projet en plusieurs dossiers afin de séparer les interfaces, les modèles, les services et les composants réutilisables.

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
```

| Dossier | Rôle |
|---|---|
| models | Définition des objets utilisés dans l'application |
| screens | Interfaces graphiques et navigation |
| services | Gestion et sauvegarde des données |
| widgets | Composants graphiques réutilisables |
| assets | Images et icônes de l'application |

## 7. Gestion des données

J'ai utilisé SharedPreferences pour enregistrer localement les données de mon application.

Les tâches et les notes sont converties au format JSON afin de permettre leur sauvegarde et leur récupération.

Les liens vers les ressources PDF sont également enregistrés pour chaque matière.

Le calendrier récupère les dates limites des tâches et se met automatiquement à jour lorsque les données sont modifiées.

## 8. Conception graphique

J'ai conçu les interfaces de StudyNote avec Figma avant de commencer le développement avec Flutter.

J'ai choisi des couleurs violettes, des cartes arrondies et une navigation simple afin de rendre l'application agréable et facile à utiliser.

| Élément | Couleur |
|---|---|
| Couleur principale | #7050D2 |
| Arrière-plan | #F6F3FF |
| Texte principal | #19162C |
| Texte secondaire | #827D95 |
| Cartes | #FFFFFF |

### Prototype Figma

[Consulter mon prototype Figma](https://www.figma.com/design/WwDFwykDDuKw0QDatvnug1/Atelier-3---Cr%C3%A9ation-d%E2%80%99un-prototype-d%E2%80%99application?m=dev&t=SbS4vFHkqikI514e-1)

## 9. Installation et exécution

### Cloner le projet

```bash
git clone https://github.com/souhilaazzouz036-tech/StudyNote.git
cd StudyNote
```

### Installer les dépendances

```bash
flutter pub get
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

Connecter un appareil Android ou démarrer un émulateur.

```bash
flutter devices
flutter run
```

## 10. Tests de l'application

Pendant le développement, j'ai effectué plusieurs tests sur Google Chrome afin de vérifier le fonctionnement des interfaces et des fonctionnalités.

| Fonctionnalité testée | Résultat observé |
|---|---|
| Navigation | Affichage des différentes interfaces |
| Gestion des tâches | Affichage des tâches et suivi de progression |
| Calendrier | Affichage des échéances associées aux tâches |
| Consultation des notes | Affichage du titre et du contenu |
| Ajout des notes | Affichage des nouvelles notes dans la liste |
| Validation du formulaire | Refus des champs obligatoires vides |
| Ressources PDF | Ouverture du document dans le navigateur |
| Mode concentration | Démarrage et mise en pause du minuteur |

Grâce à Flutter, l'application est conçue pour être exécutée sur plusieurs plateformes, notamment Web, Android et Windows.

## 11. Gestion des versions

J'ai utilisé Git pour enregistrer les différentes étapes du développement de mon application.

Chaque fonctionnalité importante a fait l'objet d'un commit distinct avec un message descriptif.

L'historique des commits permet de suivre l'évolution du projet depuis son initialisation jusqu'à l'intégration des différentes fonctionnalités.

### Dépôt GitHub

[Consulter mon projet StudyNote](https://github.com/souhilaazzouz036-tech/StudyNote)

## 12. Difficultés rencontrées

Pendant la réalisation de mon projet, j'ai rencontré plusieurs difficultés techniques.

| Difficulté | Solution apportée |
|---|---|
| Problème avec le dossier OneDrive | Déplacement du projet vers un dossier local |
| Conflits d'enregistrement | Vérification et enregistrement des fichiers dans VS Code |
| Installation des plugins | Activation du mode développeur de Windows |
| Perte des données après redémarrage | Utilisation de SharedPreferences |
| Actualisation du calendrier | Synchronisation des tâches avec ChangeNotifier |
| Port 8080 déjà utilisé | Arrêt de l'ancien processus Flutter |
| Ouverture des documents PDF | Intégration du package URL Launcher |

Ces difficultés m'ont permis de mieux comprendre le fonctionnement de Flutter, la gestion des données et la résolution des problèmes techniques.

## 13. Conclusion

La réalisation de StudyNote m'a permis de mettre en pratique les connaissances acquises pendant mon cours de développement d'application.

J'ai pu travailler sur la conception graphique, la programmation avec Dart, la navigation entre les interfaces, les formulaires, la sauvegarde des données et la gestion des versions avec Git.

Cette application représente une solution pratique pour organiser les études, gérer les travaux et améliorer les habitudes de révision.

---

**Réalisé par Souhila Azzouz**

Collège Boréal — Toronto, Canada

2026