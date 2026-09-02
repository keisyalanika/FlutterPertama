import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:new_app/main.dart';

void main() {
  testWidgets('Pricing card renders package details', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Layanan IT'), findsOneWidget);
    expect(find.text('Paket Profesional'), findsOneWidget);
    expect(find.text('Rp 5.000.000'), findsOneWidget);
    expect(find.text('/ proyek'), findsOneWidget);
    expect(find.text('Rekomendasi'), findsOneWidget);
    expect(find.widgetWithText(ElevatedButton, 'Pilih Paket'), findsOneWidget);

    for (final feature in [
      'Desain UI/UX Khusus',
      'Setup Database',
      'Konsultasi IT',
      'Maintenance Sistem',
    ]) {
      expect(find.text(feature), findsOneWidget);
    }

    expect(find.byIcon(Icons.laptop_mac), findsOneWidget);
  });

  testWidgets('Button shows snackbar when pressed', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    final button = find.widgetWithText(ElevatedButton, 'Pilih Paket');
    await tester.ensureVisible(button);
    await tester.pumpAndSettle();

    await tester.tap(button);
    await tester.pump();

    expect(find.text('Paket Profesional dipilih!'), findsOneWidget);
  });
}
