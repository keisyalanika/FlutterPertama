import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:new_app/main.dart';

void main() {
  testWidgets('Pricing card renders package details', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Katalog Layanan IT'), findsOneWidget);
    expect(find.text('Paket Pemula'), findsOneWidget);
    expect(find.text('Paket Profesional'), findsOneWidget);
    expect(find.text('Paket Enterprise'), findsOneWidget);
    expect(find.text('Rp 1.500.000 / proyek'), findsOneWidget);
    expect(find.text('Rp 5.000.000 / proyek'), findsOneWidget);
    expect(find.text('Rp 12.000.000 / proyek'), findsOneWidget);
    expect(find.text('Terpopuler'), findsOneWidget);
    expect(
      find.widgetWithText(ElevatedButton, 'Lihat Detail Paket'),
      findsNWidgets(3),
    );
    expect(find.byIcon(Icons.laptop_mac), findsOneWidget);
  });

  testWidgets('Detail screen renders selected package content', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(
      find.widgetWithText(ElevatedButton, 'Lihat Detail Paket').at(1),
    );
    await tester.pumpAndSettle();

    expect(find.text('Detail Layanan IT'), findsOneWidget);
    expect(find.text('Paket Profesional'), findsOneWidget);
    expect(find.text('Rp 5.000.000 / proyek'), findsOneWidget);
    expect(find.text('Cakupan Fitur Termasuk:'), findsOneWidget);
    expect(find.text('Desain UI/UX Khusus'), findsOneWidget);
    expect(find.text('Setup Database Relasional'), findsOneWidget);
    expect(find.text('Konsultasi IT & Maintenance'), findsOneWidget);
    expect(find.text('Audit Keamanan Standar'), findsOneWidget);

    expect(find.text('Simpan Layanan Ini'), findsOneWidget);
    expect(find.byIcon(Icons.bookmark_border), findsOneWidget);
  });

  testWidgets('Save toggle changes state, icon, and shows snackbar', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(
      find.widgetWithText(ElevatedButton, 'Lihat Detail Paket').at(1),
    );
    await tester.pumpAndSettle();

    final saveButton = find.widgetWithText(ElevatedButton, 'Simpan Layanan Ini');
    await tester.ensureVisible(saveButton);
    await tester.pumpAndSettle();
    await tester.tap(saveButton);
    await tester.pumpAndSettle();

    expect(find.text('Tersimpan di Daftar Minat'), findsOneWidget);
    expect(find.byIcon(Icons.bookmark), findsOneWidget);

    expect(
      find.text('Paket Profesional disimpan ke daftar favorit!'),
      findsOneWidget,
    );

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Tersimpan di Daftar Minat'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tersimpan di Daftar Minat'));
    await tester.pumpAndSettle();

    expect(find.text('Simpan Layanan Ini'), findsOneWidget);
    expect(find.byIcon(Icons.bookmark_border), findsOneWidget);
    expect(
      find.text('Paket Profesional dihapus dari favorit.'),
      findsOneWidget,
    );
  });
}