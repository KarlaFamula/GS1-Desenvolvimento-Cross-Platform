import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CENTRAL AGROSAT')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Status bar
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: Theme.of(context).colorScheme.primary.withOpacity(0.4),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildStat('6', 'Alertas Ativos', const Color(0xFFEF4444)),
                  _buildStat('6', 'Satélites', const Color(0xFF38BDF8)),
                  _buildStat('5', 'Regiões', const Color(0xFF22C55E)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _buildMenuCard(
              context,
              title: 'Alertas Climáticos',
              subtitle: 'Ver todos os alertas ativos',
              icon: Icons.warning_amber_rounded,
              route: '/alertas_list',
            ),
            const SizedBox(height: 12),
            _buildMenuCard(
              context,
              title: 'Registrar Propriedade',
              subtitle: 'Cadastre sua região para receber alertas',
              icon: Icons.add_location_alt,
              route: '/alerta_form',
            ),
            const SizedBox(height: 12),
            _buildMenuCard(
              context,
              title: 'Regiões Monitoradas',
              subtitle: 'Condições climáticas por região',
              icon: Icons.map,
              route: '/regioes',
            ),
            const SizedBox(height: 12),
            _buildMenuCard(
              context,
              title: 'Satélites Ativos',
              subtitle: 'NASA, ESA e INPE em operação',
              icon: Icons.satellite_alt,
              route: '/satelites',
            ),
            const SizedBox(height: 12),
            _buildMenuCard(
              context,
              title: 'Oráculo Climático',
              subtitle: 'Descubra o risco da sua região hoje',
              icon: Icons.cloud,
              route: '/previsao',
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required String route,
  }) {
    return Card(
      color: Theme.of(context).colorScheme.surface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              Icon(icon, size: 36, color: Theme.of(context).colorScheme.primary),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 12, color: Colors.white54),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.white38, size: 16),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStat(String valor, String label, Color cor) {
    return Column(
      children: [
        Text(
          valor,
          style: TextStyle(
            color: cor,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white54, fontSize: 11),
        ),
      ],
    );
  }
}
