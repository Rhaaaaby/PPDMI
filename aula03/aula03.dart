import 'dart:io';

void main() {
  print("Olá! Bem-vindo à aula 03 do curso de Programação para Dispositivos Móveis!");
  print("Hoje, vamos aprender sobre os loops no Dart. Por isso, vamos criar um programa para acompanhar o seu treino de exercícios.");

  print("Quantos dias de treino você fez?");
  int dias = int.parse(stdin.readLineSync()!);

  int totalRepeticoes = 0;

  for (int i = 1; i <= dias; i++) {
    print("Dia $i: Quantas repetições você fez?");
    int repeticoes = int.parse(stdin.readLineSync()!);
    totalRepeticoes += repeticoes;
  }

  double mediaRepeticoes = totalRepeticoes / dias;

  print("\nRelatório Final");
  print("-----------------");
  print("Total de dias de treino: $dias");
  print("Total de repetições: $totalRepeticoes");
  print("Média de repetições por dia: ${mediaRepeticoes.toStringAsFixed(2)}");
}