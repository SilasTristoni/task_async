//Crie uma função buscarConfiguracao(String chave) que retorna Future<String?>. Implemente um cache local (Map) que pode ou não ter o valor. Use os operadores ?., ??, e ! Adequadamente. Se o valor não estiver no cache, busque de uma 'API' (simule comFuture.delayed).


import 'dart:async';
Map<String, String> cache = {
  'tema': 'escuro',
  'idioma': 'português',
};

Future<String?> buscarConfiguracao(String chave) {
  String? valorCache = cache[chave];
  if (valorCache != null) {
    return Future.value(valorCache);
  }
  return Future.delayed(Duration(seconds: 2), () {
    if (chave == 'tema') {
      return 'claro';
    }
    return null;
  });
}
void main() async {
  String? tema = await buscarConfiguracao('tema');
  print('Tema: ${tema ?? 'Valor não encontrado'}');
  String? idioma = await buscarConfiguracao('idioma');
  print('Idioma: ${idioma ?? 'Valor não encontrado'}');
  String? corFundo = await buscarConfiguracao('corFundo');
  print('Cor de Fundo: ${corFundo ?? 'Valor não encontrado'}');
}