/// Caso de uso: Calcular el valor de una resistencia utilizando
/// el código de colores de sus bandas.
/// ---------------------------------------------------------
/// El código de colores de las resistencias está compuesto por
/// 4 o 5 bandas. Las primeras tres bandas indican el valor
/// numérico, la cuarta banda (si existe) indica el multiplicador,
/// y la quinta banda (si existe) indica la tolerancia.
///
/// Este caso de uso implementa la lógica de negocio pura, sin
/// depender de Flutter o cualquier UI. Solo calcula el valor
/// de la resistencia y lo devuelve en ohmios.
///
/// Testeable: fácil de probar ya que está completamente separado
/// de la UI y de los paquetes de Flutter.
class CalculateResistance {
  const CalculateResistance();

  /// Calcular el valor de la resistencia a partir de las bandas de colores.
  /// Las bandas de colores son representadas como un `List<int>`,
  /// donde cada número corresponde a un color específico en el código de colores.
  ///
  /// Los valores de los colores son los siguientes:
  /// - Bandas 1, 2 y 3: números representados por los colores.
  /// - Banda 4 (opcional): multiplicador.
  /// - Banda 5 (opcional): tolerancia (no usada en el cálculo).
  ///
  /// [bands] es una lista de enteros donde cada valor corresponde a
  /// un color específico.
  ///
  /// La función devuelve el valor de la resistencia en ohmios como un `double`.
  double call(List<int> bands) {
    if (bands.length < 3) {
      throw ArgumentError('Debe haber al menos tres bandas.');
    }

    // Para resistencias de 4 bandas (2 de valor, 1 multiplicador, 1 tolerancia)
    // o de 5 bandas (3 de valor, 1 multiplicador, 1 tolerancia).
    // La banda de tolerancia no se incluye en el cálculo principal.
    final bool isFiveBand = bands.length > 4;

    final double resistance;
    if (isFiveBand) {
      // Resistencia de 5 bandas: 3 cifras, multiplicador, tolerancia
      final firstDigit = _colorToDigit(bands[0]);
      final secondDigit = _colorToDigit(bands[1]);
      final thirdDigit = _colorToDigit(bands[2]);
      final multiplier = _colorToMultiplier(bands[3]);
      resistance = ((firstDigit * 100 + secondDigit * 10 + thirdDigit) * multiplier).toDouble();
    } else {
      // Resistencia de 4 bandas: 2 cifras, multiplicador, tolerancia
      final firstDigit = _colorToDigit(bands[0]);
      final secondDigit = _colorToDigit(bands[1]);
      final multiplier = _colorToMultiplier(bands[2]);
      resistance = ((firstDigit * 10 + secondDigit) * multiplier).toDouble();
    }
    return resistance;
  }

  /// Convierte un código de color a su correspondiente número (0-9).
  int _colorToDigit(int colorCode) {
    const colorToDigitMap = {
      0: 0, // Negro
      1: 1, // Marrón
      2: 2, // Rojo
      3: 3, // Naranja
      4: 4, // Amarillo
      5: 5, // Verde
      6: 6, // Azul
      7: 7, // Violeta
      8: 8, // Gris
      9: 9, // Blanco
    };
    return colorToDigitMap[colorCode] ??
        0; // Devuelve 0 si el color es desconocido
  }

  /// Convierte un código de color a su multiplicador correspondiente (10^n).
  num _colorToMultiplier(int colorCode) {
    const multiplierMap = {
      0: 1, // Negro
      1: 10, // Marrón
      2: 100, // Rojo
      3: 1000, // Naranja
      4: 10000, // Amarillo
      5: 100000, // Verde
      6: 1000000, // Azul
      7: 10000000, // Violeta
      8: 100000000, // Gris
      9: 1000000000, // Blanco
    };
    return multiplierMap[colorCode] ??
        1.0; // Devuelve 1.0 si el color es desconocido.
  }
}
