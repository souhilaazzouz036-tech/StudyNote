# StudyNote — Application de gestion des études

## Informations générales

- **Étudiante :** Souhila Azzouz
- **Établissement :** Collège Boréal — Toronto
- **Programme :** Technique des systèmes informatiques
- **Cours :** Développement d'application
- **Projet :** Projet final Flutter
- **Année :** 2026

## 1. Présentation du projet

StudyNote est une application développée avec Flutter et Dart qui permet aux étudiants d'organiser leurs études, de gérer leurs tâches, de consulter leurs notes et de planifier leurs échéances.

L'application propose également un mode concentration permettant de réaliser des sessions d'étude de 25 minutes.

## 2. Objectifs

- Faciliter l'organisation des études.
- Centraliser les notes et les ressources pédagogiques.
- Gérer les travaux et les dates limites.
- Suivre la progression des tâches.
- Améliorer la concentration pendant les révisions.
- Conserver les données localement.

## 3. Interfaces principales

L'application comprend sept interfaces principales :

| Interface | Description |
|---|---|
| Accueil | Présentation et accès aux fonctionnalités |
| Mes cours | Liste des matières |
| Détail du cours | Accès aux ressources de chaque matière |
| Tâches | Gestion des travaux et suivi de progression |
| Calendrier | Consultation dynamique des échéances |
| Notes et ressources | Gestion des notes et des liens PDF |
| Mode concentration | Minuteur de 25 minutes |

## 4. Fonctionnalités

### Gestion des tâches

- Ajouter une tâche.
- Modifier une tâche.
- Supprimer une tâche avec confirmation.
- Marquer une tâche comme terminée.
- Sélectionner une matière et une date limite.
- Afficher un compteur et une barre de progression.
- Sauvegarder les tâches localement.

### Calendrier dynamique

- Affichage mensuel.
- Navigation entre les mois et les années.
- Sélection d'une date.
- Affichage des échéances.
- Synchronisation automatique avec les tâches.

### Notes et ressources

- Ajouter une note.
- Consulter une note.
- Modifier une note.
- Supprimer une note avec confirmation.
- Organiser les notes par matière.
- Sauvegarder les notes localement.
- Ajouter, modifier et supprimer un lien PDF.
- Ouvrir les documents pédagogiques dans le navigateur.

### Mode concentration

- Minuteur de 25 minutes.
- Démarrage du compte à rebours.
- Mise en pause.
- Reprise de la session.
- Réinitialisation du minuteur.
- Barre de progression.
- Message de fin de session.

## 5. Technologies utilisées

- Flutter
- Dart
- Figma
- Visual Studio Code
- Git
- GitHub
- SharedPreferences
- Flutter SVG
- URL Launcher

## 6. Architecture du projet

Le projet utilise une architecture modulaire afin de séparer les modèles, les interfaces, les services et les composants réutilisables.

```text
lib/
├── models/
│   ├── course.dart
│   ├── task.dart
│   └── note.dart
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
├── services/
│   ├── task_service.dart
│   └── note_service.dart
├── widgets/
│   └── study_card.dart
└── main.dart

assets/
├── icons/
└── images/
```

## 7. Gestion des données

Les tâches, les notes et les liens vers les documents PDF sont sauvegardés localement avec SharedPreferences.

Les objets sont convertis au format JSON pour faciliter leur enregistrement et leur récupération.

Le calendrier se synchronise automatiquement avec les modifications apportées aux tâches.

## 8. Prototype Figma

L'interface graphique de StudyNote est basée sur le prototype réalisé dans le cadre de l'atelier 3.

[Consulter le prototype Figma](https://www.figma.com/design/WwDFwykDDuKw0QDatvnug1/Atelier-3---Cr%C3%A9ation-d%E2%80%99un-prototype-d%E2%80%99application?m=dev&t=SbS4vFHkqikI514e-1)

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

### Exécuter sur Chrome

```bash
flutter run -d chrome --web-port=8080
```

### Exécuter sur Windows

```bash
flutter run -d windows
```

### Exécuter sur Android

Connecter un appareil Android ou démarrer un émulateur, puis exécuter :

```bash
flutter devices
flutter run
```

## 10. Tests

| Plateforme | Statut |
|---|---|
| Web — Google Chrome | Tests fonctionnels réalisés |
| Android | À valider |
| Windows | À valider |

## 11. Gestion des versions

Git et GitHub ont été utilisés pour assurer le suivi du développement.

Les fonctionnalités ont été développées progressivement avec des commits distincts pour conserver l'historique du projet.

## 12. Difficultés rencontrées

- Configuration de l'environnement Flutter.
- Gestion des conflits d'enregistrement dans VS Code.
- Configuration du mode développeur de Windows.
- Gestion du stockage local.
- Synchronisation automatique du calendrier.
- Gestion du port de développement Web.
- Intégration des ressources PDF.

## 13. Conclusion

StudyNote est une application conçue pour faciliter l'organisation et la gestion des études.

Ce projet m'a permis de mettre en pratique mes connaissances en développement Flutter, en programmation Dart, en conception d'interfaces, en gestion des données et en gestion des versions avec Git et GitHub.

## Auteur

**Souhila Azzouz**

Collège Boréal — Toronto, Canada

2026