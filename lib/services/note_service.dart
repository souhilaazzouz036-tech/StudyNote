import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class NoteService {
  static final NoteService _instance = NoteService._internal();

  factory NoteService() {
    return _instance;
  }

  NoteService._internal();

  static const String storageKey = 'studynote_notes';

  final SharedPreferencesAsync preferences =
      SharedPreferencesAsync();

  Future<void> saveNotes(List<Note> notes) async {
    final data = jsonEncode(
      notes.map((note) => note.toJson()).toList(),
    );

    await preferences.setString(storageKey, data);
  }

  Future<List<Note>> loadNotes() async {
    final data = await preferences.getString(storageKey);

    if (data == null) {
      final initialNotes = [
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

      await saveNotes(initialNotes);

      return initialNotes;
    }

    final List<dynamic> decoded = jsonDecode(data);

    return decoded.map((item) {
      return Note.fromJson(
        Map<String, dynamic>.from(item as Map),
      );
    }).toList();
  }

  Future<void> savePdfLink(
    String course,
    String link,
  ) async {
    await preferences.setString(
      'studynote_pdf_$course',
      link,
    );
  }

  Future<String?> loadPdfLink(String course) async {
    return await preferences.getString(
      'studynote_pdf_$course',
    );
  }

  Future<void> deletePdfLink(String course) async {
    await preferences.remove(
      'studynote_pdf_$course',
    );
  }
}