import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/calculate_resistance.dart';
import '../cubit/resistance_cubit.dart';
import '../widgets/color_band_input.dart';
import '../widgets/result_card.dart';
import '../widgets/action_row.dart';

/// Página contenedora que organiza los widgets de la UI.
class ResistancePage extends StatelessWidget {
  const ResistancePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          ResistanceCubit(calculateResistance: const CalculateResistance()),
      child: const _ResistanceView(),
    );
  }
}

class _ResistanceView extends StatelessWidget {
  const _ResistanceView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calculadora de Resistencia')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: const [
            ColorBandInput(label: 'Banda 1 (Valor)', index: 0),
            SizedBox(height: 16),
            ColorBandInput(label: 'Banda 2 (Valor)', index: 1),
            SizedBox(height: 16),
            ColorBandInput(label: 'Banda 3 (Multiplicador)', index: 2),
            SizedBox(height: 16),
            ResultCard(),
            SizedBox(height: 16),
            ActionRow(),
          ],
        ),
      ),
    );
  }
}
