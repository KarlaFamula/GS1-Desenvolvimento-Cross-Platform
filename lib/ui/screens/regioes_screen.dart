import 'package:flutter/material.dart';

class RegioesScreen extends StatefulWidget {
  const RegioesScreen({super.key});

  @override
  State<RegioesScreen> createState() => _RegioesScreenState();
}

class _RegioesScreenState extends State<RegioesScreen> {
  final List<Map<String, dynamic>> _regioes = const [
    {
      'nome': 'Dourados',
      'estado': 'MS',
      'cultura': 'Soja',
      'temperatura': '32°C',
      'umidade': '58%',
      'condicao': 'Parcialmente nublado',
      'alertas': 1,
    },
    {
      'nome': 'Londrina',
      'estado': 'PR',
      'cultura': 'Milho / Trigo',
      'temperatura': '18°C',
      'umidade': '82%',
      'condicao': 'Risco de geada',
      'alertas': 2,
    },
    {
      'nome': 'Petrolina',
      'estado': 'PE',
      'cultura': 'Uva / Manga',
      'temperatura': '41°C',
      'umidade': '22%',
      'condicao': 'Onda de calor',
      'alertas': 1,
    },
    {
      'nome': 'Bento Gonçalves',
      'estado': 'RS',
      'cultura': 'Uva',
      'temperatura': '14°C',
      'umidade': '90%',
      'condicao': 'Risco de granizo',
      'alertas': 1,
    },
    {
      'nome': 'Barreiras',
      'estado': 'BA',
      'cultura': 'Soja / Algodão',
      'temperatura': '35°C',
      'umidade': '40%',
      'condicao': 'Ensolarado',
      'alertas': 0,
    },
  ];

  String _busca = '';

  List<Map<String, dynamic>> get _regioesFiltradas {
    if (_busca.isEmpty) return _regioes;
    final q = _busca.toLowerCase();
    return _regioes
        .where((r) =>
            r['nome'].toLowerCase().contains(q) ||
            r['estado'].toLowerCase().contains(q) ||
            r['cultura'].toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('REGIÕES MONITORADAS')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Barra de busca
            TextField(
              onChanged: (v) => setState(() => _busca = v),
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Buscar por região, estado ou cultura...',
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon: const Icon(Icons.search, color: Colors.white54),
                filled: true,
                fillColor: Theme.of(context).colorScheme.surface,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Lista
            Expanded(
              child: _regioesFiltradas.isEmpty
                  ? const Center(
                      child: Text(
                        'Nenhuma região encontrada.',
                        style: TextStyle(color: Colors.white54),
                      ),
                    )
                  : ListView.builder(
                      itemCount: _regioesFiltradas.length,
                      itemBuilder: (context, index) {
                        final r = _regioesFiltradas[index];
                        return Card(
                          color: Theme.of(context).colorScheme.surface,
                          margin: const EdgeInsets.only(bottom: 12),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            r['nome'],
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            '${r['estado']} · ${r['cultura']}',
                                            style: const TextStyle(
                                              color: Colors.white54,
                                              fontSize: 12,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Chip(
                                      label: Text(
                                        r['alertas'] > 0
                                            ? '${r['alertas']} alerta${r['alertas'] > 1 ? 's' : ''}'
                                            : 'Normal',
                                        style: const TextStyle(fontSize: 11),
                                      ),
                                      backgroundColor: (r['alertas'] > 0
                                              ? Colors.red
                                              : Colors.green)
                                          .withOpacity(0.2),
                                      side: BorderSide(
                                        color: r['alertas'] > 0
                                            ? Colors.red
                                            : Colors.green,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    _buildWeatherInfo(
                                        Icons.thermostat,
                                        r['temperatura'],
                                        const Color(0xFFF97316)),
                                    const SizedBox(width: 12),
                                    _buildWeatherInfo(
                                        Icons.water_drop,
                                        r['umidade'],
                                        const Color(0xFF38BDF8)),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        r['condicao'],
                                        style: const TextStyle(
                                          color: Colors.white54,
                                          fontSize: 11,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherInfo(IconData icon, String valor, Color cor) {
    return Row(
      children: [
        Icon(icon, color: cor, size: 14),
        const SizedBox(width: 4),
        Text(
          valor,
          style: TextStyle(color: cor, fontSize: 12, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
