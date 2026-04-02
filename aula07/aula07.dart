import 'dart:io';

abstract class Animal {
  String nome;
  Animal(this.nome);
  void som();  // abstrato
}

class Cachorro extends Animal {
  Cachorro(String n) : super(n);
  @override
  void som() => print("$nome: Au!");
}

class Gato extends Animal {
  Gato(String n) : super(n);
  @override
  void som() => print("$nome: Miau!");
}

void main() {
  List<Animal> zoo = [Cachorro("Rex"), Gato("Mimi")];
  for (var a in zoo) a.som();
}

