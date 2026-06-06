import 'package:flutter/material.dart';

class SatelitesScreen extends StatelessWidget {
  const SatelitesScreen({super.key});

  final List<Map<String, dynamic>> satelites = const [
    {
      'nome': 'GOES-16',
      'agencia': 'NOAA (EUA)',
      'sensor': 'Imageamento atmosférico contínuo',
      'cobertura': 'América do Sul inteira',
      'passagem': 'Contínuo (geoestacionário)',
    },
    {
      'nome': 'CBERS-4A',
      'agencia': 'INPE / CNSA (Brasil/China)',
      'sensor': 'Câmera multiespectral WFI',
      'cobertura': 'Brasil completo',
      'passagem': '06/06/2026 às 09:42',
    },
    {
      'nome': 'Sentinel-1',
      'agencia': 'ESA (Europa)',
      'sensor': 'Radar SAR banda C',
      'cobertura': 'Sul e Sudeste',
      'passagem': '06/06/2026 às 07:15',
    },
    {
      'nome': 'Sentinel-2',
      'agencia': 'ESA (Europa)',
      'sensor': 'Óptico multiespectral',
      'cobertura': 'Sul e Sudeste',
      'passagem': '05/06/2026 às 10:30',
    },
    {
      'nome': 'Terra / Aqua',
      'agencia': 'NASA (EUA)',
      'sensor': 'MODIS – temperatura e vegetação',
      'cobertura': 'Global',
      'passagem': '06/06/2026 às 11:00',
    },
    {
      'nome': 'SMAP',
      'agencia': 'NASA (EUA)',
      'sensor': 'Umidade do solo',
      'cobertura': 'Global',
      'passagem': '06/06/2026 às 06:50',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SATÉLITES ATIVOS')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: satelites.length,
        itemBuilder: (context, index) {
          final sat = satelites[index];
          return Card(
            color: Theme.of(context).colorScheme.surface,
            margin: const EdgeInsets.only(bottom: 14),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                backgroundColor:
                    Theme.of(context).colorScheme.secondary.withOpacity(0.2),
                child: Icon(
                  Icons.satellite_alt,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              title: Text(
                sat['nome'],
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(
                    sat['agencia'],
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sat['sensor'],
                    style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Última passagem: ${sat['passagem']}',
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              trailing: Chip(
                label: const Text(
                  'ONLINE',
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                ),
                backgroundColor: Colors.green.withOpacity(0.2),
                side: const BorderSide(color: Colors.green),
              ),
            ),
          );
        },
      ),
    );
  }
}
