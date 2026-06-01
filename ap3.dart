import 'dart:math';

void main() {
  Random random = Random();
  final listaRaios = List.generate(10, (_) => random.nextDouble() * 99 + 1);

  calculaRaios(listaRaios);
}

double calculaArea(double raio) {
  final area = pi * raio * raio;
  return area;
}

double calculaPerimetro(double raio) {
  final perimetro = 2 * pi * raio;
  return perimetro;
}

void calculaRaios(List<double> raios) {
  raios.forEach((raio) {
    // print(raio);
    final area = calculaArea(raio).toStringAsFixed(2);
    final perimetro = calculaPerimetro(raio).toStringAsFixed(2);

    final raioFormatado = raio.toStringAsFixed(2);

    print('Raio: $raioFormatado, area: $area, perímetro: $perimetro');
  });
}
