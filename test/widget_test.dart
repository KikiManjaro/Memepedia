import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:memepedia/loading.dart';
import 'package:memepedia/searchdelegate.dart';
import 'package:memepedia/theme.dart';

void main() {
  test('AppTheme exposes the dark palette used across the app', () {
    expect(AppTheme.darkColor, const Color(0xFF2e282a));
    expect(AppTheme.brightColor, const Color(0xFFF4EDED));
    expect(AppTheme.brightAccent, const Color(0xFF7a89c2));
    expect(AppTheme.darkAccent, const Color(0xFFe77728));
  });

  testWidgets('CustomLoading renders a spinner', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: Center(child: CustomLoading()))),
    );

    expect(find.byType(CustomLoading), findsOneWidget);
    expect(find.byType(SpinKitThreeBounce), findsOneWidget);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('Search suggestion list is filtered as the user types',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (BuildContext context) => Scaffold(
            body: ElevatedButton(
              child: const Text('open search'),
              onPressed: () => showSearch(
                context: context,
                delegate: CustomSearchDelegate(),
              ),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('open search'));
    await tester.pumpAndSettle();

    expect(find.text('Try searching for'), findsOneWidget);
    expect(find.text('Drake Hotline Bling'), findsOneWidget);
    expect(find.text('Distracted Boyfriend'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'drake');
    await tester.pump();

    expect(find.text('Drake Hotline Bling'), findsOneWidget);
    expect(find.text('Distracted Boyfriend'), findsNothing);
    expect(find.byIcon(Icons.clear), findsOneWidget);
  });
}
