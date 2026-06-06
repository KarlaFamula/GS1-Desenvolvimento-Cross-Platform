import 'package:flutter/material.dart';

class AlertasListScreen extends StatelessWidget {
  const AlertasListScreen({super.key});

  // Lista mockada – mesmo padrão do professor em missions_list_screen.dart
  final List<Map<String, dynamic>> alertas = const [
    {
      'titulo': 'Geada severa prevista',
      'regiao': 'Norte do Paraná – PR',
      'tipo': 'Geada',
      'severidade': 'Alta',
      'satelite': 'GOES-16 (NOAA)',
      'antecedencia': '48h',
      'icone': Icons.ac_unit,
    },
    {
      'titulo': 'Seca prolongada – risco crítico',
      'regiao': 'Cerrado – Mato Grosso – MT',
      'tipo': 'Seca',
      'severidade': 'Crítica',
      'satelite': 'CBERS-4A (INPE)',
      'antecedencia': '72h',
      'icone': Icons.wb_sunny,
    },
    {
      'titulo': 'Granizo – risco de dano a culturas',
      'regiao': 'Serra Gaúcha – RS',
      'tipo': 'Granizo',
      'severidade': 'Alta',
      'satelite': 'Sentinel-1 (ESA)',
      'antecedencia': '24h',
      'icone': Icons.grain,
    },
    {
      'titulo': 'Chuvas intensas – risco de enchente',
      'regiao': 'Vale do Itajaí – SC',
      'tipo': 'Chuva Intensa',
      'severidade': 'Moderada',
      'satelite': 'GOES-16 (NOAA)',
      'antecedencia': '72h',
      'icone': Icons.water,
    },
    {
      'titulo': 'Vento forte – risco a estufas',
      'regiao': 'Litoral Nordeste – CE',
      'tipo': 'Vento Forte',
      'severidade': 'Moderada',
      'satelite': 'Aqua (NASA)',
      'antecedencia': '36h',
      'icone': Icons.air,
    },
    {
      'titulo': 'Onda de calor – estresse hídrico',
      'regiao': 'Sertão Pernambucano – PE',
      'tipo': 'Calor Extremo',
      'severidade': 'Alta',
      'satelite': 'Terra (NASA)',
      'antecedencia': '48h',
      'icone': Icons.thermostat,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ALERTAS CLIMÁTICOS')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: alertas.length,
        itemBuilder: (context, index) {
          final alerta = alertas[index];
          return Card(
            color: Theme.of(context).colorScheme.surface,
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor:
                    _getSeveridadeCor(alerta['severidade']).withOpacity(0.2),
                child: Icon(
                  alerta['icone'] as IconData,
                  color: _getSeveridadeCor(alerta['severidade']),
                ),
              ),
              title: Text(
                alerta['titulo'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.white,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    alerta['regiao'],
                    style: const TextStyle(fontSize: 12, color: Colors.white54),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${alerta['satelite']} · ${alerta['antecedencia']} de antecedência',
                    style: const TextStyle(fontSize: 11, color: Colors.white38),
                  ),
                ],
              ),
              trailing: Chip(
                label: Text(
                  alerta['severidade'],
                  style: const TextStyle(fontSize: 11),
                ),
                backgroundColor:
                    _getSeveridadeCor(alerta['severidade']).withOpacity(0.2),
                side: BorderSide(color: _getSeveridadeCor(alerta['severidade'])),
              ),
            ),
          );
        },
      ),
    );
  }

  Color _getSeveridadeCor(String severidade) {
    switch (severidade) {
      case 'Crítica':
        return Colors.red;
      case 'Alta':
        return Colors.orange;
      case 'Moderada':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }
}
