import 'dart:async';

void main() async {
  try {
    String user = await authenticateUser('username', 'password');
    print('Usuário autenticado: $user');

    List<String?> data = await Future.wait([
      fetchDataFromSource1(),
      fetchDataFromSource2(),
      fetchDataFromSource3(),
    ]);

    var cleanData = data.whereType<String>().toList();
    print('Dados obtidos (sem nulos): $cleanData');
    print('Iniciando escuta de atualizações...');
    Stream<String> updatesStream = listenToRealTimeUpdates();
    
    updatesStream.listen(
      (update) => print('Atualização recebida: $update'),
      onError: (err) => print('Erro na Stream: $err'),
      onDone: () => print('Stream finalizada.'),
    );

  } catch (e) {
    print('Erro crítico no sistema: $e');
  }
}

Future<String> authenticateUser(String username, String password) async {
  await Future.delayed(Duration(seconds: 1));
  if (username == 'username' && password == 'password') {
    return 'Silas Tristoni';
  } else {
    throw Exception('Credenciais inválidas');
  }
}

Future<String?> fetchDataFromSource1() async {
  await Future.delayed(Duration(seconds: 1));
  return "Dados da Fonte A";
}

Future<String> fetchDataFromSource2() async {
  await Future.delayed(Duration(seconds: 2));
  return "Dados da Fonte B";
}

Future<String> fetchDataFromSource3() async {
  await Future.delayed(Duration(milliseconds: 500));
  return "Dados da Fonte C";
}

// Implementação de Stream usando async*
Stream<String> listenToRealTimeUpdates() async* {
  for (int i = 1; i <= 3; i++) {
    await Future.delayed(Duration(seconds: 1));
    yield 'Update #$i'; 
  }
}