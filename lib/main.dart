import 'package:flutter/material.dart';
import 'ui/theme/app_theme.dart';
import 'ui/screens/splash_screen.dart';
import 'ui/screens/intro_screen.dart';
import 'ui/screens/home_screen.dart';
import 'ui/screens/alertas_list_screen.dart';
import 'ui/screens/alerta_form_screen.dart';
import 'ui/screens/regioes_screen.dart';
import 'ui/screens/satelites_screen.dart';
import 'ui/screens/previsao_screen.dart';

void main() {
  runApp(const AgroSatApp());
}

class AgroSatApp extends StatelessWidget {
  const AgroSatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'AgroSat',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute: '/',
      routes: {
        '/':              (context) => const SplashScreen(),
        '/intro':         (context) => const IntroScreen(),
        '/home':          (context) => const HomeScreen(),
        '/alertas_list':  (context) => const AlertasListScreen(),
        '/alerta_form':   (context) => const AlertaFormScreen(),
        '/regioes':       (context) => const RegioesScreen(),
        '/satelites':     (context) => const SatelitesScreen(),
        '/previsao':      (context) => const PrevisaoScreen(),
      },
    );
  }
}
