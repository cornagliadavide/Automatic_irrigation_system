# 1. Introduzione e Obiettivi del Progetto

## 1.1 Inquadramento e Motivazione
L'ottimizzazione delle risorse idriche ed energetiche rappresenta una delle sfide principali nell'agricoltura di precisione e nella gestione del verde. I sistemi di irrigazione tradizionali a ciclo aperto operano spesso con temporizzazioni fisse, ignorando la reale dinamica di assorbimento del terreno e le condizioni microclimatiche ambientali. Ciò comporta sprechi d'acqua, rischio di ristagni radicali e inefficienze energetiche.

Il presente lavoro di tesi si propone di progettare, realizzare e validare un **sistema di irrigazione automatico ibrido**, autonomo dal punto di vista energetico e guidato da un controllo a ciclo chiuso.

## 1.2 Obiettivi del Lavoro
I principali obiettivi del progetto sono:
1. **Sviluppo dell'Hardware Ibrido:** Progettazione e prototipazione di una scheda di controllo basata su microcontrollore Arduino, alimentata da un sistema isolato batteria/pannello fotovoltaico, con stadio di attuazione per la micropompa a immersione DC 3V.
2. **Controllo e Modellistica:** Identificazione della risposta dinamica del sistema terreno-sensore (caratterizzata da tempo di ritardo $\tau$ e tempo di assestamento) per la calibrazione dell'algoritmo di controllo.
3. **Telemetria e Acquisizione Dati:** Implementazione di un flusso di trasmissione dati via Bluetooth (HC-05) per il logging in tempo reale e il monitoraggio dei parametri fondamentali ($V_{bat}$, umidità del terreno, stato attuatore PWM).
4. **Validazione Sperimentale in Campo:** Esecuzione di una campagna dati su banco di prova reale (vaso di *Cycas* con pacciamatura in argilla/corteccia) correlata con le rilevazioni meteorologiche della stazione ARPAV di Mira.

## 1.3 Struttura del Documento
- **Capitolo 2 - Architettura Hardware e Telemetria:** Descrizione del circuito elettrico, gestione energetica e protocolli di comunicazione.
- **Capitolo 3 - Modellistica Dinamica e Algoritmo di Controllo:** Formulazione della funzione di trasferimento, stima dei parametri del modello e sintesi del controllore.
- **Capitolo 4 - Campagna Dati e Risultati Sperimentali:** Analisi dei log di telemetria, fitting dei dati e riscontro con le variabili ambientali ARPAV.
- **Capitolo 5 - Conclusioni e Sviluppi Futuri:** Considerazioni finali sulla sostenibilità del prototipo e scalabilità del sistema.
