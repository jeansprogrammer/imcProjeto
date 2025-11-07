import 'dart:convert';
import 'dart:io';

void main() async {
  //ROTA PARA ARQUIVO JSON
  final arquivo = File('imc.json');

  //LENDO ARQUIVO JSON
  final conteudoJson = await arquivo.readAsString();

  //TRANSFORMANDO ARQUIVO JSON(MAP) EM LISTA
  final jsonDecodificado = jsonDecode(conteudoJson);

  //PEGANDO ALTURA E PESO DO JSON
  int altura = jsonDecodificado['altura'];
  int peso = jsonDecodificado['peso'];

  //FAZENDO CONTA
  double imcValor = (peso / (altura * altura)) * 10000;

  //ENVIANDO IMC PARA JSON
  jsonDecodificado['imc'] = imcValor;

  String classificacao;
  String imc;

  if (imcValor < 18.5) {
    classificacao = 'MAGREZA';
    imc = 'Menor que 18.5';
  } else if (imcValor < 24.9) {
    classificacao = 'NORMAL';
    imc = 'Entre 18.5 e 24.9';
  } else if (imcValor < 29.9) {
    classificacao = 'SOBREPESO';
    imc = 'Entre 25 e 29.9';
  } else if (imcValor < 39.9) {
    classificacao = 'OBESIDADE';
    imc = 'Entre 30 e 39.9';
  } else {
    classificacao = 'OBESIDADE GRAVE';
    imc = 'Maior que 40';
  }

  //ENVIANDO CLASS. E FAIXA. PARA JSON
  jsonDecodificado['classificacao'] = classificacao;
  jsonDecodificado['faixa_de_valor'] = imc;

  //TRANSFORMANDO LISTA EM ARQUIVO JSON(MAP)
  final jsonCodificado = jsonEncode(jsonDecodificado);

  //ESCREVENDO EM ARQUIVO JSON
  arquivo.writeAsString(jsonCodificado);
}
