//Crie 4 funções que simulam chamadas de API diferentes: buscarProdutos(), buscarCategorias(), buscarPromocoes() e buscarDestaques(). Use Future.wait() para executar todas ao mesmo tempo. Meça o tempo total de execução e compare com execução sequencial.

Future<String> buscarProdutos() {
  return Future.delayed(Duration(seconds: 2), () => 'Lista de produtos', );
}

Future<String> buscarCategorias(){
  return Future.delayed(Duration(seconds: 3), () => 'Lista de categorias', );
}

Future<String> buscarPromocoes(){
  return Future.delayed(Duration(seconds: 4), () => 'Lista de promoções', );
}

Future<String> buscarDestaques(){
  return Future.delayed(Duration(seconds: 5), () => 'Lista de destaques', );
}

void main() async {
  final stopwatch = Stopwatch()..start();
  
  print('Execução sequencial:');
  String produtos = await buscarProdutos();
  print(produtos);
  String categorias = await buscarCategorias();
  print(categorias);
  String promocoes = await buscarPromocoes();
  print(promocoes);
  String destaques = await buscarDestaques();
  print(destaques);

  stopwatch.stop();
  print('Tempo total execução sequencial: ${stopwatch.elapsed.inSeconds} segundos');
  stopwatch.reset();
  print('\nExecução paralela:');
  stopwatch.start();
  
  List<Future<String>> futures = [
    buscarProdutos(),
    buscarCategorias(),
    buscarPromocoes(),
    buscarDestaques(),
  ];

  List<String> resultados = await Future.wait(futures);
  
  resultados.forEach(print);

  stopwatch.stop();
  print('Tempo total execução paralela: ${stopwatch.elapsed.inSeconds} segundos');
}