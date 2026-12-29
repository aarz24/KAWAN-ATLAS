import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kawan_atlas/app.dart';
import 'package:kawan_atlas/map_canvas.dart';
import 'package:kawan_domain/kawan_domain.dart';

void main() {
  testWidgets('shared venue pin exposes every filtered occurrence', (
    tester,
  ) async {
    final visible = browse(
      demoEvents(),
      const EventFilter(free: true, beginner: true, stepFree: true),
      'all',
    );
    final selected = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DemoMap(events: visible, onSelect: selected.add),
        ),
      ),
    );
    expect(visible.length, 3);
    await tester.tap(find.byTooltip('North Garden'));
    await tester.pumpAndSettle();
    expect(find.text('Garden morning stroll'), findsOneWidget);
    expect(find.text('Sunday easy roll'), findsOneWidget);
    await tester.tap(find.text('Garden morning stroll'));
    await tester.pumpAndSettle();
    expect(selected, ['garden']);
    await tester.tap(find.byTooltip('North Garden'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sunday easy roll'));
    await tester.pumpAndSettle();
    expect(selected, ['garden', 'roll']);
  });

  testWidgets('offline welcome has language, privacy, age and help', (
    tester,
  ) async {
    await tester.pumpWidget(const KawanApp());
    expect(find.text('Kawan Atlas'), findsOneWidget);
    expect(find.textContaining('Tanpa akun'), findsOneWidget);
    expect(find.text('Pilih tanggal'), findsOneWidget);
    await tester.tap(find.byTooltip('Dapatkan bantuan'));
    await tester.pumpAndSettle();
    expect(find.textContaining('layanan darurat'), findsOneWidget);
  });

  testWidgets('language change keeps offline welcome and local help', (
    tester,
  ) async {
    await tester.pumpWidget(const KawanApp());
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('A small step counts.'), findsOneWidget);
    await tester.tap(find.byTooltip('Get help now'));
    await tester.pumpAndSettle();
    expect(find.textContaining('local emergency services'), findsOneWidget);
  });

  testWidgets('adult demo saves once then family shell clears plans', (
    tester,
  ) async {
    await tester.pumpWidget(const KawanApp());
    await tester.tap(find.text('Pilih tanggal'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('OKE'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Lanjut'), 160);
    await tester.tap(find.text('Lanjut'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Jalan ke halte'), findsOneWidget);
    await tester.tap(find.text('Coba sendiri'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saya sudah mencoba'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Langkahmu dicatat'), findsOneWidget);
    await tester.tap(find.text('Peta').last);
    await tester.pumpAndSettle();
    expect(find.text('Saturday Easy Loop'), findsOneWidget);
    await tester.tap(find.text('Akses tanpa tangga'));
    await tester.pumpAndSettle();
    expect(find.text('Saturday Easy Loop'), findsNothing);
    await tester.tap(find.text('Akses tanpa tangga'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Lanjut').first);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Simpan rencana'), 120);
    await tester.tap(find.text('Simpan rencana'));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(find.text('Laporkan kegiatan'), 120);
    await tester.tap(find.text('Laporkan kegiatan'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Belum dikirim'), findsOneWidget);
    await tester.tap(find.text('Peta').first);
    await tester.pumpAndSettle();
    final otherCard = find.ancestor(
      of: find.text('Seated & standing stretch'),
      matching: find.byType(Card),
    );
    await tester.ensureVisible(otherCard);
    await tester.pumpAndSettle();
    await tester.tap(
      find.descendant(of: otherCard, matching: find.text('Lanjut')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Seated & standing stretch'), findsOneWidget);
    expect(find.textContaining('Belum dikirim'), findsNothing);
    await tester.tap(find.text('Saya').last);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Simulasikan pembatalan penyelenggara'),
      160,
    );
    await tester.tap(find.text('Simulasikan pembatalan penyelenggara'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hari ini').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('Dibatalkan'), findsOneWidget);
    await tester.tap(find.text('Saya').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beralih ke mode keluarga'));
    await tester.pumpAndSettle();
    expect(find.text('Gerak bersama'), findsOneWidget);
    expect(find.text('Rencanaku'), findsNothing);
  });
}
