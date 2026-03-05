//Crie um StreamController.broadcast() que permite múltiplos listeners. Adicione 3 listeners diferentes que processam os dados de formas distintas (um imprime, outro conta, outro soma). Emita 10 números e observe todos os listeners receberem os dados.

import 'dart:async';

void main() {
  StreamController<int> controller = StreamController<int>.broadcast();
  controller.stream.listen((numero) {
    print('Listener 1 - Número recebido: $numero');
  });
  int contador = 0;
  controller.stream.listen((numero) {
    contador++;
    print('Listener 2 - Contador: $contador');
  });
  int soma = 0;
  controller.stream.listen((numero) {
    soma += numero;
    print('Listener 3 - Soma atual: $soma');
  });
  for (int i = 1; i <= 10; i++) {
    controller.add(i);
  }
  
  controller.close();
}