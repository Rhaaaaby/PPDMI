import 'dart:io';

// Definindo a classe Livro
class Livro {
  final String titulo;
  final String autor;
  int paginas;
  bool _disponivel = true; // Atributo privado

  Livro(this.titulo, this.autor, this.paginas);

  // Método para emprestar o livro

  void emprestar() {
    if (_disponivel) {
      _disponivel = false;
      print("O livro '$titulo' de $autor foi emprestado.");
    }
  }

  void devolver() {
    if (!_disponivel) {
      _disponivel = true;
      print("O livro '$titulo' de $autor foi devolvido e está disponível.");
    }
  }

  void status() {
    String estado = _disponivel ? "disponível" : "emprestado";
    print("O livro '$titulo' de $autor está atualmente $estado.");
  }

  void info() {
    String estado = _disponivel ? "disponível" : "emprestado";
    print("Título: $titulo por $autor (${paginas}p - $estado)");
  }
}

// Definindo a classe Biblioteca

class Biblioteca {
  List<Livro> _catalogo = [];

  void adicionarLivro(Livro livro) {
    _catalogo.add(livro);
    print("Livro '${livro.titulo}' adicionado à biblioteca.");
  }

  void exibirCatalogo() {
    print("Catálogo da Biblioteca:");
    for (var livro in _catalogo) {
      livro.info();
    }
  }

  void livrosDisponiveis() {
    print("Livros disponíveis:");
    for (var livro in _catalogo.where((livro) => livro._disponivel)) {
      livro.info();
    }
  }
}


void main() {
  print("Olá! Bem-vindo à aula 06 do curso de Programação para Dispositivos Móveis!");
  print("Hoje, vamos aprender sobre classes, objetos e métodos no Dart.");
  print("Vamos construir uma biblioteca simples!");
  print("-----------------------------------------------");


  //criando a biblioteca uni
  Biblioteca uni = Biblioteca();

  print("Criamos a biblioteca 'Uni' para gerenciar nossos livros.");
  print("Agora, vamos adicionar alguns livros ao catálogo da biblioteca e testar os métodos de empréstimo e devolução.");
  print("----------------------------------------------");
  print("Livros da Lista de Leitura:");

  //adicionando livros à biblioteca
  uni.adicionarLivro(Livro("1984", "George Orwell", 328));
  uni.adicionarLivro(Livro("O Senhor dos Anéis", "J.R.R. Tolkien", 1178));
  uni.adicionarLivro(Livro("Dom Casmurro", "Machado de Assis", 256));
  uni.adicionarLivro(Livro("Império do Vampiro", "Jay Kristoff", 970));

  print("Vamos emprestar e devolver alguns livros para ver como funciona o sistema de empréstimo da biblioteca.");
  print("----------------------------------------------");

  Livro livro1 = uni._catalogo[0]; // Acessando o primeiro livro do catálogo
  Livro livro2 = uni._catalogo[2]; // Acessando o segundo livro do catálogo

  livro1.emprestar();
  livro2.emprestar();

  print("----------------------------------------------");

  livro1.devolver();

  print("----------------------------------------------");

  uni.exibirCatalogo();

  print("----------------------------------------------");

  uni.livrosDisponiveis();

  print("Obrigado por participar da biblioteca 'Uni'! Esperamos que tenha gostado de aprender sobre classes, objetos e métodos no Dart. Até a próxima aula!");
}