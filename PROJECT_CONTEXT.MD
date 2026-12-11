# PROJECT_CONTEXT.md

> Documento di contesto del progetto “Che tempo serve per?”, per permettere a un nuovo sviluppatore o a un’altra IA di riprendere il lavoro. Stato aggiornato all’ultima verifica documentata in questa conversazione.

---

## Panoramica del progetto

- **Nome del progetto:** Che tempo serve per? (nome del package Flutter: `progetto_attivita`).
- **Scopo principale:** app multipiattaforma Flutter che chiede una città, consulta il meteo e suggerisce un’attività adatta alle condizioni atmosferiche.
- **Problema che risolve:** aiuta a trasformare una previsione meteo in una proposta pratica, per esempio un’attività al coperto in caso di pioggia o una passeggiata fotografica con il sole.
- **Stato attuale dello sviluppo:** base navigabile con due schermate e campo città. L’integrazione meteo e i suggerimenti reali non sono ancora implementati. Il test widget del flusso di ricerca è stato eseguito con esito positivo.
- **Destinazioni richieste:** Chrome/Web e Android. Il progetto Flutter contiene gli scaffold per entrambe; l’ambiente Android dello studente è ancora da configurare secondo la conversazione.

---

## Tecnologie utilizzate

- **Linguaggi:** Dart per l’app; Kotlin per l’entry point Android (`MainActivity.kt`); Kotlin DSL per Gradle. Le cartelle generate includono anche codice nativo per i target desktop e Apple.
- **Framework:** Flutter, con UI Flutter Material.
- **Librerie dichiarate in `pubspec.yaml`:** `material_ui: ^1.1.0`, `cupertino_icons: ^1.0.8`, `flutter_test` e `flutter_lints: ^6.0.0`.
- **Strumenti:** Flutter CLI, Dart analyzer, test widget Flutter, Gradle per Android. `pubspec.lock` registra le versioni risolte.
- **Vincolo di compatibilità:** nel codice si mantiene `package:flutter/material.dart`, come richiesto per la compatibilità con la versione Flutter presente nei computer scolastici. Il toolchain locale ha segnalato tale import come deprecato dopo `3.47.0-0.0.pre`, suggerendo `package:material_ui/material_ui.dart`. Verificare l’avviso quando si usa un’altra versione; non migrare senza controllare la compatibilità scolastica.
- **API:** nessun servizio meteo è stato ancora selezionato o collegato; non sono presenti chiavi API né dipendenze HTTP dichiarate.

---

## Struttura delle cartelle

Albero delle cartelle del repository (escluse cache e output generati come `.git`, `.dart_tool`, `build` e file di workspace IDE):

```text
progetto_attivita/
├── android/
│   ├── app/ (configurazione Android, manifest, risorse e MainActivity Kotlin)
│   ├── gradle/wrapper/ (Gradle Wrapper)
│   ├── build.gradle.kts, settings.gradle.kts, gradle.properties
│   └── gradlew, gradlew.bat
├── ios/ (scaffold Flutter per iOS, non target richiesto)
├── lib/
│   ├── main.dart (app e pagina di ricerca città)
│   └── risultato_page.dart (pagina risultato)
├── linux/ (scaffold Flutter Linux)
├── macos/ (scaffold Flutter macOS)
├── test/
│   └── widget_test.dart (test del flusso Cerca → Risultato)
├── web/
│   ├── icons/ (icone web generate)
│   ├── index.html (entry point HTML)
│   └── manifest.json (metadati PWA)
├── windows/ (scaffold Flutter Windows)
├── analysis_options.yaml (regole lint Dart)
├── pubspec.yaml (package, SDK e dipendenze)
├── pubspec.lock (versioni risolte)
├── README.md (README Flutter generico, non ancora personalizzato)
├── .gitignore
├── .metadata
├── progetto_attivita.iml (metadati IDE)
└── PROJECT_CONTEXT.MD (questo documento)
```

### File e cartelle principali

- `lib/main.dart`: avvio (`main`), widget radice `CheTempoServeApp` e pagina stateful `RicercaCittaPage`.
- `lib/risultato_page.dart`: widget `RisultatoPage`, estratto in un file separato per mantenere distinta la seconda schermata.
- `test/widget_test.dart`: verifica che l’inserimento di una città e il tap su Cerca navighino alla pagina risultato.
- `pubspec.yaml`: package `progetto_attivita`; vincolo SDK Dart `^3.14.3`; dipendenze Flutter.
- `android/app/build.gradle.kts`: configurazione Android, namespace e application ID predefiniti `com.example.progetto_attivita`, Java/Kotlin target 17 e versione SDK demandate alla configurazione Flutter.
- `android/app/src/main/AndroidManifest.xml`: etichetta Android predefinita `progetto_attivita`, activity principale e intent di avvio.
- `web/index.html` e `web/manifest.json`: bootstrap e metadati web ancora con nome/descrizione generici del template.
- `analysis_options.yaml`: configurazione statica basata sul pacchetto `flutter_lints`.
- `README.md`: contenuto standard generato da Flutter; non documenta ancora l’app specifica.
- `ios/`, `linux/`, `macos/`, `windows/`: scaffold aggiunti dal template Flutter. Non risultano specificamente adattati all’obiettivo scolastico.
- `.dart_tool/`, `build/`, `.git/`, `.idea/`: strumenti/cache/output Git e IDE; non sono sorgenti applicative e non sono inclusi nell’albero essenziale.

---

## Funzionalità implementate

1. **Avvio dell’app e tema base.** `main()` lancia `CheTempoServeApp`; il widget crea un `MaterialApp` con titolo “Che tempo serve per?”, tema Material 3 e seed color `Colors.blueGrey` (`lib/main.dart`). È uno stile base neutro, non una palette finale.
2. **Ricerca di una città.** `RicercaCittaPage` presenta un `TextField`, placeholder “Es. Roma” e pulsante Cerca. La città viene ripulita con `trim`; stringa vuota significa nessuna navigazione. Invio dalla tastiera attiva la stessa ricerca (`lib/main.dart`).
3. **Stato locale della ricerca.** `_cittaController` conserva il testo; `_cittaSelezionata` tiene l’ultima città inserita e può essere mostrata come “Ultima ricerca”. Il controller viene rilasciato in `dispose`. È stato Flutter locale, non persistenza su disco.
4. **Navigazione alla seconda pagina.** Cerca apre `RisultatoPage(citta: citta)` tramite `Navigator.push` e `MaterialPageRoute`; la pagina mostra la città, un testo segnaposto e “Cambia città” che torna indietro (`lib/main.dart`, `lib/risultato_page.dart`).
5. **Test widget del percorso principale.** `test/widget_test.dart` inserisce Roma, tocca Cerca e verifica intestazione, città e testo segnaposto. Ultima esecuzione registrata in conversazione: `flutter test` → `All tests passed!`.

### Esempio del flusso di navigazione

```dart
final citta = _cittaController.text.trim();
if (citta.isEmpty) return;

Navigator.of(context).push(
  MaterialPageRoute<void>(
    builder: (context) => RisultatoPage(citta: citta),
  ),
);
```

---

## Architettura del progetto

- **Organizzazione:** app Flutter piccola, senza state management esterno né repository/service API. `main.dart` contiene composizione radice e pagina iniziale; `risultato_page.dart` contiene la schermata risultato. Questa divisione soddisfa la preferenza di tenere la pagina secondaria in un file dedicato, mantenendo semplice il resto della base.
- **Flusso dei dati:** input del `TextField` → trim della stringa → guardia sul valore vuoto → aggiornamento di `_cittaSelezionata` → passaggio della città al costruttore di `RisultatoPage` → visualizzazione della città. Nessuna risposta meteo entra nel flusso al momento.
- **Relazioni:** `CheTempoServeApp` imposta `RicercaCittaPage` come home. La pagina iniziale importa `risultato_page.dart`; la pagina risultato non mantiene uno stato e torna alla pagina precedente con `Navigator.pop`.
- **Stato dinamico dichiarato come requisito:** al momento è rappresentato solo dal testo/ultima città. Stato meteo, attività preferite, caricamento ed errori API non sono ancora presenti.

---

## Stato attuale

### Completato

- Scaffold Flutter con target Android e Web già presenti nel repository.
- App con titolo concordato, pagina ricerca e pagina risultato separata.
- Ricerca non vuota con passaggio della città, percorso di ritorno.
- Test del flusso principale aggiornato e passato.

### In lavorazione

- Nessuna implementazione tecnica risulta attualmente a metà. Il progetto è nella fase di base iniziale per presentazione al docente.

### Non ancora implementato

- Chiamata a un’API meteo esterna, scelta del fornitore e gestione dei suoi eventuali requisiti/limiti.
- Ricerca geografica/risoluzione del nome città in coordinate, se richiesta dal servizio scelto.
- Dati meteo e relativo modello; stati di caricamento, errore e città non trovata.
- Regole o catalogo per suggerire attività in base al meteo.
- Preferiti e salvataggio persistente.
- Personalizzazione definitiva del design, delle icone e dei nomi Android/Web.
- Configurazione e verifica Android locale sul computer dello studente; è stato riferito che Android non era ancora installato/configurato.
- Collaudo eseguito su Chrome o dispositivo/emulatore Android: non risulta documentato.

---

## Problemi noti

- **Deprecazione import:** l’analisi locale ha prodotto tre avvisi informativi sul `package:flutter/material.dart` in `main.dart`, `risultato_page.dart` e `widget_test.dart`; il toolchain consiglia `package:material_ui/material_ui.dart`. La scelta attuale è conservare l’import standard per la compatibilità con i computer scolastici. L’app e il test hanno comunque compilato durante `flutter test`.
- **Analisi statica:** l’ultima `flutter analyze` ha riportato 3 issues, tutti gli avvisi di deprecazione sopra descritti (nessun errore di compilazione segnalato). Rieseguire l’analisi nell’ambiente/versione target prima della consegna.
- **Dati e API:** la pagina risultato è ancora un placeholder, quindi il progetto non soddisfa ancora il requisito finale dell’interazione con API esterna.
- **Metadati template:** `README.md`, descrizione package, etichetta Android, titolo/descrizione web e manifest mantengono testi generici o il nome package.
- **Test:** attualmente copre il caso positivo città “Roma”; non copre input vuoto, ritorno, errori API, rete o browser/device.
- **Informazioni non disponibili:** non è specificato quale API meteo usare, se richieda una chiave, quali condizioni e attività associare, quali preferiti salvare o per quanto tempo, né la palette finale. Non sono noti versione Flutter/Dart esatta dei computer scolastici, configurazione SDK Android locale, emulatori o device disponibili. La cronologia Git completa non è stata ricostruita: la cronologia seguente riassume i passaggi documentati nella conversazione.

---

## Decisioni progettuali

- **Nome mostrato:** “Che tempo serve per?” è stato scelto dagli studenti.
- **Stile iniziale:** interfaccia semplice e neutra, richiesta dagli studenti. Non scegliere ulteriori colori o dettagli estetici senza chiedere; il seed blu-grigio attuale è solo il tema generico iniziale.
- **Sviluppo incrementale:** realizzare una base essenziale da mostrare al professore prima di aggiungere API e funzioni. Evita di rendere opache le parti che gli studenti devono poter comprendere e scrivere in Dart.
- **Pagine:** due schermate; pagina risultato distinta in `risultato_page.dart` su richiesta esplicita, per separare i file.
- **Compatibilità Material:** `package:flutter/material.dart` rimane per le versioni scolastiche più vecchie, anche se la versione locale lo depreca in favore di `material_ui`.
- **Naming:** package e cartelle Flutter usano `progetto_attivita`; classi/widget in `UpperCamelCase`; campi/metodi in `lowerCamelCase`; membri privati con `_`; file Dart in `snake_case.dart`; nomi e testi UI in italiano.
- **Pattern:** `StatelessWidget` per app radice e risultato; `StatefulWidget` + `setState` per input e ultima ricerca; navigazione imperativa con `Navigator` e `MaterialPageRoute`.
- **Dipendenze:** niente client HTTP/API aggiunto finché non viene scelto e concordato il servizio.

---

## Roadmap

1. **Confermare le scelte funzionali:** API meteo, comportamento per città non trovata, condizioni meteorologiche da supportare e attività da associare. Chiedere prima di assumere scelte non definite.
2. **Aggiungere integrazione API minima:** modello/servizio separato se utile, indicatore caricamento e messaggi per errore; mantenere il codice leggibile e comprensibile per un progetto scolastico.
3. **Mostrare i dati reali in `RisultatoPage`** e sostituire il testo segnaposto; aggiungere test per gli stati principali usando risposte controllate, senza dipendere dalla rete nei test.
4. **Definire preferiti** (cosa può essere preferito e se serve persistenza) solo dopo decisione degli studenti.
5. **Verificare Chrome e Android:** eseguire localmente su Chrome e device/emulatore Android dopo aver configurato Flutter/Android SDK; risolvere eventuali problemi CORS/web o rete specifici dell’API.
6. **Rifinire metadati e presentazione:** personalizzare README, nome app, manifest Web e label Android; decidere stile/colori con gli studenti.

---

## Istruzioni per continuare il progetto

### Avvio

Da terminale nella root `progetto_attivita`:

```bash
flutter pub get
flutter run -d chrome
```

Per Android, collegare un dispositivo o avviare un emulatore e usare `flutter devices`, poi `flutter run -d <device-id>`. Installare/configurare Flutter, Android SDK e licenze Android secondo le istruzioni Flutter se non disponibili. Verificare lo stato con `flutter doctor`.

### Verifiche

```bash
flutter analyze
flutter test
```

Gli avvisi di deprecazione Material descritti sopra sono attesi nella toolchain recente locale; non interpretarli automaticamente come errori runtime. Controllare l’output nella versione installata a scuola.

### Modifiche

- Schermata ricerca, titolo, controller e navigazione: `lib/main.dart`.
- Schermata risultato: `lib/risultato_page.dart`.
- Test del percorso UI: `test/widget_test.dart`.
- Dipendenze e versione minima SDK: `pubspec.yaml`; dopo una modifica dipendenze eseguire `flutter pub get`.
- Configurazione piattaforma: `android/` e `web/`; toccarla solo se necessario per la funzionalità.

### Note per un nuovo sviluppatore/IA

- Leggere questo documento e poi i tre file Dart principali prima di intervenire.
- Tenere le modifiche contenute e spiegabili: il progetto è scolastico e la maggior parte della logica deve restare accessibile agli studenti.
- Non affermare che l’API o i preferiti esistono: non sono implementati.
- Non fissare colori, API, logica meteo o persistenza senza chiedere agli studenti.
- Mantenere `flutter/material.dart` finché la compatibilità con la versione scolastica non è verificata; l’ambiente locale riporta una deprecazione.
- Quando si aggiunge una schermata, mantenerla in un file dedicato se migliora la leggibilità e aggiornare i test del flusso.

---

## Cronologia dello sviluppo

> Le date esatte delle modifiche non sono disponibili; la cronologia seguente riassume i passaggi documentati in questa conversazione.

| Fase | Evento |
|---|---|
| **Fase 1** | Scelta dell’idea: tra proposte iniziali è stata scelta un’app che suggerisce attività in base al meteo di una città. |
| **Fase 2** | Scelte di prodotto: titolo “Che tempo serve per?” e interfaccia semplice e neutra; è stato chiesto di consultare gli studenti prima di decidere stile o funzioni non definite. |
| **Fase 3** | Prima base: il progetto Flutter generato conteneva il contatore; `lib/main.dart` è stato sostituito con ricerca città, stato locale e pagina risultato segnaposto. È stato mantenuto `flutter/material.dart` per compatibilità scolastica. |
| **Fase 4** | Estrazione pagina: `RisultatoPage` è stata spostata in `lib/risultato_page.dart` per separare la seconda schermata. |
| **Fase 5** | Correzione del test: il test predefinito per `MyApp`/contatore è stato sostituito con un test del flusso Cerca → risultato città. |
| **Fase 6** | Verifica: `flutter test` ha riportato `All tests passed!`; `flutter analyze` ha riportato tre avvisi informativi di deprecazione dell’import Material, senza altri issue indicati. |
| **Stato corrente** | Base iniziale navigabile con due schermate. API meteo, suggerimenti automatici e preferiti non sono ancora implementati. |

---

## Contesto per IA

### Obiettivo generale
Costruire con gli studenti un’app Flutter scolastica per Chrome e Android che usa il meteo per suggerire un’attività adatta alla giornata.

### Filosofia e stile del codice
- **Semplicità prima di tutto:** base incrementale, leggibile e dimostrabile; evitare architetture e dipendenze premature.
- **Codice comprensibile agli studenti:** la maggior parte della logica deve restare accessibile a chi sta imparando Flutter e Dart.
- **Decisioni condivise:** chiedere agli studenti prima di definire stile, API o funzioni non ancora concordate.

### Convenzioni di naming

| Contesto | Convenzione | Esempi |
|---|---|---|
| Widget e classi | UpperCamelCase | `CheTempoServeApp`, `RicercaCittaPage`, `RisultatoPage` |
| Variabili e metodi | lowerCamelCase | `_cittaController`, `_cerca()` |
| Membri privati | Prefisso underscore | `_cittaSelezionata` |
| File Dart | snake_case | `main.dart`, `risultato_page.dart` |
| Testi UI | Italiano | “Cerca”, “Cambia città” |

### Pattern utilizzati
- **Widget Flutter:** `StatelessWidget` per app radice e pagina risultato.
- **Stato locale:** `StatefulWidget` con `setState` per input e ultima ricerca.
- **Navigazione:** `Navigator.push/pop` con `MaterialPageRoute`.
- **Passaggio dati:** città trasferita alla pagina risultato tramite parametro del costruttore.

### Stato preciso dell’ultima versione analizzata
- Due pagine con navigazione funzionante; pagina risultato in file distinto.
- Input città non vuoto visualizzato nella pagina risultato.
- Nessuna API meteo, previsione reale, attività consigliata o funzione preferiti.
- Test widget positivo; tre avvisi di deprecazione dell’import nella toolchain recente locale.
- Esecuzione su Chrome e Android non collaudata nel contesto documentato.

### Ultimo lavoro svolto
Separazione della pagina risultato e aggiornamento del test predefinito; `flutter test` è passato e `flutter analyze` ha riportato i soli avvisi Material descritti sopra.

### Prossimo passo consigliato
Concordare quale API meteo e quali regole di suggerimento usare prima di scrivere l’integrazione o definire la UI finale. Si può verificare l’esecuzione locale su Chrome; chiedere conferma agli studenti per ogni scelta visiva o funzionale non già specificata.
