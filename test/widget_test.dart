import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:studynote/main.dart';

void main() {
  testWidgets('Affichage de StudyNote', (tester) async {
    GoogleFonts.config.allowRuntimeFetching = false;
    await tester.pumpWidget(const StudyNoteApp());

    expect(find.text('StudyNote'), findsOneWidget);
    expect(find.text('Mes cours'), findsOneWidget);
  });
}