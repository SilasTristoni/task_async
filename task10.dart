//Simule eventos de usuário (cliques, scrolls, inputs) usando um Stream. Crie uma função que emite eventos aleatórios a cada 500ms. Implementedebounce (aguardar 1 segundo de inatividade) usando Stream.periodic elógica customizada para processar apenas o último evento.

import 'dart:async';
import 'dart:math';

Stream<String> eventosUsuario() async* {
  final eventos = ['Clique', 'Scroll', 'Input'];
  final random = Random();
  while (true) {
    await Future.delayed(Duration(milliseconds: 500));
    yield eventos[random.nextInt(eventos.length)];
  }
}
void main() {
  print('Simulando eventos de usuário...');
  String? ultimoEvento;
  Timer? debounceTimer;

  eventosUsuario().listen((evento) {
    print('Evento recebido: $evento');
    ultimoEvento = evento;

    debounceTimer?.cancel();
    debounceTimer = Timer(Duration(seconds: 1), () {
      if (ultimoEvento != null) {
        print('Processando evento: $ultimoEvento');
        ultimoEvento = null;
      }
    });
  }, onError: (error) {
    print('Erro no stream de eventos: $error');
  });
}