import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/calculate_resistance.dart';
import 'resistance_state.dart';

/// Cubit que gestiona el estado de la app y realiza el cálculo de la resistencia.
/// ------------------------------------------------------
/// Responsabilidades:
/// - Actualizar el color de una banda de resistencia específica.
/// - Calcular el valor de la resistencia con el caso de uso `CalculateResistance`.
/// - Mantener el estado actualizado con el valor de la resistencia o el error.
class ResistanceCubit extends Cubit<ResistanceState> {
  final CalculateResistance _calculateResistance;

  ResistanceCubit({required CalculateResistance calculateResistance})
      : _calculateResistance = calculateResistance,
        super(ResistanceState.initial());

  /// Actualiza el color de una banda específica.
  void updateBandColor(int index, String newColor) {
    final newBandColors = List<String>.from(state.bandColors);
    if (index < newBandColors.length) {
      newBandColors[index] = newColor;
      emit(state.copyWith(bandColors: newBandColors, resistanceValue: null, error: null));
    }
  }

  /// Realiza el cálculo de la resistencia utilizando el caso de uso `CalculateResistance`.
  void calculate() {
    // Convertir los nombres de color a una lista de enteros
    final bands = state.bandColors
        .map((color) => _parseColorCode(color))
        .where((code) => code != null)
        .cast<int>()
        .toList();

    // Verificar que haya un número suficiente de bandas
    if (bands.length < state.bandColors.length) {
      emit(state.copyWith(error: 'Uno o más colores de banda no son válidos.'));
      return;
    }

    // Realizar el cálculo de la resistencia
    try {
      final result = _calculateResistance(bands);
      emit(state.copyWith(resistanceValue: result, error: null));
    } catch (e) {
      emit(state.copyWith(error: 'Hubo un error al calcular la resistencia.'));
    }
  }

  /// Convierte un string de color en su código correspondiente (0-9).
  int? _parseColorCode(String color) {
    switch (color.toLowerCase()) {
      case 'negro':
        return 0;
      case 'marrón':
        return 1;
      case 'rojo':
        return 2;
      case 'naranja':
        return 3;
      case 'amarillo':
        return 4;
      case 'verde':
        return 5;
      case 'azul':
        return 6;
      case 'violeta':
        return 7;
      case 'gris':
        return 8;
      case 'blanco':
        return 9;
      default:
        return null;
    }
  }

  /// Restablece el estado de la aplicación a sus valores iniciales.
  void reset() {
    emit(ResistanceState.initial());
  }
}
