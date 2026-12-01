import 'package:flutter_test/flutter_test.dart';
import 'package:catalog_app_final/main.dart';

void main() {
  testWidgets('Catalog app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const CatalogApp());

    expect(find.text('My Catalog'), findsOneWidget);
    expect(find.text('Featured Products'), findsOneWidget);
  });
} 