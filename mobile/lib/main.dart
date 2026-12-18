import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/routes/app_routes.dart';
import 'core/routes/route_generator.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'services/storage_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await StorageService.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const KlikKomporApp(),
    ),
  );
}

class KlikKomporApp extends StatelessWidget {
  const KlikKomporApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KlikKompor',
      theme: AppTheme.lightTheme,
      // Halaman pertama: Splash Screen
      initialRoute: AppRoutes.splash,
      onGenerateInitialRoutes: (_) => [
        RouteGenerator.generateRoute(
          const RouteSettings(name: AppRoutes.splash),
        ),
      ],
      onGenerateRoute: RouteGenerator.generateRoute,
    );
  }
}
