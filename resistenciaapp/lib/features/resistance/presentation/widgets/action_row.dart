import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/resistance_cubit.dart';

/// Widget con los botones de "Calcular" y "Limpiar".
class ActionRow extends StatelessWidget {
  const ActionRow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () {
              context.read<ResistanceCubit>().calculate();
            },
            icon: const Icon(Icons.check),
            label: const Text('Calcular'),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () {
              context.read<ResistanceCubit>().reset();
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Limpiar'),
          ),
        ),
      ],
    );
  }
}
