import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:path_provider/path_provider.dart';
import 'dart:convert';
import 'dart:io';
import 'result_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});
  final String title;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int altura = 170;
  int peso = 65;
  late File arquivoJson;
  Map<String, dynamic> jsonDecodificado = {};

  @override
  void initState() {
    super.initState();
    inicializarArquivo();
  }

  Future<void> inicializarArquivo() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      arquivoJson = File('${dir.path}/imc.json');

      if (!await arquivoJson.exists()) {
        // Copia o JSON do assets para o armazenamento local
        final conteudoAsset = await rootBundle.loadString('lib/view/imc.json');
        await arquivoJson.writeAsString(conteudoAsset);
      }

      // Agora lê o arquivo (que já é gravável)
      final conteudo = await arquivoJson.readAsString();
      jsonDecodificado = jsonDecode(conteudo);

      setState(() {
        altura = jsonDecodificado['altura'] ?? 170;
        peso = jsonDecodificado['peso'] ?? 65;
      });
    } catch (e) {
      debugPrint('Erro ao carregar arquivo JSON: $e');
    }
  }

  double calcularImc() => (peso / (altura * altura)) * 10000;

  Future<void> salvarJson({
    required int altura,
    required int peso,
    required double imc,
    required String classificacao,
    required String faixa,
  }) async {
    jsonDecodificado = {
      'altura': altura,
      'peso': peso,
      'imc': imc,
      'classificacao': classificacao,
      'faixa_de_valor': faixa,
    };
    await arquivoJson.writeAsString(jsonEncode(jsonDecodificado));
  }

  void incrementeAltura() => setState(() => altura++);
  void decrementeAltura() => setState(() => altura--);
  void incrementePeso() => setState(() => peso++);
  void decrementePeso() => setState(() => peso--);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: Center(
          child: Text(
            widget.title,
            style: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            // --- ALTURA ---
            Padding(
              padding: const EdgeInsets.all(45.0),
              child: Container(
                height: 150,
                width: 350,
                decoration: BoxDecoration(
                  color: Colors.blueGrey,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: FloatingActionButton(
                        onPressed: decrementeAltura,
                        backgroundColor: Colors.black,
                        shape: const CircleBorder(),
                        child: const Icon(Icons.remove, color: Colors.lightGreen),
                      ),
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          altura.toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.w900,
                            fontSize: 60,
                          ),
                        ),
                        const Text(
                          'CM',
                          style: TextStyle(fontWeight: FontWeight.w900),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(30.0),
                      child: FloatingActionButton(
                        onPressed: incrementeAltura,
                        backgroundColor: Colors.black,
                        shape: const CircleBorder(),
                        child: const Icon(Icons.add, color: Colors.lightGreen),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --- PESO ---
            Container(
              height: 150,
              width: 350,
              decoration: BoxDecoration(
                color: Colors.blueGrey,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: FloatingActionButton(
                      onPressed: decrementePeso,
                      backgroundColor: Colors.black,
                      shape: const CircleBorder(),
                      child: const Icon(Icons.remove, color: Colors.lightGreen),
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        peso.toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 60,
                        ),
                      ),
                      const Text(
                        'Kg',
                        style: TextStyle(fontWeight: FontWeight.w900),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(30.0),
                    child: FloatingActionButton(
                      onPressed: incrementePeso,
                      backgroundColor: Colors.black,
                      shape: const CircleBorder(),
                      child: const Icon(Icons.add, color: Colors.lightGreen),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 50),

            // --- BOTÃO CALCULAR ---
            SizedBox(
              width: 170,
              height: 50,
              child: ElevatedButton(
                onPressed: () async {
                  double imcValor = calcularImc();
                  String classificacao;
                  String faixa;

                  if (imcValor < 18.5) {
                    classificacao = 'MAGREZA';
                    faixa = 'Menor que 18.5';
                  } else if (imcValor < 24.9) {
                    classificacao = 'NORMAL';
                    faixa = 'Entre 18.5 e 24.9';
                  } else if (imcValor < 29.9) {
                    classificacao = 'SOBREPESO';
                    faixa = 'Entre 25 e 29.9';
                  } else if (imcValor < 39.9) {
                    classificacao = 'OBESIDADE';
                    faixa = 'Entre 30 e 39.9';
                  } else {
                    classificacao = 'OBESIDADE GRAVE';
                    faixa = 'Maior que 40';
                  }

                  await salvarJson(
                    altura: altura,
                    peso: peso,
                    imc: imcValor,
                    classificacao: classificacao,
                    faixa: faixa,
                  );

                  if (!context.mounted) return;
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ResultPage(
                        imc: imcValor,
                        classificacao: classificacao,
                        faixa: faixa,
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                ),
                child: const Text(
                  'Calcular',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
