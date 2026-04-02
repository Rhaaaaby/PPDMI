import 'dart:io';

// Função para ler um valor double do usuário
double lerDouble(String mensagem) {
  print(mensagem);
  return double.parse(stdin.readLineSync()!);
}

// Função para calcular a média
double calcularMedia(double totalConsumo, int dias) {
  return totalConsumo / dias;
}

// Função para exibir o relatório final
void exibirRelatorio(int dias, double totalConsumo, double media) {
  print("\nRelatório de Consumo de Dados");
  print("=============================");
  print("Dias monitorados: $dias");
  print("Consumo total: ${totalConsumo.toStringAsFixed(2)} MB");
  print("Consumo médio por dia: ${media.toStringAsFixed(2)} MB");
}

// Função para ler o consumo de um dia
double lerConsumoDia(int dia) {
  return lerDouble("Dia $dia: Quantos MB você consumiu?");
}

void main() {
  print("Olá! Bem-vindo à aula 04 do curso de Programação para Dispositivos Móveis!");
  print("Hoje, vamos criar uma calculadora modular para acompanhar o consumo de dados do seu celular.");
  print("Calculadora Modular de Consumo de Dados");
  print("----------------------------------------");

  print("Quantos dias de consumo de dados você teve?");
  int dias = int.parse(stdin.readLineSync()!);

  double totalConsumo = 0.0;

  for (int i = 1; i <= dias; i++) {
    double consumoDia = lerConsumoDia(i);
    totalConsumo += consumoDia;
  }

  double media = calcularMedia(totalConsumo, dias);

  exibirRelatorio(dias, totalConsumo, media);
}