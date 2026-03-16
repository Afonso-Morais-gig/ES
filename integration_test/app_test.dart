import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:firstapp/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('end-to-end test', () {
    testWidgets('verify app says hi to Afonso', (tester) async {
      // boot the app
      app.main();
      
      // wait for all animations and loading to finish
      await tester.pumpAndSettle();
      
      // check if your exact text exists on the screen
      expect(find.text('Hi! my name is Afonso Morais'), findsOneWidget);
    });
  });
}
