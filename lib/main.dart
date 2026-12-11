import 'package:flutter/material.dart';
import 'risultato_page.dart';

void main() {
  runApp(const CheTempoServeApp());
}

class CheTempoServeApp extends StatelessWidget {
  const CheTempoServeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Che tempo serve per?',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: const RicercaCittaPage(),
    );
  }
}

class RicercaCittaPage extends StatefulWidget {
  const RicercaCittaPage({super.key});

  @override
  State<RicercaCittaPage> createState() => _RicercaCittaPageState();
}

class _RicercaCittaPageState extends State<RicercaCittaPage> {
  final TextEditingController _cittaController = TextEditingController();
  String? _cittaSelezionata;

  @override
  void dispose() {
    _cittaController.dispose();
    super.dispose();
  }

  void _cerca() {
    final citta = _cittaController.text.trim();
    if (citta.isEmpty) return;

    setState(() => _cittaSelezionata = citta);
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => RisultatoPage(citta: citta),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Che tempo serve per?')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Icon(Icons.cloud_outlined, size: 64),
                const SizedBox(height: 20),
                Text(
                  'Troviamo un’attività adatta al tempo',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 24),
                TextField(
                  controller: _cittaController,
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _cerca(),
                  decoration: const InputDecoration(
                    labelText: 'Città',
                    hintText: 'Es. Roma',
                    border: OutlineInputBorder(),
                    prefixIcon: Icon(Icons.location_city),
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _cerca,
                  icon: const Icon(Icons.search),
                  label: const Text('Cerca'),
                ),
                if (_cittaSelezionata != null) ...[
                  const SizedBox(height: 12),
                  Text('Ultima ricerca: $_cittaSelezionata',
                      textAlign: TextAlign.center),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

