//Pegue o exercício anterior e reescreva a chamada na main() usando async/await ao invés de .then(). Adicione tratamento de erros com try/catch. Para testar o erro, faça a função lançar uma exceção ocasionalmente.
Future<String> BuscarApartamento(){
  return Future.delayed(Duration(seconds: 2), () {
    if (DateTime.now().second % 2 == 0) {
      return 'Apartamento encontrado: Apto 101';
    } else {
      throw Exception('Erro ao buscar apartamento');
    }
  });
}

void main() async {
  print('Buscando apartamento...');
  try {
    String resultado = await BuscarApartamento();
    print(resultado);
  } catch (error) {
    print('Erro: $error');
  }
}