# Analisi Dati e Visualizzazione in MATLAB

Questa cartella raccoglie gli script MATLAB e i grafici esplorativi (`.png`) generati a partire dai dataset sperimentali salvati in `../data/`.

## 1. Flusso di lavoro degli script
Per evitare elaborazioni manuali ripetitive sui fogli Excel e preparare i dati alle successive fasi di identificazione del sistema tramite *System Identification Toolbox*, è stata sviluppata una pipeline automatica basata su `readtable` e `iddata`:

* **Importazione dei dati:** lettura diretta dal foglio `Campionamenti` dei file Excel (`Tempo_s`, `Umidita`, `Tensione_V`, `PWM`).
* **Normalizzazione temporale:** conversione dell'asse dei tempi da secondi (`t`) a minuti (`t/60`) per rendere immediata la lettura delle prove su scala oraria.
* **Layout multi-canale (`subplot(3,1,...)`):** visualizzazione sincronizzata su tre riquadri verticali:
  1. **Umidità [ADC]:** segnale analogico del sensore capacitivo di umidità del terreno.
  2. **Tensione [V]:** andamento del pacco batterie 2S con scala fissata tra `8.0 V` e `9.0 V` per evidenziare anche le piccole variazioni.
  3. **PWM [0–255]:** segnale di comando della pompa rappresentato a gradini (`stairs`).
* **Formattazione e pulizia grafica:** sfondo bianco, griglie attive, spessori di linea dedicati e testi/assi in nero ad alto contrasto per l'esportazione nitida in `.png`.
* **Preparazione oggetto `iddata`:** creazione nel Workspace della variabile `data_id` con passo di campionamento $T_s$ coerente con ciascuna prova (`10 s` o `120 s`), pronta per la futura stima dei modelli dinamici.

## 2. Script e grafici inclusi
* **Prova Ufficiale 1 (`Ts = 10 s`):** acquisizione ad alta densità di campionamento (~62 minuti, pompa spenta `PWM = 0`). Mostra un calo progressivo dell'umidità da circa `288 ADC` a `270 ADC` e tensione stabile intorno a `8.55–8.7 V`.
* **Prova Ufficiale 2 (`Ts = 120 s`):** monitoraggio di 120 minuti a passo 2 minuti senza attuazione (`PWM = 0`). L'umidità resta in una banda stretta tra `228` e `234 ADC`, con tensione stabile intorno a `8.6–8.75 V`[cite: 1].
* **Prova Ufficiale 3 (`Ts = 120 s` con forzatura manuale):** oltre all'andamento ordinario delle grandezze, lo script dedicato evidenzia l'intervallo di forzatura manuale (`1800 s < t < 2040 s`, attorno al minuto 30) dovuta al sollevamento manuale del sensore in aria per osservarne la risposta.

## 3. Prossimi passi
Completata la fase di estrazione e verifica grafica delle tre prove, gli script verranno estesi con le routine di identificazione (`tfest` / *System Identification Toolbox*) per ricavare il modello dinamico ingresso-uscita del sistema.
