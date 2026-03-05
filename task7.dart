
// Use StreamController para simular um chat. Crie um controller, adicione 5 mensagens com intervalos de 1 segundo, e use listen() para imprimir cada mensagem. Não esqueça de fechar o controller ao final.


import 'dart:async';

void main() {
  final chatController = StreamController<String>();
  Timer.periodic(Duration(seconds: 1), (timer) {
    if (timer.tick <= 5) {
      chatController.add('Mensagem ${timer.tick}');
    } else {
      timer.cancel();
      chatController.close(); 
    }
  });

  chatController.stream.listen((mensagem) {
    print('Nova mensagem: $mensagem');
  }, onDone: () {
    print('Chat finalizado.');
  }, onError: (error) {
    print('Erro no chat: $error');
  });
}