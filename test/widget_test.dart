import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  Future<void> pumpApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(500, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const KosFinderMini());
    await tester.pumpAndSettle();
  }

  testWidgets('menampilkan 6 data kos', (tester) async {
    await pumpApp(tester);
    expect(find.byType(Card), findsNWidgets(6));
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Teratai'), findsOneWidget);
  });

  testWidgets('pencarian case-insensitive dan empty state', (tester) async {
    await pumpApp(tester);

    await tester.enterText(find.byType(TextField), 'mel');
    await tester.pumpAndSettle();
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.text('Kos Kenanga'), findsNothing);

    await tester.enterText(find.byType(TextField), 'MEL');
    await tester.pumpAndSettle();
    expect(find.text('Kos Melati'), findsOneWidget);
    expect(find.byType(Card), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'xyz');
    await tester.pumpAndSettle();
    expect(find.text('Kos tidak ditemukan'), findsOneWidget);
    expect(find.byType(Card), findsNothing);
  });

  testWidgets('tombol favorit berubah on dan off', (tester) async {
    await pumpApp(tester);
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(find.byIcon(Icons.favorite_border).first);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    await tester.tap(find.byIcon(Icons.favorite).first);
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.favorite), findsNothing);
  });
}
