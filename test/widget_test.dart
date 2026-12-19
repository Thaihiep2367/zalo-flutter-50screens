import 'package:flutter_test/flutter_test.dart';
import 'package:zalo_redesign/core/routes/app_routes.dart';
import 'package:zalo_redesign/main.dart';

void main() {
  test('AppRoutes registers exactly 50 unique screens across 5 modules', () {
    expect(AppRoutes.allScreens.length, 50);
    for (var m = 1; m <= 5; m++) {
      expect(AppRoutes.allScreens.where((s) => s.module == m).length, 10);
    }
    for (final s in AppRoutes.allScreens) {
      expect(AppRoutes.builders.containsKey(s.route), isTrue);
    }
  });

  testWidgets('ZaloRedesignApp boots on OnboardingScreen cleanly', (tester) async {
    await tester.pumpWidget(const ZaloRedesignApp());
    expect(find.text('Zalo'), findsOneWidget);
    expect(find.text('Đăng nhập'), findsOneWidget);
  });
}
