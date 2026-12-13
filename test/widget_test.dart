import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:cat_shelter/screens/cat_detail_page.dart';
import 'package:cat_shelter/data/mock_cats.dart';

void main() {
  testWidgets('shows errors for empty form', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: CatDetailPage(cat: mockCats.first)),
    );

    await tester.tap(find.text('Хочу познакомиться'));

    await tester.pump();

    expect(find.text('Некорректное имя'), findsOneWidget);
    expect(find.text('Некорректный email'), findsOneWidget);
  });

  testWidgets('correctly validates name and email', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: CatDetailPage(cat: mockCats.first)),
    );

    await tester.enterText(find.byType(TextFormField).first, 'Anna');
    await tester.enterText(find.byType(TextFormField).last, 'anna@example.com');

    await tester.tap(find.text('Хочу познакомиться'));

    await tester.pump();

    expect(find.text('Некорректный email'), findsNothing);
    expect(find.text('Некорректное имя'), findsNothing);
  });
}
