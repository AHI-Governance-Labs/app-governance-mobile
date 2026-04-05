import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:ahi_governance_app/app.dart';
import 'package:ahi_governance_app/src/core/app_dependencies.dart';

void main() {
  testWidgets('renders AHI Governance qualify entry', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    final dependencies = AppDependencies.createForTesting();
    await dependencies.sessionController.initialize();
    await tester.pumpWidget(
      AhiGovernanceApp(dependencies: dependencies),
    );
    await tester.pumpAndSettle();

    expect(find.text('Qualify'), findsWidgets);
    expect(find.text('Start in the intake corridor.'), findsOneWidget);
    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Technical Audit'), findsOneWidget);
  });
}
