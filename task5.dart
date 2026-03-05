//Crie uma função que busca dados de uma API lenta (delay de 5 segundos).Use .timeout() para cancelar a operação se demorar mais de 3 segundos. Trate a exceção TimeoutException e exiba uma mensagem amigável ao usuário.

import 'dart:async';

Future<String> buscarDados() {
  return Future.delayed(Duration(seconds: 5), () => 'Dados da API', );
}
void main() async {
  print('Buscando dados da API...');
  try {
    String resultado = await buscarDados().timeout(Duration(seconds: 3));
    print('Dados recebidos: $resultado');
  } on TimeoutException catch (e) {
    print('A operação demorou demais e foi cancelada. Por favor, tente novamente mais tarde.');
  } catch (error) {
    print('Erro ao buscar dados: $error');
  }
}