import 'dart:io';

void main() {
  print("Olá! Bem-vindo à aula 02 do curso de Programação para Dispositivos Móveis!");
  print("Hoje, vamos aprender sobre as estruturas condicionais no Dart.");
  print("para começar, nos informe a sua nota de 0 a 10:");

  //recebendo a nota do usuário
  int nota = int.parse(stdin.readLineSync()!);
  print("Sua nota é $nota, então:");

  //verificando a nota e dando um feedback

  if (nota >= 9) {
      print("Aprovado com excelência!");
  } else if (nota >= 7){
      print("Está aprovado!");
  } else if (nota >= 5) {
      print("Está de recuperação.");
  } else if (nota < 5) {
      print("Está reprovado.");
  } else {
      print("Nota inválida. Por favor, insira um valor entre 0 e 10.");
  }
}