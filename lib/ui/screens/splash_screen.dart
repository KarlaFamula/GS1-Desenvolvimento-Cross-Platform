import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, '/intro');
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/agrosat_logo.png', width: 500),

            const SizedBox(height: 24),

            Text(
              'GLOBAL SOLUTION',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                letterSpacing: 6.0,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Equipe: Isaque Santana - Karla Louise',
              style: TextStyle(
                color: Color(0xFF38BDF8),
                fontSize: 14,
                fontStyle: FontStyle.italic,
                letterSpacing: 1.5,
              ),
            ),

            const SizedBox(height: 32),

            const CircularProgressIndicator(color: Color(0xFF22C55E)),

            const SizedBox(height: 16),

            const Text(
              'Conectando aos satélites...',
              style: TextStyle(color: Colors.white54, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
