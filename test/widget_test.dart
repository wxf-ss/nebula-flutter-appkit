import 'package:flutter_test/flutter_test.dart';
import 'package:nebula_flutter_appkit/app/app.dart';
import 'package:nebula_flutter_appkit/core/config/app_env.dart';

void main() {
  testWidgets('home page renders app name', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp(env: AppEnv(name: 'dev', appName: 'Test', apiBaseUrl: 'https://x', enableDevTools: true, apiVersion: 'v1')));

    expect(find.text('Test'), findsOneWidget);
  });
}
