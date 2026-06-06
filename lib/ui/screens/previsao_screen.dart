import 'package:flutter/material.dart';
import 'dart:math';

class PrevisaoScreen extends StatefulWidget {
  const PrevisaoScreen({super.key});

  @override
  State<PrevisaoScreen> createState() => _PrevisaoScreenState();
}

class _PrevisaoScreenState extends State<PrevisaoScreen> {
  final List<String> _regioes = [
    'Norte do Paraná',
    'Serra Gaúcha',
    'Cerrado Goiano',
    'Sertão Nordestino',
    'Vale do São Francisco',
    'Mata Sul Pernambucana',
    'Oeste Baiano',
    'Sul de Minas',
  ];

  final List<Map<String, dynamic>> _possiveisResultados = const [
    {
      'condicao': 'GEADA PREVISTA',
      'desc': 'Massa de ar frio detectada pelo GOES-16. Risco nas próximas 48h.',
      'cor': Color(0xFF38BDF8),
      'icone': Icons.ac_unit,
      'acao': 'Cubra as mudas e proteja o maquinário.',
    },
    {
      'condicao': 'SECA CRÍTICA',
      'desc': 'CBERS-4A indica déficit hídrico acumulado há 30 dias.',
      'cor': Color(0xFFF59E0B),
      'icone': Icons.wb_sunny,
      'acao': 'Reforce a irrigação nas primeiras horas da manhã.',
    },
    {
      'condicao': 'GRANIZO POSSÍVEL',
      'desc': 'Sentinel-1 detectou célula convectiva intensa na região.',
      'cor': Color(0xFFEF4444),
      'icone': Icons.grain,
      'acao': 'Proteja estufas e áreas abertas de cultivo.',
    },
    {
      'condicao': 'CONDIÇÃO NORMAL',
      'desc': 'Nenhum evento extremo detectado pelos satélites hoje.',
      'cor': Color(0xFF22C55E),
      'icone': Icons.check_circle,
      'acao': 'Continue o monitoramento. Próxima leitura em 6h.',
    },
    {
      'condicao': 'CHUVA INTENSA',
      'desc': 'Sistema frontal com acumulado de 100mm previsto em 48h.',
      'cor': Color(0xFF6366F1),
      'icone': Icons.water,
      'acao': 'Evite pulverizações e proteja plantios em várzeas.',
    },
  ];

  Map<String, dynamic>? _resultado;
  String? _regiaoSelecionada;
  bool _consultando = false;

  void _consultarPrevisao() async {
    setState(() {
      _consultando = true;
      _resultado = null;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      _regiaoSelecionada = _regioes[Random().nextInt(_regioes.length)];
      _resultado = _possiveisResultados[Random().nextInt(_possiveisResultados.length)];
      _consultando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('ORÁCULO CLIMÁTICO')),
      body: Column(
        children: [
          // Área de conteúdo com scroll
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 16),
                  const Icon(
                    Icons.travel_explore,
                    size: 90,
                    color: Colors.white24,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Consulte o risco climático\nda sua região agora',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 40),
                  if (_consultando)
                    Column(
                      children: const [
                        CircularProgressIndicator(color: Color(0xFF22C55E)),
                        SizedBox(height: 16),
                        Text(
                          'Consultando satélites...',
                          style: TextStyle(color: Colors.white54, fontSize: 14),
                        ),
                      ],
                    )
                  else if (_resultado != null) ...[
                    Text(
                      'Região analisada:',
                      style: const TextStyle(fontSize: 14, color: Colors.white54),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _regiaoSelecionada!,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: (_resultado!['cor'] as Color).withOpacity(0.5),
                          width: 1.5,
                        ),
                      ),
                      child: Column(
                        children: [
                          Icon(
                            _resultado!['icone'] as IconData,
                            size: 48,
                            color: _resultado!['cor'] as Color,
                          ),
                          const SizedBox(height: 12),
                          Text(
                            _resultado!['condicao'],
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: _resultado!['cor'] as Color,
                              letterSpacing: 1.5,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _resultado!['desc'],
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: (_resultado!['cor'] as Color).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.lightbulb_outline,
                                    color: Colors.white54, size: 16),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _resultado!['acao'],
                                    style: const TextStyle(
                                      color: Colors.white60,
                                      fontSize: 12,
                                      height: 1.4,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ] else
                    const Text(
                      'Toque no botão abaixo para consultar\nos dados dos satélites em tempo real',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Colors.white38),
                    ),
                ],
              ),
            ),
          ),
          // Botão fixo na base
          Container(
            padding: const EdgeInsets.all(24),
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _consultando ? null : _consultarPrevisao,
              child: const Text('CONSULTAR SATÉLITES'),
            ),
          ),
        ],
      ),
    );
  }
}
