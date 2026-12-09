import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:kosfinder_mini/main.dart';

void main() {
  testWidgets('menampilkan 6 kartu data kos', (tester) async {
    tester.view.physicalSize = const Size(500, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const KosFinderMini());
    await tester.pumpAndSettle();
    expect(find.byType(Card), findsNWidgets(6));
    expect(find.text('Kos Melati'), findsOneWidget);
  });
}
