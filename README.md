# Automatic Irrigation System

Questo è un progetto basato su Arduino per gestire l'irrigazione automatica delle piante. 
Il sistema monitora costantemente l'umidità del terreno e attiva automaticamente una pompa per l'irrigazione quando necessario, evitando che le piante si secchino, registrando al contempo i dati telemetrici per la modellazione e l'identificazione del sistema.

---

## Componenti Hardware

### Logica e Controllo
- **Arduino Nano** (ATmega328P) — microcontrollore principale
- **Modulo driver MOSFET dual-channel** — pilota la pompa ad alta corrente tramite segnale PWM (Pin D9)
- **Modulo Bluetooth HC-05** — per il monitoraggio e la trasmissione telemetrica CSV tramite comunicazione seriale (38400 baud)

### Sensori
- **Sensore di umidità del suolo capacitivo** — collegato al pin A0
- **Sensore di livello a galleggiante** — collegato al pin A2
- **Partitore di tensione** (R₁ = 10 kΩ, R₂ = 4.7 kΩ) — per la lettura della tensione della batteria sul pin A4

### Alimentazione ed Energia
- **2× Pannelli solari** da 6V, 3W — collegati in serie (12V)
- **2× Celle Li-Ion 18650**
- **Pacco batterie di riserva** — 4× stilo AA (6V)
- **Modulo di ricarica TP5100** — ricarica in due fasi (corrente/tensione costante), configurato per 2 celle in serie (8.4V)
- **BMS 2S** — protezione da sovraccarica e scarica profonda (corrente massima 3A)
- **Convertitore Buck XL4015** — step-down regolabile, stabilizza l'uscita a 5V
- **Condensatore** da 2200µF 25V — bypass anti-spunto in parallelo alla pompa

### Attuazione
- **Pompa dell'acqua a immersione** 5V
- **Diodi di protezione**: 1N5822 Schottky (linea solare) + 1N4007 (linea di riserva)

### Struttura e Prototipazione
- **Basetta millefori** (per il montaggio definitivo)
- **Contenitore stampato in 3D** con supporto per i pannelli solari

---

## Debugging & Note Operative

Durante la fase di prototipazione e test sono stati individuati e risolti i seguenti punti critici per la stabilità del sistema:

1. **Gestione dello Spunto Meccanico ed Elettrico:**
   - La pompa richiede una corrente di spunto elevata per vincere l'inerzia iniziale della girante.
   - È stato configurato un impulso PWM al valore massimo (`255`) per una durata continua per garantire il corretto spunto e l'erogazione costante.
   - L'aggiunta del condensatore da 2200µF previene crolli di tensione improvvisi sulla logica dell'Arduino Nano durante la commutazione del MOSFET.
     
2. **Cablaggio e Connessioni di Potenza:**
   - **Morsetti a vite del MOSFET:** evitare l'uso di pin rigidi flessibili o guaine termorestringenti all'interno dei morsetti a vite blu del MOSFET. Per garantire il passaggio delle correnti di picco senza cadute di tensione resistive, i fili multifilo della pompa vanno spellati e serrati a **rame nudo** direttamente nei morsetti.
   - **Manutenzione Girante:** in caso di mancato avvio con segnale PWM presente, verificare lo sblocco meccanico manuale della girante da eventuali sedimenti o attriti interni.
     
3. **Isolamento della Linea di Potenza:**
   - L'alimentazione USB del PC alimenta unicamente la logica del microcontrollore e i sensori. Per l'attivazione della pompa è sempre necessaria la presenza della linea di potenza attiva (batterie / Buck converter).

---

## Campagna Sperimentale & Analisi Dati (MATLAB)

Per analizzare il comportamento dinamico del sistema e preparare i dati alle successive fasi di identificazione tramite *System Identification Toolbox*, è stata eseguita una campagna di acquisizione telemetrica via Bluetooth e realizzata una pipeline di elaborazione in MATLAB:

1. **Acquisizione e strutturazione (`data/`):** i log seriali (`Tempo_s`, `Umidita` [ADC], `Tensione_V`, `PWM` [0–255]) sono stati raccolti in fogli Excel (`Campionamenti`) suddivisi in tre sessioni ufficiali:
   - **Prova 1 ($T_s = 10\text{ s}$, ~62 min):** acquisizione ad alta densità di campioni con pompa spenta (`PWM = 0`).
   - **Prova 2 ($T_s = 120\text{ s}$, 120 min):** monitoraggio a regime a passo 2 minuti con pompa spenta (`PWM = 0`).
   - **Prova 3 ($T_s = 120\text{ s}$ con forzatura manuale):** acquisizione con sollevamento manuale del sensore capacitivo attorno al minuto 30 (`1800 s < t < 2040 s`) per verificare la risposta a una perturbazione esterna.
2. **Elaborazione e visualizzazione (`matlab/`):** gli script MATLAB importano automaticamente i dati tramite `readtable`, normalizzano l'asse temporale in minuti, generano grafici multi-canale ad alto contrasto (`subplot(3,1,...)`) esportati in `.png` e costruiscono gli oggetti `iddata` pronti per la stima dei modelli ingresso-uscita.

---

## Struttura del Progetto

- `arduino_code/`: contiene lo sketch definitivo (`.ino`) da caricare su Arduino Nano con logica di controllo PWM, debounce galleggiante, isteresi batteria e log Bluetooth.
- `data/`: raccoglie i fogli Excel e i dataset delle tre prove sperimentali ufficiali (`Prova 1`, `Prova 2`, `Prova 3`).
- `docs/`: contiene la documentazione testuale e i capitoli introduttivi della tesi.
- `matlab/`: contiene gli script `.m` di importazione/visualizzazione dati e i grafici esplorativi `.png` delle tre prove.
- `project_photos/`: raccoglie le foto del prototipo hardware e del banco di prova.
- `schematic/`: contiene gli schemi elettrici KiCad per il collegamento dei componenti e dei pin.
