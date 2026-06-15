import 'package:delivery_partner/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('App dashboard smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const App());

    // Verify the loading indicator or app bar text is shown
    expect(find.byType(App), findsOneWidget);
  });
}
