Future<String> buscarUsuario() {
 return Future.delayed(Duration(seconds: 2), () => 'Maria Silva', );
}

Future<String> buscarCarro(){
  return Future.delayed(Duration(seconds: 3), () => 'Fusca', );
}

void main() {
  print('Buscando usuário...');
  buscarUsuario().then((usuario) {
    print('Usuário encontrado: $usuario');
  }).catchError((error) {
    print('Erro ao buscar usuário: $error');
  });

  print('Buscando carro...');
  buscarCarro().then((i) {
    print('Carro encontrado: $i');
  }).catchError((error) {
    print('Erro ao buscar carro: $error');
  });
}