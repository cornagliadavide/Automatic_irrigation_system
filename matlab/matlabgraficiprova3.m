%% Pulizia ambiente
clear; clc; close all;

%% 1. Caricamento dati da Excel
nomeFile = 'Prova Ufficiale 3.xlsx';
nomeFoglio = 'Campionamenti';

T = readtable(nomeFile, 'Sheet', nomeFoglio);

t = T.Tempo_s;          % Tempo [s]
umidita = T.Umidita;    % Valore ADC sensore capacitivo
tensione = T.Tensione_V;% Tensione pacco batterie 2S [V]
pwm = T.PWM;            % Comando PWM pompa (0-255)
Ts = 120;               % Passo di campionamento [s]

%% 2. Identificazione manuale dell'evento di forzatura (metadato)
% Tra t = 1800s e t = 2040s il sensore è stato sollevato in aria
idx_forzatura = (t > 1800) & (t < 2040);

%% 3. Grafici esplorativi della prova
fig = figure('Name', 'Analisi Telemetria - Prova Ufficiale 3', 'Color', 'w');

% Subplot 1: Umidità del terreno
ax1 = subplot(3,1,1);
plot(t/60, umidita, '-o', 'LineWidth', 1.2, 'MarkerSize', 4); hold on;
plot(t(idx_forzatura)/60, umidita(idx_forzatura), 'ro', 'MarkerSize', 8, 'LineWidth', 2);
ylabel('Umidità [ADC]');
title('Andamento Telemetria (Passo 120s)');
legend('Campioni normali', 'Forzatura manuale (sensore in aria)', 'Location', 'best');
grid on;

% Subplot 2: Tensione pacco batterie 2S
ax2 = subplot(3,1,2);
plot(t/60, tensione, '-s', 'Color', [0.85 0.33 0.10], 'LineWidth', 1.2, 'MarkerSize', 4);
ylabel('Tensione [V]');
ylim([8.0 9.0]); % Scala fissa per apprezzare la stabilità del pacco 2S
grid on;

% Subplot 3: Comando Pompa (PWM)
ax3 = subplot(3,1,3);
stairs(t/60, pwm, 'k', 'LineWidth', 1.5);
xlabel('Tempo [minuti]');
ylabel('PWM [0-255]');
ylim([-10 265]);
grid on;

%% 4. Forza testo, numeri e bordi in nero per una lettura nitida su bianco
assi = [ax1, ax2, ax3];
for k = 1:numel(assi)
    assi(k).Color = 'w';
    assi(k).XColor = [0 0 0];
    assi(k).YColor = [0 0 0];
    assi(k).Title.Color = [0 0 0];
    assi(k).XLabel.Color = [0 0 0];
    assi(k).YLabel.Color = [0 0 0];
    assi(k).FontWeight = 'bold';
end

%% 5. Preparazione dati per System Identification Toolbox
data_id = iddata(umidita, pwm, Ts);
data_id.InputName = {'Pompa_PWM'};
data_id.OutputName = {'Umidita_ADC'};
data_id.TimeUnit = 'seconds';

disp('Dati caricati correttamente nel Workspace! Variabile creata: data_id');