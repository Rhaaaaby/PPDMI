import 'dart:io';

void main() {
    print("Olá! Bem-vindo ao curso de Programação para Dispositivos Móveis!");
    print("Hoje, estamos sendo introduzidos à linguagem Dart na aula 01.");
    print("Vamos começar com um simples programa que imprime uma mensagem na tela, usando perguntas básicas ao usuário.");

    //perguntando o dado "nome" para o usuário
    print("Primeiro: Qual é o seu nome?");
    String nome = stdin.readLineSync()!;
    print("Olá, $nome! É um prazer conhecê-lo.");

    //perguntando o dado "idade" para o usuário
    print("Agora, preciso saber sua idade. Quantos anos você tem?");
    int idade = int.parse(stdin.readLineSync()!);

    //calculando o ano de nascimento do usuário
    int anoAtual = DateTime.now().year;
    print("Ótimo, $nome! Você tem $idade anos. Isso significa que você nasceu em ${anoAtual - idade}, certo?");

    //perguntando o dado "altura" para o usuário
    print("Agora, me diga sua altura em metros. Por exemplo, 1.75");
    double altura = double.parse(stdin.readLineSync()!);
    print("Entendi, $nome! Sua altura é de $altura metros.");

    //finalização com resumo dos dados fornecidos pelo usuário
    print("Muito obrigada! Com os dados que você forneceu, agora sabemos que você é $nome, tem $idade anos, nasceu em ${anoAtual - idade} e tem uma altura de $altura metros.");
    print("Até mais!");
}