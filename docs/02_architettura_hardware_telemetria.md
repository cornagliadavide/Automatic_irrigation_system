# 2. Architettura Hardware, Firmware e Telemetria

## 2.1 Prime Fasi di Sviluppo, Riferimenti Iniziali e Simulazione su Tinkercad
Il percorso di realizzazione del sistema ha preso avvio da una fase esplorativa volta a definire un'architettura semplice, modulare e facilmente verificabile. Come punto di partenza concettuale è stato preso come riferimento un repository/tutorial relativo a un sistema di irrigazione basato su ESP32 accoppiato a una pompa ([ESP32 Automatic Irrigation System – ESP32IO](https://esp32io.com/tutorials/esp32-automatic-irrigation-system)), utile per orientare la struttura generale del controllo e della logica di intervento, adattandola poi alle esigenze del presente progetto.

In questa fase iniziale sono stati acquisiti i primi componenti essenziali per costruire un prototipo dimostrativo: un microcontrollore Arduino Nano, un relè, una piccola breadboard, cavetti ponticelli pinnati per i collegamenti su breadboard, una pompa, un sensore di livello dell'acqua a galleggiante e un pacco da quattro batterie non ricaricabili da 6 V (un elemento di riserva e sicurezza che è stato mantenuto nell'architettura anche in seguito, per garantire continuità o una soglia di sicurezza nei periodi di scarsa insolazione o di non funzionamento della linea principale).

Prima e durante il montaggio fisico, **Tinkercad** — ambiente già utilizzato nel corso di Enertronica — è stato impiegato per scrivere il primo codice di controllo, testare la logica di funzionamento e verificare i livelli di tensione del circuito in un contesto sicuro e rapido da modificare. Nella simulazione iniziale di riferimento (mostrata in Figura 2.1, sviluppata partendo da una configurazione su breadboard con microcontrollore, sensore di umidità del suolo, attuazione, condensatore e alimentazione) sono stati verificati i collegamenti e il comportamento dei segnali prima di estendere il sistema con l'alimentazione fotovoltaica, la coppia di batterie ricaricabili (connessa poi con la logica e la gestione di controllo della tensione minima) e il modulo telemetrico.

![Primo circuito simulato su Tinkercad](../project_photos/progetto-iniziale.png)
*Figura 2.1 – Schema preliminare del sistema realizzato su Tinkercad per la verifica della logica e dei livelli di tensione.*

## 2.2 Evoluzione del Cablaggio: dalla Breadboard alla Basette Millefori
Nella prima fase di prototipazione, tutti i componenti sono stati collegati su breadboard tramite cavetti ponticelli: questa scelta ha permesso di modificare rapidamente i cablaggi, ispezionare i nodi con il multimetro e validare le singole porzioni del circuito (sensori, alimentazione, pilotaggio e protezioni).

Una volta verificata la funzionalità complessiva e consolidata la disposizione dei collegamenti, il circuito è stato trasferito su **basetta millefori** tramite saldatura a stagno. Il passaggio dalla breadboard alla millefori ha consentito di ottenere una realizzazione più stabile, compatta e resistente alle sollecitazioni meccaniche e ai falsi contatti tipici dei collegamenti volanti, ponendo le basi per l'inserimento dell'intero sistema all'interno dell'involucro finale, realizzato mediante stampa 3D con plastiche adatte alle condizioni climatiche esterne.
<div align="center">
  <img src="../project_photos/Buck-stepdown.jpg" alt="Convertitore buck integrato su basetta millefori e contenitore" width="420" /><br>
  <em>Figura 2.3 – Modulo convertitore buck step-down integrato sulla basetta millefori insieme ad Arduino Nano e stadio MOSFET.</em>
</div>

## 2.3 Alimentazione Fotovoltaica, Conversione Buck e Gestione Energetica
Con l'introduzione dell'alimentazione solare, sono stati acquistati i pannelli fotovoltaici e adottata una configurazione con **collegamento in serie**, scelta con l'obiettivo di disporre di una corrente adeguata alle esigenze del sistema. Tuttavia, l'analisi delle tensioni in gioco ha evidenziato che il valore generato dai pannelli in serie risultava troppo elevato per essere applicato direttamente ai pin di Arduino.

Per risolvere questa criticità e garantire un'alimentazione regolata e sicura per la logica e per i carichi a tensione nominale inferiore, è stato integrato un **convertitore buck** (step-down) per abbassare la tensione proveniente dalla sezione fotovoltaica. Accanto a questo stadio, l'architettura energetica è stata completata con la gestione delle batterie ricaricabili — includendo il controllo e la protezione legate alla tensione minima per preservarne l'integrità — e con il mantenimento del pacco da quattro batterie non ricaricabili da 6 V come riserva/sicurezza per i periodi di poca luce o per le condizioni di emergenza.

Particolare attenzione è stata inoltre dedicata alla fase di attuazione: durante lo sviluppo sperimentale si è passati dall'impiego iniziale di un relè al pilotaggio tramite **MOSFET**, accompagnato da accorgimenti pratici quali l'inserimento di un condensatore di bypass in parallelo alla pompa per contenere i cali di tensione allo spunto, l'impiego di diodi di protezione sulle linee di alimentazione e la cura dei collegamenti di potenza (con serraggi a rame nudo nei morsetti a vite del MOSFET e separazione tra alimentazione logica e linea di potenza).
| | |
| :---: | :---: |
| <img src="../project_photos/mosfet.jpg" alt="Stadio di pilotaggio con MOSFET" width="300" /><br>*Figura 2.2 – Modulo MOSFET e collegamenti di potenza.* | <img src="../project_photos/IMG_4710.JPG" alt="Convertitore buck step-down" width="300" /><br>*Figura 2.3 – Convertitore buck per la regolazione della tensione.* |
## 2.4 Mappatura dei Segnali, Firmware e Telemetria (HC-05)
Il firmware eseguito su Arduino Nano gestisce in modo coordinato l'acquisizione dei segnali, le protezioni operative, il comando dell'attuatore e l'invio dei dati telemetrici:

- **Acquisizione sensori e misure:** lettura dell'umidità del suolo tramite sensore capacitivo (pin `A0`), controllo del livello del serbatoio tramite sensore a galleggiante con gestione del *debounce* (pin `A2`) e monitoraggio della tensione di batteria tramite partitore resistivo (pin `A4`).
- **Attuazione e protezioni:** generazione del segnale `PWM` (pin `D9`) verso lo stadio di potenza MOSFET, con gestione dello spunto iniziale della pompa e logiche di sicurezza/isteresi legate allo stato energetico e al livello idrico.
- **Trasmissione telemetrica via Bluetooth (HC-05):** integrazione del modulo seriale Bluetooth **HC-05** (a `38400 baud`) per trasmettere in tempo reale i dati di sessione in formato CSV (`Tempo_s`, umidità in valori `ADC`, tensione in volt e comando `PWM` su scala `0–255`), consentendo il salvataggio strutturato delle prove sperimentali e la successiva analisi in MATLAB.

## 2.5 Involucro Meccanico e Stampa 3D
Completata la saldatura su millefori e l'integrazione del modulo Bluetooth HC-05, l'attenzione si è rivolta alla protezione fisica e all'ordinamento meccanico del prototipo tramite la **stampa 3D di un contenitore** dedicato ad alloggiare il circuito. L'involucro permette di racchiudere in modo ordinato la scheda e i cablaggi, proteggendo l'elettronica durante le prove sul banco e in ambiente esterno e facilitando il posizionamento dei pannelli e delle connessioni verso sensori e pompa.
