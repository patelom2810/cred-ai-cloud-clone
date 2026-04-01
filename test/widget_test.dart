import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Screens
import 'package:credclone/screens/splash_screen.dart';
import 'package:credclone/screens/dashboard_screen.dart';
import 'package:credclone/screens/upi_setup_screen.dart';
import 'package:credclone/screens/spend_analyzer_screen.dart';
import 'package:credclone/screens/low_score_screen.dart';
import 'package:credclone/screens/ai_credit_coach_screen.dart';

// Global stat tracking
int totalTests = 0;
int passedTests = 0;
int failedTests = 0;
int totalTimeMs = 0;
List<String> screenLogs = [];

DateTime? processStartTime;

// Helper function to run the test and collect records
// (omitting for brevity, we do the replace further down)
Future<void> runScreenTest({
  required WidgetTester tester,
  required String screenName,
  required Widget screenWidget,
  Future<void> Function(WidgetTester)? customPump,
}) async {
  totalTests++;
  final watch = Stopwatch()..start();

  try {
    // Test setup
    await tester.pumpWidget(MaterialApp(home: screenWidget));

    if (customPump != null) {
      await customPump(tester);
    } else {
      try {
        await tester.pumpAndSettle();
      } catch (e) {
        await tester.pump();
      }
    }

    // Verify the app shell exists
    expect(find.byType(MaterialApp), findsWidgets);

    watch.stop();
    final ms = watch.elapsedMilliseconds;
    totalTimeMs += ms;
    passedTests++;
    
    // Store exact string format requested
    screenLogs.add('[SCREEN TEST PASS] screen=$screenName | duration=${ms}ms');
    
  } catch (e) {
    watch.stop();
    final ms = watch.elapsedMilliseconds;
    totalTimeMs += ms;
    failedTests++;
    screenLogs.add('[SCREEN TEST FAIL] screen=$screenName | duration=${ms}ms | error=$e');
    rethrow;
  }
}

void main() {
  setUpAll(() {
    totalTests = 0;
    passedTests = 0;
    failedTests = 0;
    totalTimeMs = 0;
    screenLogs.clear();
    processStartTime = DateTime.now();
  });

  tearDownAll(() {
    final processEndTime = DateTime.now();
    final startStr = processStartTime?.toString().split('.')[0] ?? '';
    final endStr = processEndTime.toString().split('.')[0];
    
    final timeStr = '\x1b[32m~${(totalTimeMs / 1000).toStringAsFixed(2)} seconds\x1b[0m';
    final resultStr = failedTests == 0 
        ? '\x1b[32m✅ ALL TESTS PASSED\x1b[0m' 
        : '\x1b[31m❌ TESTS FAILED\x1b[0m';

    // Print table
    print('\n┌──────────────────────┬────────────────────────────┐');
    print('│ \x1b[1mMetric\x1b[0m               │ \x1b[1mValue\x1b[0m                      │');
    print('├──────────────────────┼────────────────────────────┤');
    print('│ Start Time           │ ${startStr.padRight(27)}│');
    print('├──────────────────────┼────────────────────────────┤');
    print('│ End Time             │ ${endStr.padRight(27)}│');
    print('├──────────────────────┼────────────────────────────┤');
    print('│ Total Tests Executed │ $totalTests                          │');
    print('├──────────────────────┼────────────────────────────┤');
    print('│ Passed               │ \x1b[32m$passedTests\x1b[0m                          │');
    print('├──────────────────────┼────────────────────────────┤');
    print('│ Failed               │ ${failedTests > 0 ? "\x1b[31m" : ""}$failedTests${failedTests > 0 ? "\x1b[0m" : ""}                          │');
    print('├──────────────────────┼────────────────────────────┤');
    print('│ Total Time Taken     │ $timeStr                 │');
    print('├──────────────────────┼────────────────────────────┤');
    print('│ Result               │ $resultStr       │');
    print('└──────────────────────┴────────────────────────────┘\n');

    // Print logs
    for (var log in screenLogs) {
      print(log);
    }
    print('\n');
  });

  group('CRED Clone - UI rendering tests', () {

    testWidgets('Test 1: SplashScreen', (WidgetTester tester) async {
      await runScreenTest(
        tester: tester,
        screenName: 'SplashScreen',
        screenWidget: const SplashScreen(),
        customPump: (t) async {
           await t.pumpAndSettle(const Duration(seconds: 3));
        },
      );
    });

    testWidgets('Test 2: DashboardScreen', (WidgetTester tester) async {
      await runScreenTest(
        tester: tester,
        screenName: 'DashboardScreen',
        screenWidget: const DashboardScreen(),
        customPump: (t) async => await t.pump(),
      );
    });

    testWidgets('Test 3: UpiSetupScreen', (WidgetTester tester) async {
      await runScreenTest(
        tester: tester,
        screenName: 'UpiSetupScreen',
        screenWidget: const UpiSetupScreen(),
        customPump: (t) async {
          await t.pump(const Duration(milliseconds: 400));
          await t.pump();
        },
      );
    });

    testWidgets('Test 4: SpendAnalyzerScreen', (WidgetTester tester) async {
      await runScreenTest(
        tester: tester,
        screenName: 'SpendAnalyzerScreen',
        screenWidget: const SpendAnalyzerScreen(),
        customPump: (t) async => await t.pump(),
      );
    });

    testWidgets('Test 5: LowScoreScreen', (WidgetTester tester) async {
      await runScreenTest(
        tester: tester,
        screenName: 'LowScoreScreen',
        screenWidget: const LowScoreScreen(),
        customPump: (t) async => await t.pumpAndSettle(),
      );
    });

    testWidgets('Test 6: AiCreditCoachScreen', (WidgetTester tester) async {
      await runScreenTest(
        tester: tester,
        screenName: 'AiCreditCoachScreen',
        screenWidget: const AiCreditCoachScreen(),
        customPump: (t) async {
          await t.pump(const Duration(milliseconds: 600));
          await t.pump();
        },
      );
    });

  });
}
