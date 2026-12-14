import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/course.dart';
import '../models/note.dart';
import '../services/note_service.dart';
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

  final NoteService noteService = NoteService();

  List<Note> notes = [];

  String? pdfLink;

  bool isLoading = true;
  bool isSaving = false;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    loadData();
  }

  List<Note> get courseNotes {
    return notes.where((note) {
      return note.course == widget.course.name;
    }).toList();
  }

  Future<void> loadData() async {
    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      final savedNotes = await noteService.loadNotes();

      final savedLink = await noteService.loadPdfLink(
        widget.course.name,
      );

      if (!mounted) return;

      setState(() {
        notes = savedNotes;
        pdfLink = savedLink;
        isLoading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isLoading = false;
        hasError = true;
      });
    }
  }

  void showMessage(
    String message, {
    bool error = false,
  }) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: error ? red : purple,
      ),
    );
  }

  Future<void> updateNotes(
    List<Note> updatedNotes,
    String message,
  ) async {
    if (isSaving) return;

    final previousNotes = List<Note>.from(notes);

    setState(() {
      notes = updatedNotes;
      isSaving = true;
    });

    try {
      await noteService.saveNotes(updatedNotes);

      showMessage(message);
    } catch (error) {
      if (!mounted) return;

      setState(() {
        notes = previousNotes;
      });

      showMessage(
        'Impossible de sauvegarder les notes.',
        error: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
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
      await updateNotes(
        [...notes, newNote],
        'Note ajoutée et sauvegardée !',
      );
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
      final updatedNotes = notes.map((item) {
        return item.id == updatedNote.id
            ? updatedNote
            : item;
      }).toList();

      await updateNotes(
        updatedNotes,
        'Note modifiée et sauvegardée !',
      );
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
      final updatedNotes = notes.where((item) {
        return item.id != note.id;
      }).toList();

      await updateNotes(
        updatedNotes,
        'Note supprimée avec succès !',
      );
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

  bool isValidLink(String value) {
    final uri = Uri.tryParse(value.trim());

    return uri != null &&
        (uri.scheme == 'https' || uri.scheme == 'http') &&
        uri.host.isNotEmpty;
  }

  Future<void> editPdfLink() async {
    final formKey = GlobalKey<FormState>();

    String value = pdfLink ?? '';

    final result = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'Ajouter un document PDF',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          content: SizedBox(
            width: 340,
            child: Form(
              key: formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.course.name,
                    style: const TextStyle(
                      color: purple,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Colle le lien vers ton document pédagogique.',
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    initialValue: value,
                    keyboardType: TextInputType.url,
                    decoration: InputDecoration(
                      labelText: 'Lien du document',
                      hintText: 'https://...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    onChanged: (text) {
                      value = text;
                    },
                    validator: (text) {
                      if (text == null || !isValidLink(text)) {
                        return 'Veuillez saisir un lien valide.';
                      }

                      return null;
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Annuler'),
            ),
            ElevatedButton(
              onPressed: () {
                if (formKey.currentState!.validate()) {
                  Navigator.pop(
                    dialogContext,
                    value.trim(),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: purple,
                foregroundColor: Colors.white,
              ),
              child: const Text('Enregistrer'),
            ),
          ],
        );
      },
    );

    if (result == null || !mounted) return;

    setState(() {
      isSaving = true;
    });

    try {
      await noteService.savePdfLink(
        widget.course.name,
        result,
      );

      if (!mounted) return;

      setState(() {
        pdfLink = result;
      });

      showMessage('Lien du document enregistré !');
    } catch (error) {
      showMessage(
        'Impossible de sauvegarder le lien.',
        error: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  Future<void> openPdf() async {
    final link = pdfLink;

    if (link == null || !isValidLink(link)) {
      showMessage(
        'Aucun document PDF associé.',
        error: true,
      );

      return;
    }

    try {
      final opened = await launchUrl(
        Uri.parse(link),
        mode: LaunchMode.externalApplication,
        webOnlyWindowName: '_blank',
      );

      if (!opened) {
        showMessage(
          'Impossible d’ouvrir le document.',
          error: true,
        );
      }
    } catch (error) {
      showMessage(
        'Impossible d’ouvrir le document.',
        error: true,
      );
    }
  }

  Future<void> deletePdf() async {
    setState(() {
      isSaving = true;
    });

    try {
      await noteService.deletePdfLink(
        widget.course.name,
      );

      if (!mounted) return;

      setState(() {
        pdfLink = null;
      });

      showMessage('Lien du document supprimé.');
    } catch (error) {
      showMessage(
        'Impossible de supprimer le lien.',
        error: true,
      );
    } finally {
      if (mounted) {
        setState(() {
          isSaving = false;
        });
      }
    }
  }

  void showPdfOptions() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: const Text(
            'PDF du cours',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          content: SizedBox(
            width: 320,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.course.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    color: purple,
                  ),
                ),
                const SizedBox(height: 14),
                if (pdfLink == null)
                  const Text(
                    'Aucun document associé. '
                    'Ajoute un lien vers ton PDF.',
                  )
                else
                  SelectableText(
                    pdfLink!,
                    style: const TextStyle(color: grey),
                  ),
                const SizedBox(height: 18),
                if (pdfLink != null)
                  ListTile(
                    leading: const Icon(
                      Icons.picture_as_pdf,
                      color: purple,
                    ),
                    title: const Text('Ouvrir le document'),
                    onTap: () {
                      openPdf();
                    },
                  ),
                ListTile(
                  leading: const Icon(
                    Icons.link,
                    color: purple,
                  ),
                  title: Text(
                    pdfLink == null
                        ? 'Ajouter un lien'
                        : 'Modifier le lien',
                  ),
                  onTap: () {
                    Navigator.pop(dialogContext);
                    editPdfLink();
                  },
                ),
                if (pdfLink != null)
                  ListTile(
                    leading: const Icon(
                      Icons.delete_outline,
                      color: red,
                    ),
                    title: const Text('Supprimer le lien'),
                    onTap: () {
                      Navigator.pop(dialogContext);
                      deletePdf();
                    },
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
              onPressed: isSaving
                  ? null
                  : () => editNote(note),
              tooltip: 'Modifier la note',
              icon: const Icon(
                Icons.edit,
                color: purple,
                size: 22,
              ),
            ),
            IconButton(
              onPressed: isSaving
                  ? null
                  : () => deleteNote(note),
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
    String? subtitle,
    bool highlighted = false,
  }) {
    return Material(
      color: highlighted ? purple : Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: isSaving ? null : onTap,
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
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: highlighted ? Colors.white : dark,
                      ),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          fontSize: 12,
                          color: grey,
                        ),
                      ),
                    ],
                  ],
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
        onTap: isSaving ? null : onTap,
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
                        if (isLoading)
                          const Center(
                            child: CircularProgressIndicator(
                              color: purple,
                            ),
                          )
                        else if (hasError)
                          Column(
                            children: [
                              const Text(
                                'Impossible de charger les notes.',
                              ),
                              TextButton(
                                onPressed: loadData,
                                child: const Text('Réessayer'),
                              ),
                            ],
                          )
                        else ...[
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
                            subtitle: pdfLink == null
                                ? 'Ajouter un document'
                                : 'Document disponible',
                            onTap: showPdfOptions,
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
                          if (isSaving) ...[
                            const SizedBox(height: 14),
                            const Center(
                              child: CircularProgressIndicator(
                                color: purple,
                              ),
                            ),
                          ],
                        ],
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