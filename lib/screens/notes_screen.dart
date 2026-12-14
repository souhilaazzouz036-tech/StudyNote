import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/course.dart';
import '../models/note.dart';
import 'courses_screen.dart';
import 'tasks_screen.dart';
import 'calendar_screen.dart';
import 'note_form_screen.dart';

class NotesScreen extends StatefulWidget {
  final Course course;

  const NotesScreen({
    super.key,
    required this.course,
  });

  @override
  State<NotesScreen> createState() => _NotesScreenState();
}

class _NotesScreenState extends State<NotesScreen> {
  static const purple = Color(0xFF7050D2);
  static const dark = Color(0xFF19162C);
  static const grey = Color(0xFF827D95);
  static const red = Color(0xFFDC2626);

  static final List<Note> notes = [
    Note(
      id: '1',
      title: 'Chapitre 1 — notions',
      content:
          'Un réseau informatique permet de connecter '
          'plusieurs appareils afin de partager des '
          'données et des ressources.',
      course: 'Réseaux',
      createdAt: DateTime(2026, 10, 1),
    ),
    Note(
      id: '2',
      title: 'Commandes Cisco',
      content:
          'enable : accéder au mode privilégié.\n\n'
          'configure terminal : accéder au mode configuration.\n\n'
          'show ip interface brief : afficher les interfaces IP.\n\n'
          'show running-config : afficher la configuration actuelle.',
      course: 'Réseaux',
      createdAt: DateTime(2026, 10, 2),
    ),
    Note(
      id: '3',
      title: 'ACL — résumé',
      content:
          'Les listes de contrôle d’accès permettent '
          'de filtrer le trafic réseau selon des règles '
          'd’autorisation ou de refus.',
      course: 'Réseaux',
      createdAt: DateTime(2026, 10, 3),
    ),
    Note(
      id: '4',
      title: 'Requêtes SQL',
      content:
          'SELECT : sélectionner des données.\n\n'
          'WHERE : filtrer les résultats.\n\n'
          'JOIN : relier plusieurs tables.\n\n'
          'GROUP BY : regrouper les résultats.',
      course: 'Base de données',
      createdAt: DateTime(2026, 10, 4),
    ),
    Note(
      id: '5',
      title: 'Commandes Linux',
      content:
          'ls : afficher les fichiers.\n\n'
          'cd : changer de répertoire.\n\n'
          'mkdir : créer un dossier.\n\n'
          'pwd : afficher le répertoire actuel.',
      course: 'Linux',
      createdAt: DateTime(2026, 10, 5),
    ),
    Note(
      id: '6',
      title: 'Active Directory',
      content:
          'Active Directory permet de gérer les utilisateurs, '
          'les ordinateurs, les groupes et les ressources '
          'dans un environnement Windows Server.',
      course: 'Windows Server',
      createdAt: DateTime(2026, 10, 6),
    ),
  ];

  List<Note> get courseNotes {
    return notes.where((note) {
      return note.course == widget.course.name;
    }).toList();
  }

  void showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: purple,
      ),
    );
  }

  Future<void> addNote() async {
    final newNote = await Navigator.push<Note>(
      context,
      MaterialPageRoute(
        builder: (context) => NoteFormScreen(
          course: widget.course,
        ),
      ),
    );

    if (newNote != null && mounted) {
      setState(() {
        notes.add(newNote);
      });

      showMessage('Note ajoutée avec succès !');
    }
  }

  Future<void> editNote(Note note) async {
    final updatedNote = await Navigator.push<Note>(
      context,
      MaterialPageRoute(
        builder: (context) => NoteFormScreen(
          course: widget.course,
          note: note,
        ),
      ),
    );

    if (updatedNote != null && mounted) {
      final index = notes.indexWhere(
        (item) => item.id == updatedNote.id,
      );

      if (index == -1) return;

      setState(() {
        notes[index] = updatedNote;
      });

      showMessage('Note modifiée avec succès !');
    }
  }

  Future<void> deleteNote(Note note) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Supprimer la note ?',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          content: Text(
            'Voulez-vous vraiment supprimer "${note.title}" ?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: red,
                foregroundColor: Colors.white,
              ),
              child: const Text('Supprimer'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && mounted) {
      setState(() {
        notes.removeWhere(
          (item) => item.id == note.id,
        );
      });

      showMessage('Note supprimée avec succès !');
    }
  }

  void showNote(Note note) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            note.title,
            style: const TextStyle(
              color: dark,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  note.course,
                  style: const TextStyle(
                    color: purple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Créée le ${note.createdAt.day}/'
                  '${note.createdAt.month}/'
                  '${note.createdAt.year}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: grey,
                  ),
                ),
                const SizedBox(height: 16),
                SelectableText(
                  note.content,
                  style: const TextStyle(
                    fontSize: 15,
                    color: dark,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  void showResourceMessage() {
    showMessage(
      'Aucun document PDF associé pour le moment.',
    );
  }

  void navigateTo(Widget screen) {
    final navigator = Navigator.of(context);

    navigator.popUntil((route) => route.isFirst);

    navigator.push(
      MaterialPageRoute(
        builder: (context) => screen,
      ),
    );
  }

  Widget noteCard(Note note) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        constraints: const BoxConstraints(minHeight: 62),
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 8,
        ),
        child: Row(
          children: [
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => showNote(note),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        'assets/icons/document.svg',
                        width: 24,
                        height: 24,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          note.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: dark,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            IconButton(
              onPressed: () => editNote(note),
              tooltip: 'Modifier la note',
              icon: const Icon(
                Icons.edit,
                color: purple,
                size: 22,
              ),
            ),
            IconButton(
              onPressed: () => deleteNote(note),
              tooltip: 'Supprimer la note',
              icon: const Icon(
                Icons.delete_outline,
                color: red,
                size: 22,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget emptyNotes() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.note_alt_outlined,
            color: purple,
            size: 48,
          ),
          SizedBox(height: 12),
          Text(
            'Aucune note disponible',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Ajoute une note pour commencer à réviser.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: grey,
            ),
          ),
        ],
      ),
    );
  }

  Widget resourceCard({
    required String title,
    required String iconName,
    required VoidCallback onTap,
    bool highlighted = false,
  }) {
    return Material(
      color: highlighted ? purple : Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: 62),
          padding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),
          child: Row(
            children: [
              SvgPicture.asset(
                'assets/icons/$iconName.svg',
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: highlighted ? Colors.white : dark,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget navItem(
    String label,
    String iconName,
    VoidCallback onTap, {
    bool selected = false,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/icons/$iconName.svg',
              width: 22,
              height: 22,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: selected ? purple : grey,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F3FF),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 390),
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 34,
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                'assets/icons/logo.svg',
                                width: 25,
                                height: 25,
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'StudyNote',
                                style: TextStyle(
                                  fontSize: 23,
                                  fontWeight: FontWeight.bold,
                                  color: dark,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 36),
                        const Text(
                          'Notes et ressources',
                          style: TextStyle(
                            fontSize: 26,
                            height: 34 / 26,
                            fontWeight: FontWeight.bold,
                            color: dark,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          '${widget.course.name} · Mes ressources',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF6852C7),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          '${courseNotes.length} note(s) disponible(s)',
                          style: const TextStyle(
                            fontSize: 13,
                            color: grey,
                          ),
                        ),
                        const SizedBox(height: 14),
                        if (courseNotes.isEmpty) ...[
                          emptyNotes(),
                          const SizedBox(height: 14),
                        ],
                        ...courseNotes.map(
                          (note) => Padding(
                            padding: const EdgeInsets.only(
                              bottom: 14,
                            ),
                            child: noteCard(note),
                          ),
                        ),
                        resourceCard(
                          title: 'PDF du cours',
                          iconName: 'document',
                          onTap: showResourceMessage,
                        ),
                        const SizedBox(height: 14),
                        resourceCard(
                          title: 'Ajouter une note',
                          iconName: 'add',
                          highlighted: true,
                          onTap: addNote,
                        ),
                        const SizedBox(height: 14),
                        resourceCard(
                          title: 'Retour au cours',
                          iconName: 'back',
                          onTap: () {
                            Navigator.pop(context);
                          },
                        ),
                      ],
                    ),
                  ),
                ),
                Container(
                  height: 64,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      navItem(
                        'Accueil',
                        'nav_home_inactive',
                        () => Navigator.popUntil(
                          context,
                          (route) => route.isFirst,
                        ),
                      ),
                      navItem(
                        'Cours',
                        'nav_courses_active',
                        () => navigateTo(
                          const CoursesScreen(),
                        ),
                        selected: true,
                      ),
                      navItem(
                        'Tâches',
                        'nav_tasks',
                        () => navigateTo(
                          const TasksScreen(),
                        ),
                      ),
                      navItem(
                        'Calend.',
                        'nav_calendar',
                        () => navigateTo(
                          const CalendarScreen(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}