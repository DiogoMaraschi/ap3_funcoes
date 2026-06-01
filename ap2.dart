import 'dart:math';

void main() {
  print('Função A (B): ${funcaoA(funcaoB)}');
  print('Função A (C): ${funcaoA(funcaoC)}');
}

int funcaoA(int Function(int) acao) {
  Random random = Random();

  int soma = 0;
  soma += acao(random.nextInt(101));
  soma += acao(random.nextInt(101));
  return soma;
}

int funcaoB(int numero) => numero * 2;

int funcaoC(int numero) => numero + 10;
