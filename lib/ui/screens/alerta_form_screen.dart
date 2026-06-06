import 'package:flutter/material.dart';

class AlertaFormScreen extends StatefulWidget {
  const AlertaFormScreen({super.key});

  @override
  State<AlertaFormScreen> createState() => _AlertaFormScreenState();
}

class _AlertaFormScreenState extends State<AlertaFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomeController = TextEditingController();
  final _cidadeController = TextEditingController();
  final _culturaController = TextEditingController();

  String _estado = 'PR';
  String _tipoAlerta = 'Geada';
  bool _receberSms = false;

  final List<String> _estados = [
    'AC', 'AL', 'AM', 'BA', 'CE', 'DF', 'ES', 'GO',
    'MA', 'MG', 'MS', 'MT', 'PA', 'PB', 'PE', 'PI',
    'PR', 'RJ', 'RN', 'RO', 'RR', 'RS', 'SC', 'SE', 'SP', 'TO',
  ];

  void _salvarCadastro() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Propriedade cadastrada! Você receberá alertas em breve.'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _cidadeController.dispose();
    _culturaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('REGISTRAR PROPRIEDADE')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Nome do produtor
              TextFormField(
                controller: _nomeController,
                decoration: const InputDecoration(
                  labelText: 'Nome do Produtor',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Informe o nome do produtor' : null,
              ),
              const SizedBox(height: 20),

              // Cidade
              TextFormField(
                controller: _cidadeController,
                decoration: const InputDecoration(
                  labelText: 'Cidade',
                  prefixIcon: Icon(Icons.location_city),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Informe a cidade' : null,
              ),
              const SizedBox(height: 20),

              // Estado
              DropdownButtonFormField<String>(
                value: _estado,
                decoration: const InputDecoration(
                  labelText: 'Estado',
                  prefixIcon: Icon(Icons.map),
                ),
                dropdownColor: Theme.of(context).colorScheme.surface,
                items: _estados
                    .map((e) => DropdownMenuItem(
                          value: e,
                          child: Text(e,
                              style:
                                  const TextStyle(color: Colors.white)),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _estado = value!),
              ),
              const SizedBox(height: 20),

              // Cultura
              TextFormField(
                controller: _culturaController,
                decoration: const InputDecoration(
                  labelText: 'Cultura Principal (ex: Soja, Milho)',
                  prefixIcon: Icon(Icons.grass),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Informe a cultura principal' : null,
              ),
              const SizedBox(height: 20),

              // Tipo de alerta de interesse
              DropdownButtonFormField<String>(
                value: _tipoAlerta,
                decoration: const InputDecoration(
                  labelText: 'Alerta de maior risco na região',
                  prefixIcon: Icon(Icons.warning_amber),
                ),
                dropdownColor: Theme.of(context).colorScheme.surface,
                items: ['Geada', 'Seca', 'Granizo', 'Chuva Intensa', 'Vento Forte', 'Calor Extremo']
                    .map((tipo) => DropdownMenuItem(
                          value: tipo,
                          child: Text(tipo,
                              style: const TextStyle(color: Colors.white)),
                        ))
                    .toList(),
                onChanged: (value) => setState(() => _tipoAlerta = value!),
              ),
              const SizedBox(height: 20),

              // Receber SMS
              Card(
                color: Theme.of(context).colorScheme.surface,
                child: SwitchListTile(
                  title: const Text(
                    'Receber alertas via SMS',
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  subtitle: const Text(
                    'Funciona mesmo sem internet',
                    style: TextStyle(color: Colors.white54, fontSize: 12),
                  ),
                  value: _receberSms,
                  activeColor: Theme.of(context).colorScheme.primary,
                  onChanged: (value) => setState(() => _receberSms = value),
                ),
              ),
              const SizedBox(height: 36),

              ElevatedButton(
                onPressed: _salvarCadastro,
                child: const Text('CADASTRAR PROPRIEDADE'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
