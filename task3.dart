//Crie 3 funções assíncronas: autenticar() que retorna um token, buscarPerfil(token) que retorna dados do usuário, e buscarPedidos(userId) que retorna uma lista de pedidos. Execute-as em sequência usando async/await, onde cada uma depende do resultado da anterior

Future<String> autenticar() {
  return Future.delayed(Duration(seconds: 2), () => 'token123', );
}

Future<String> buscarPerfil(String token){
  return Future.delayed(Duration(seconds: 3), () => 'Perfil do usuário', );
}
Future<List<String>> buscarPedidos(String userId){
  return Future.delayed(Duration(seconds: 4), () => ['Pedido 1', 'Pedido 2', 'Pedido 3'], );
}

void main() async {
  try {
    print('Autenticando...');
    String token = await autenticar();
    print('Token recebido: $token');

    print('Buscando perfil...');
    String perfil = await buscarPerfil(token);
    print('Perfil encontrado: $perfil');

    print('Buscando pedidos...');
    List<String> pedidos = await buscarPedidos(perfil);
    print('Pedidos encontrados: $pedidos');
  } catch (error) {
    print('Erro: $error');
  }
}