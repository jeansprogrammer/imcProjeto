import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final double imc;
  final String classificacao;
  final String faixa;

  const ResultPage({
    super.key,
    required this.imc,
    required this.classificacao,
    required this.faixa,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Resultado do IMC'),
        backgroundColor: Colors.blueGrey,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Seu IMC: ${imc.toStringAsFixed(2)}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              classificacao,
              style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              faixa,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: SizedBox(width: 170, height: 50, child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.black,
                ),
                child: const Text(
                  'Voltar',
                  style: TextStyle
                  (fontWeight: FontWeight.w900, fontSize: 20),
                ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
