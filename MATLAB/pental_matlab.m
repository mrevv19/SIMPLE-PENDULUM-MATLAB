clc;
clear;
close all;
set(groot,'defaultFigureToolBar','none');
set(groot,'defaultFigureMenuBar','none');


disp('     ANALISIS DEL PENDULO SIMPLE');

%% 1. INTRODUCIR DATOS EXPERIMENTALES

disp('Introduce los datos experimentales');

% Longitudes del pendulo en metros
L = [0.20 0.30 0.40 0.50 0.60];

% Tiempos medidos para 10 oscilaciones (segundos)
t = [9.02 11.02 12.72 14.20 15.58];

% Numero de oscilaciones medidas
N = 10;

% Incertidumbres instrumentales
dL = 0.001;   % Incertidumbre de longitud (m)
dt = 0.10;    % Incertidumbre del tiempo (s)

%% 2. CALCULO DEL PERIODO

T = t/N;

% Cuadrado del periodo
T2 = T.^2;

% Incertidumbre del periodo
dT = dt/N;

% Incertidumbre de T^2
dT2 = 2*T*dT;

disp('DATOS EXPERIMENTALES:');
disp('Longitud (m) | Tiempo (s) | Periodo (s) | T^2 (s^2)');

for i = 1:length(L)
    fprintf('%10.3f %12.3f %12.4f %12.5f\n', L(i), t(i), T(i), T2(i));
end

%% 3. AJUSTE LINEAL T^2 FRENTE A L

disp('AJUSTE LINEAL');

% Ajuste de primer grado
p = polyfit(L,T2,1);

% Pendiente y ordenada en el origen
a = p(1);
b = p(2);

% Valores ajustados
T2_ajustado = polyval(p,L);

% Calculo de los residuos
residuos = T2 - T2_ajustado;

% Desviacion tipica de los residuos
n = length(L);
sigma = sqrt(sum(residuos.^2)/(n-2));

% Incertidumbre de la pendiente
Lmedia = mean(L);
Sxx = sum((L-Lmedia).^2);

da = sigma/sqrt(Sxx);

disp(['Pendiente a = ', num2str(a), ' s^2/m']);
disp(['Ordenada b = ', num2str(b), ' s^2']);
disp(['Incertidumbre de la pendiente = ', num2str(da), ' s^2/m']);

%% 4. CALCULO DE LA GRAVEDAD

% Para el pendulo simple:
% T^2 = (4*pi^2/g)*L

g = 4*pi^2/a;

% Propagacion de incertidumbre
dg = (4*pi^2/a^2)*da;

disp('RESULTADOS DE LA GRAVEDAD');

disp(['Gravedad experimental g = ', num2str(g), ' m/s^2']);

disp(['Incertidumbre de g = +/- ', num2str(dg), ' m/s^2']);

disp(['Resultado final: g = ', num2str(g), ' +/- ', num2str(dg), ' m/s^2']);

% Valor teorico
g_teorica = 9.81;

% Error relativo porcentual
error_relativo = abs(g-g_teorica)/g_teorica*100;

disp(['Gravedad teorica = ', num2str(g_teorica), ' m/s^2']);

disp(['Error relativo = ', num2str(error_relativo), ' %']);

%% 5. GRAFICA T^2 FRENTE A L

figure(1);

plot(L,T2,'bo','MarkerFaceColor','b');
hold on;

% Recta de ajuste
L_recta = linspace(min(L),max(L),100);
T2_recta = polyval(p,L_recta);

plot(L_recta,T2_recta,'r-','LineWidth',1.5);

xlabel('Longitud L (m)');
ylabel('Periodo al cuadrado T^2 (s^2)');
title('Ajuste lineal del pendulo simple');

legend('Datos experimentales','Ajuste lineal', 'Location','northwest');

grid on;

%% 6. GRAFICA DE LOS RESIDUOS

figure(2);

plot(L,residuos,'ko','MarkerFaceColor','g');
hold on;

yline(0,'r--');

xlabel('Longitud L (m)');
ylabel('Residuos (s^2)');
title('Residuos del ajuste lineal');

grid on;

%% 7. GRAFICA DEL PERIODO FRENTE A LA LONGITUD

figure(3);

plot(L,T,'mo','MarkerFaceColor','m');

xlabel('Longitud L (m)');
ylabel('Periodo T (s)');
title('Periodo del pendulo frente a su longitud');

grid on;

%% 8. FINAL DEL PROGRAMA

disp('       ANALISIS FINALIZADO');

