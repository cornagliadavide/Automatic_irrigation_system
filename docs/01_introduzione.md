# 1. Introduzione e Obiettivi del Progetto

## 1.1 Inquadramento e Motivazione
L'ottimizzazione delle risorse idriche ed energetiche rappresenta una delle sfide più rilevanti nell'ambito dell'agricoltura di precisione, della gestione del verde urbano e del monitoraggio ambientale. Nei contesti domestici, hobbistici o sperimentali, la gestione dell'irrigazione viene spesso affidata a interventi manuali discontinui oppure a temporizzazioni fisse a ciclo aperto. Questi approcci presentano limiti evidenti: operano indipendentemente dallo stato reale di umidità del substrato, non tengono conto della dinamica di assorbimento e ritenzione idrica del terreno né delle variazioni microclimatiche ambientali, e finiscono facilmente per produrre sprechi d'acqua, stress idrico o ristagni radicali.

A queste criticità si aggiunge il tema dell'autonomia energetica. Installare un sistema di controllo e attuazione in aree esterne o su postazioni fisse non sempre servite dalla rete elettrica richiede una gestione attenta dell'energia disponibile, bilanciando il fabbisogno del microcontrollore, dei sensori e dell'attuatore con la variabilità delle fonti rinnovabili e la capacità di accumulo.

Il presente lavoro di tesi nasce con l'intento di progettare, assemblare e validare un sistema di irrigazione automatico ibrido, autonomo dal punto di vista energetico e basato su controllo a ciclo chiuso. Il prototipo non si limita all'esecuzione di una soglia o di una sequenza di attivazione, ma integra la misura delle grandezze di sistema, la gestione energetica e la registrazione telemetrica dei dati così da costituire una base concreta per l'analisi dinamica, la modellazione del processo e la futura identificazione del sistema.

## 1.2 Obiettivi del Lavoro
Per tradurre queste motivazioni in un sistema funzionante e verificabile sperimentalmente, il lavoro è stato articolato nei seguenti obiettivi principali:

1. **Sviluppo dell'Hardware Ibrido e del Firmware di Controllo:** progettazione, cablaggio su basetta millefori e programmazione di un sistema di controllo basato su microcontrollore Arduino, alimentato da un architettura ibrida con pannelli solari e accumulo a batteria, dotato di stadio di potenza per il pilotaggio dell'attuatore idraulico e di logiche di sicurezza e protezione (come la gestione dello spunto, il debounce del sensore di livello e l'isteresi energetica).
2. **Telemetria e Acquisizione Dati Sperimentali:** implementazione di un canale di comunicazione seriale tramite modulo Bluetooth (HC-05) per il logging strutturato delle grandezze principali del sistema (`Tempo_s`, umidità del suolo, tensione di batteria e comando `PWM`) durante diverse sessioni di prova con diversi passi di campionamento ed eventi di forzatura.
3. **Modellistica Dinamica e Controllo:** studio del comportamento dinamico del sistema terreno-sensore e del processo di irrigazione (inclusi aspetti quali ritardo temporale, risposta a sollecitazioni e tempi di assestamento) finalizzato alla costruzione di un modello matematico e alla definizione delle logiche di controllo.
4. **Validazione Sperimentale sul Banco di Prova:** esecuzione di una campagna di acquisizione su un banco di prova reale, con monitoraggio prolungato delle variabili operative e confronto con i dati ambientali e meteorologici di riferimento (come le rilevazioni della stazione ARPAV di Mira).
5. **Creazione di Grafici e Analisi Esplorativa dei Dati:** sviluppo di script in MATLAB per l'importazione automatica dei dataset, la normalizzazione temporale, la generazione di grafici multi-canale chiari e leggibili (anche in presenza di forzature manuali o diversi intervalli di campionamento) e la predisposizione dei dati per le successive fasi di analisi quantitativa e identificazione del sistema.

## 1.3 Struttura del Documento
L'elaborato è organizzato secondo il seguente schema:

- **Capitolo 1 – Introduzione e Obiettivi del Progetto:** inquadra il contesto applicativo, le motivazioni del lavoro, gli obiettivi tecnici e sperimentali perseguiti e la struttura della tesi.
- **Capitolo 2 – Architettura Hardware, Firmware e Telemetria:** descrive l'architettura elettrica ed energetica del prototipo, la mappatura dei segnali, la logica di controllo implementata su microcontrollore e il sistema di acquisizione dati via Bluetooth.
- **Capitolo 3 – Modellistica Dinamica e Algoritmo di Controllo:** affronta la rappresentazione dinamica del sistema, l'impostazione del modello ingresso-uscita, l'analisi delle caratteristiche temporali del processo e la logica di controllo.
- **Capitolo 4 – Campagna Dati, Visualizzazione e Risultati Sperimentali:** illustra le prove sperimentali svolte, la pipeline di elaborazione e rappresentazione grafica in MATLAB, l'analisi degli andamenti osservati e il confronto con i dati ambientali.
- **Capitolo 5 – Conclusioni e Sviluppi Futuri:** sintetizza i risultati ottenuti, i limiti riscontrati durante la prototipazione e le possibili estensioni future del sistema.
