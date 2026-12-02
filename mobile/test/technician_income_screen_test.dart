import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:klikkompor_mobile/core/theme/app_theme.dart';
import 'package:klikkompor_mobile/screens/technician/technician_income_screen.dart';
import 'package:klikkompor_mobile/services/storage_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await StorageService.init();
  });

  const viewports = <({String label, Size size})>[
    (label: '360x640', size: Size(360, 640)),
    (label: '411x891', size: Size(411, 891)),
    (label: '800x1280', size: Size(800, 1280)),
  ];

  for (final viewport in viewports) {
    testWidgets(
      'halaman pendapatan teknisi tampil tanpa layout error pada ${viewport.label}',
      (tester) async {
        tester.view.physicalSize = viewport.size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);

        await tester.pumpWidget(
          MaterialApp(
            theme: AppTheme.lightTheme,
            home: const Scaffold(body: TechnicianIncomeScreen()),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(seconds: 1));

        expect(find.text('Dompet & Pendapatan'), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }
}
