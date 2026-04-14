import 'package:flutter_test/flutter_test.dart';

import 'package:alameed_coffee_mobile_new/main.dart';

void main() {
  testWidgets('App bootstraps without errors', (WidgetTester tester) async {
    // The AppRoot widget is the new root — not MyApp (which no longer exists).
    // This is a placeholder smoke test; add real widget tests per feature.
    await tester.pumpWidget(const AppRoot());
    expect(find.byType(AppRoot), findsOneWidget);
  });
}
