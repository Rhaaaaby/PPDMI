import 'dart:io';

// Função nomeada para validar nome
bool validarNome(String nome) {
  final nomeTrim = nome.trim();
  return nomeTrim.length > 2;
}

// Função arrow para calcular idade aproximada
int calcularIdadeAproximada(int anoNasc) => DateTime.now().year - anoNasc;

// Função anônima armazenada em uma variável
var funcMsg = (String nome, int idade) => print("Aprovado! $nome tem aproximadamente $idade anos.");

void main() {
  print("Olá! Bem-vindo à aula 05 do curso de Programação para Dispositivos Móveis!");
  print("Hoje, vamos aprender sobre funções nomeadas, anônimas e arrow functions no Dart.");
  print("Para isso, vamos criar um programa que valida o nome e calcula a idade aproximada de uma pessoa.");

  print("Por favor, insira seu nome:");
  String nome = stdin.readLineSync()!;

  if (!validarNome(nome)) {
    print("Nome inválido. Por favor, insira um nome com mais de 2 caracteres.");
    return;
  }

  print("Por favor, insira seu ano de nascimento:");
  int anoNasc = int.parse(stdin.readLineSync()!);
  int idade = calcularIdadeAproximada(anoNasc);

  // Chamando a função anônima
  funcMsg(nome, idade);
}