import 'package:flutter/material.dart';

class RisultatoPage extends StatelessWidget {
  const RisultatoPage({super.key, required this.citta});

  final String citta;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Risultato')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.wb_cloudy_outlined, size: 56),
                const SizedBox(height: 16),
                Text(citta, style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 12),
                const Text('Qui mostreremo meteo e attività consigliata.'),
                const SizedBox(height: 24),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Cambia città'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
