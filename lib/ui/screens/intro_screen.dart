import 'package:flutter/material.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('BEM-VINDO'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacementNamed(context, '/');
          },
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.satellite_alt,
              size: 120,
              color: Color(0xFF38BDF8),
            ),
            const SizedBox(height: 32),
            Text(
              'Alertas que salvam colheitas',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            const Text(
              'O AgroSat usa dados reais de satélites da NASA, ESA e INPE para enviar alertas climáticos personalizados aos agricultores — com 24 a 72 horas de antecedência, mesmo sem internet.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, height: 1.6, color: Colors.white70),
            ),
            const SizedBox(height: 32),
            // Stat box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
                ),
              ),
              child: const Column(
                children: [
                  Text(
                    'R\$ 287 bilhões',
                    style: TextStyle(
                      color: Color(0xFF22C55E),
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'em perdas agropecuárias em 10 anos no Brasil\nFonte: CNM / Ministério da Integração',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 12, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacementNamed(context, '/home');
                },
                child: const Text('ACESSAR O SISTEMA'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
