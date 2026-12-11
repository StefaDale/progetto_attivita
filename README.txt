CHE TEMPO SERVE PER?
====================

DESCRIZIONE
-----------
“Che tempo serve per?” è un progetto scolastico realizzato in Flutter e Dart.
L'obiettivo è aiutare l'utente a scegliere cosa fare in base al meteo della
città in cui si trova o che desidera consultare. L'utente inserisce una città;
l'app dovrebbe recuperare le condizioni meteo aggiornate e proporre
un'attività adatta, per esempio una ricetta o un'attività al chiuso quando
piove, oppure una passeggiata fotografica quando c'è il sole.

Il progetto è pensato per essere eseguito su Chrome (versione Web) e Android.
La base è volutamente semplice, così che gli studenti possano comprenderla,
presentarla e ampliarla gradualmente.

OBIETTIVO E FUNZIONAMENTO PREVISTO
----------------------------------
Il flusso previsto dell'app è il seguente:

1. L'utente apre la schermata iniziale e scrive il nome di una città.
2. L'app verifica che il campo non sia vuoto.
3. L'app interroga un servizio meteo esterno per ottenere le condizioni della
   città richiesta.
4. Una schermata di risultato mostra la città, i dati meteo rilevanti e una
   proposta di attività coerente con le condizioni rilevate.
5. L'utente può tornare alla schermata iniziale per cambiare città.
6. In una fase successiva si potranno aggiungere attività preferite e, se
   deciso, conservarle tra un avvio e l'altro.

Esempi di suggerimenti desiderati:
- Pioggia o maltempo: proporre un'attività al chiuso, come provare una ricetta.
- Sole o condizioni favorevoli: proporre un'attività all'aperto, come una
  passeggiata fotografica.

Questi esempi descrivono l'obiettivo del progetto: le regole automatiche e i
suggerimenti meteo non sono ancora implementati.

STATO ATTUALE
-------------
Al momento sono presenti queste parti funzionanti:
- schermata iniziale con campo di testo per la città;
- ricerca attivata dal pulsante “Cerca” o dal tasto invio della tastiera;
- input vuoto ignorato;
- navigazione verso una seconda schermata che riceve e visualizza la città;
- pulsante “Cambia città” per tornare alla schermata iniziale;
- visualizzazione dell'ultima città cercata finché la schermata iniziale resta
  nella navigazione corrente.

La pagina risultato contiene ancora un testo segnaposto. Non è ancora collegata
a un'API: non scarica previsioni, non mostra dati meteo reali e non sceglie
attività in base alle condizioni. Non sono ancora implementati preferiti,
salvataggio permanente, gestione degli errori di rete o ricerca di città non
trovate. Il fornitore dell'API meteo deve ancora essere scelto.

SCHERMATE
---------
1. Ricerca città
   File: lib/main.dart
   Contiene il titolo dell'app, il campo città, il pulsante Cerca e lo stato
   locale dell'ultima ricerca. Un nome non vuoto viene passato alla pagina dei
   risultati.

2. Risultato
   File: lib/risultato_page.dart
   Riceve il nome della città tramite il parametro “citta”, mostra un
   segnaposto per il futuro meteo e permette di tornare indietro.

TECNOLOGIE E PIATTAFORME
------------------------
- Flutter per l'interfaccia e la distribuzione multipiattaforma.
- Dart per la logica dell'applicazione.
- Componenti Material Flutter per i widget dell'interfaccia.
- Android e Web/Chrome sono le piattaforme richieste.

Il codice usa attualmente l'import `package:flutter/material.dart`. Nella
versione Flutter locale è comparso un avviso di deprecazione che suggerisce
`package:material_ui/material_ui.dart`. L'import standard è stato mantenuto
per la compatibilità con la versione Flutter disponibile nei computer della
scuola. Prima di cambiarlo, verificare la versione usata nell'ambiente
scolastico.

STRUTTURA PRINCIPALE
-------------------
lib/
  main.dart             Avvio dell'app e schermata di ricerca città.
  risultato_page.dart   Schermata risultato.
test/
  widget_test.dart      Test della navigazione da Cerca al risultato.
android/                Configurazione e progetto nativo Android generati da
                        Flutter.
web/                    Pagina HTML iniziale, manifest e icone Web.
pubspec.yaml            Nome package, versione SDK e dipendenze Flutter.
pubspec.lock            Versioni effettivamente risolte delle dipendenze.
PROJECT_CONTEXT.MD      Contesto tecnico dettagliato, decisioni e roadmap.

AVVIO DEL PROGETTO
------------------
Aprire un terminale nella cartella radice del progetto ed eseguire:

  flutter pub get
  flutter run -d chrome

Per Android, collegare un dispositivo o avviare un emulatore configurato, poi
controllare i dispositivi disponibili con:

  flutter devices

Avviare quindi l'app selezionando l'identificativo mostrato:

  flutter run -d ID_DEL_DISPOSITIVO

Se l'ambiente Android non è configurato, installare Android Studio/Android
SDK, configurare Flutter perché lo riconosca e seguire le eventuali richieste
di licenza. `flutter doctor` aiuta a individuare gli strumenti mancanti.

VERIFICA
--------
Per analizzare il codice e lanciare i test widget:

  flutter analyze
  flutter test

Il test attuale verifica il percorso principale: inserisce “Roma”, preme
“Cerca” e controlla che la pagina risultato mostri la città e il testo
segnaposto. L'ultima esecuzione registrata ha avuto esito positivo. L'analisi
locale ha segnalato solo gli avvisi di deprecazione dell'import Material
descritti sopra.

COME CONTINUARE
---------------
Prima di implementare la parte meteo, concordare quale servizio/API usare e
quali condizioni devono produrre ciascun suggerimento. A seconda del servizio
scelto potranno servire una dipendenza HTTP, la conversione della città in
coordinate e una chiave API. Gestire in modo chiaro caricamento, errori di
connessione e città non riconosciute.

Le scelte di grafica e le funzioni non ancora definite (per esempio colori,
attività preferite e loro salvataggio) vanno concordate con gli studenti prima
di implementarle. Il progetto deve rimanere semplice e leggibile, adatto a
essere spiegato e ampliato durante il lavoro scolastico.

FILE DI RIFERIMENTO
-------------------
- PROJECT_CONTEXT.MD: descrizione tecnica approfondita, architettura, decisioni,
  problemi noti e cronologia dello sviluppo.
- lib/main.dart: schermata iniziale e navigazione.
- lib/risultato_page.dart: pagina dei risultati.
- test/widget_test.dart: test del flusso di ricerca.
