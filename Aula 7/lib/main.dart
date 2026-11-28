import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MaterialApp(home: TabuadaPage()));
}

class TabuadaPage extends StatefulWidget {
  const TabuadaPage({super.key});

  @override
  State<TabuadaPage> createState() => _TabuadaPageState();
}

class _TabuadaPageState extends State<TabuadaPage> {
  final _random = Random();
  final _controller = TextEditingController();
  late int _a = _random.nextInt(10) + 1;
  late int _b = _random.nextInt(10) + 1;
  String _resposta = '';

  void _proximaOperacao() {
    setState(() {
      final anterior = (_a - 1) * 10 + (_b - 1);
      final proxima = (anterior + 1 + _random.nextInt(99)) % 100;
      _a = proxima ~/ 10 + 1;
      _b = proxima % 10 + 1;
      _resposta = '';
      _controller.clear();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final acertou = int.tryParse(_resposta) == _a * _b;

    return Scaffold(
      appBar: AppBar(title: const Text('Treino de tabuada')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: SizedBox(
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('$_a × $_b = ?', style: const TextStyle(fontSize: 32)),
                const SizedBox(height: 16),
                TextField(
                  controller: _controller,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: (valor) => setState(() => _resposta = valor),
                  decoration: InputDecoration(
                    labelText: 'Sua resposta',
                    border: const OutlineInputBorder(),
                    suffixIcon: _resposta.isEmpty
                        ? null
                        : Icon(
                            acertou ? Icons.check_circle : Icons.cancel,
                            color: acertou ? Colors.green : Colors.red,
                            semanticLabel: acertou ? 'Correto' : 'Incorreto',
                          ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: _proximaOperacao,
                  child: const Text('Próxima operação'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
