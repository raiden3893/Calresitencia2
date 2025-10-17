/// Estado inmutable para la feature "resistance".
/// -------------------------------------------------
/// Este estado mantiene:
/// - La lista de colores de las bandas seleccionadas.
/// - El valor calculado de la resistencia.
/// - Un posible mensaje de error.
///
/// La inmutabilidad facilita la prueba, la actualización y la gestión del estado.
class ResistanceState {
  final List<String> bandColors; // Colores de las bandas seleccionadas
  final double? resistanceValue; // Valor de la resistencia calculado
  final String? error; // Error si el cálculo falla

  const ResistanceState({
    required this.bandColors,
    this.resistanceValue,
    this.error,
  });

  /// Crea una copia del estado con algunas modificaciones.
  ResistanceState copyWith({
    List<String>? bandColors,
    double? resistanceValue,
    String? error,
  }) {
    return ResistanceState(
      bandColors: bandColors ?? this.bandColors,
      resistanceValue: resistanceValue ?? this.resistanceValue,
      error: error ?? this.error,
    );
  }

  /// Estado inicial con 3 bandas y colores por defecto.
  factory ResistanceState.initial() => const ResistanceState(
        bandColors: ['Negro', 'Negro', 'Negro'], // 3 bandas por defecto
      );
}
