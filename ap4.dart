import 'dart:math';

void main() {
  Random random = Random();

  final listaInteiros = List.generate(15, (_) => random.nextInt(5001));

  mostraResultado(listaInteiros);
}

void mostraResultado(List<int> lista) {
  lista.sort();
  for (final numero in lista) {
    final decimal = converteDecimal(
      numero,
    ); //Questao pediu uma funcao para cada conversao
    final binario = converteBinario(numero);
    final octa = converteOctal(numero);
    final hexa = converteHexa(numero);

    print(
      'decimal: $decimal, binário: $binario, octal: $octa, hexadecimal: $hexa',
    );
  }
}

String converteDecimal(int numero) => numero.toString();

String converteBinario(int numero) => numero.toRadixString(2);

String converteOctal(int numero) => numero.toRadixString(8);

String converteHexa(int numero) => numero.toRadixString(16);
