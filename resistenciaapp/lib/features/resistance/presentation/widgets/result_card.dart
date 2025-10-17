import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/resistance_cubit.dart';
import '../cubit/resistance_state.dart';

/// Widget que muestra el valor calculado de la resistencia o un error.
class ResultCard extends StatelessWidget {
  const ResultCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResistanceCubit, ResistanceState>(
      builder: (context, state) {
        String resultText = '';
        if (state.error != null) {
          resultText = state.error!;
        } else if (state.resistanceValue == null) {
          resultText = 'Esperando cálculo...';
        } else {
          resultText = 'Valor de la Resistencia: ${state.resistanceValue} Ω';
        }

        return Card(
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              resultText,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
        );
      },
    );
  }
}
