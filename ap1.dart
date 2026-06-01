import 'dart:math';

void main() {
  final random = Random();

  final lista1 = List.generate(5, (_) => random.nextInt(101));
  final lista2 = List.generate(5, (_) => random.nextInt(101));

  imprimeLista(lista1);
  imprimeLista(lista2);

  final lista3 = somaListas(lista1, lista2);
  print('Listas somadas: ${lista3.join(", ")}');
}

void imprimeLista(List<int> lista) {
  if (lista.isEmpty) {
    print('Lista vazia');
  } else {
    print('Lista: ${lista.join(", ")}');
  }
}

List<int> somaListas(List<int> lista1, List<int> lista2) {
  //Early return
  if (lista1.length != lista2.length) {
    return [];
  }
  final List<int> listaNova = [];
  for (var i = 0; i < lista1.length; i++) {
    final soma = lista1[i] + lista2[i];

    print('${lista1[i]} + ${lista2[i]} = $soma');

    listaNova.add(soma);
  }
  return listaNova;
}
