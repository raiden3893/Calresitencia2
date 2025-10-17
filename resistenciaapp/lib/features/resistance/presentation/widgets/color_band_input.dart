import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/resistance_cubit.dart';
import '../cubit/resistance_state.dart';

/// Widget que muestra un dropdown para seleccionar el color de las bandas.
class ColorBandInput extends StatelessWidget {
  final String label;
  final int index; // Índice de la banda (0, 1, 2)

  const ColorBandInput({super.key, required this.label, required this.index});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResistanceCubit, ResistanceState>(
      builder: (context, state) {
        final colorOptions = [
          'Negro',
          'Marrón',
          'Rojo',
          'Naranja',
          'Amarillo',
          'Verde',
          'Azul',
          'Violeta',
          'Gris',
          'Blanco',
        ];

        // Asegurarse de que el índice es válido
        final selectedColor = (index < state.bandColors.length)
            ? state.bandColors[index]
            : colorOptions.first;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.titleMedium),
            DropdownButton<String>(
              value: selectedColor,
              onChanged: (String? newValue) {
                if (newValue != null) {
                  context.read<ResistanceCubit>().updateBandColor(index, newValue);
                }
              },
              items: colorOptions.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ],
        );
      },
    );
  }
}
