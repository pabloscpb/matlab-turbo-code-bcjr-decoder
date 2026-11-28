% Datos recibidos del canal
Y(1,:) = [2 1 3 -2 2 -4 -5];     % Sistemático
Y(2,:) = [-5 1 -1 -1 1 -2 -1];   % Paridad 1
Y(3,:) = [6 -1 2 -2 -5 5 -6];    % Paridad 2

N = length(Y(1,:));

% Parámetros del canal
Es = 0.25;
N0 = 1;
Lc = 4 * Es / N0;

% Trellis codificador original (debes definir la matriz T antes)
% Ejemplo de T (debes adaptarlo a tu caso):
% T = [1 0 0; 2 1 1; 3 0 1; 4 1 0]; 
% Aquí solo un ejemplo, usa tu matriz T real
% Asumiendo que tienes T ya definido fuera de este fragmento

Tbp(:,1) = T(:,1);
Tbp(:,2) = T(:,2)*2 - 1;  % de binario a bipolar
Tbp(:,3) = T(:,3)*2 - 1;

% Inputs para los decodificadores
decoder1_inputs(1,:) = Y(1,:); % Sistemático
decoder1_inputs(2,:) = Y(2,:); % Paridad 1

% Define un interleaver (puede ser aleatorio o fijo)
interleaver = [3 1 4 2 7 5 6];       % ejemplo fijo
deinterleaver(interleaver) = 1:N;   % inversa del interleaver

% Inputs del decodificador 2 (sistemático entrelazado + paridad 2)
decoder2_inputs(1,:) = Y(1,interleaver);  % Sistemático entrelazado
decoder2_inputs(2,:) = Y(3,:);            % Paridad 2

% Inicialización
Le = zeros(1, N);

% Turbo Iteraciones
    
% DECODIFICADOR 1
Le_new = ComputePosterior(Le, Lc, Tbp, decoder1_inputs);

% Calcular gammas para decodificador 1
[Gammas1, Gammas_parciales1] = calcular_gammas(Le, Lc, Tbp, decoder1_inputs);

% Mostrar gammas (opcional)
fprintf('Iteración %d - Gammas Decodificador 1:\n', 1);
disp(Gammas1);
fprintf('Iteración %d - Gammas parciales Decodificador 1:\n', 1);
disp(Gammas_parciales1);

% Decisión temporal
L_u = Le + Lc * decoder1_inputs(1,:) + Le_new;
u_decoded = (sign(L_u)+1)/2;

fprintf('Iteración %d, bits decodificados: ', 1);
disp(u_decoded);

% EntrelaZamiento del extrínseco
Le_int = Le_new(interleaver);

[Gammas, ~] = calcular_gammas(Le, Lc, Tbp, decoder1_inputs); 

[Alfas, Asum] = calcular_alfa(Gammas, Tbp);

fprintf('Alfas (métricas hacia adelante):\n');
disp(Alfas);


function [Gammas, Gammas_parciales] = calcular_gammas(Le, Lc, Tbp, decoder_inputs)
    N = size(decoder_inputs, 2);
    num_ramas = size(Tbp, 1);
    Gammas = zeros(num_ramas, N);
    Gammas_parciales = zeros(num_ramas, N);

    for k = 1:N
        y_s = decoder_inputs(1, k);
        y_p = decoder_inputs(2, k);
        Le_k = Le(k);

        for rama = 1:num_ramas
            c1_k = Tbp(rama, 2);
            c2_k = Tbp(rama, 3);

            expo = 0.5 * (Le_k * c1_k + Lc * (y_s * c1_k + y_p * c2_k));
            Gammas(rama, k) = exp(expo);

            expo_parcial = 0.5 * Lc * y_p * c2_k;
            Gammas_parciales(rama, k) = exp(expo_parcial);
        end
    end
end

function [Alfas, Asum] = calcular_alfa(Gammas, Tbp)
    
    [num_ramas, N] = size(Gammas);
    
    estados = unique(Tbp(:,1));
    num_estados = length(estados);
    
    Alfas = zeros(num_estados, N+1);
    
    Alfas(1,1) = 1;
    
    
    if size(Tbp,2) < 5
        error('Tbp debe contener al menos 5 columnas para estados origen y destino');
    end
    
    estados_origen = Tbp(:,5);
    estados_destino = Tbp(:,1);
    
    for k = 2:N+1
        for s = 1:num_estados
            suma = 0;
            idx_ramas = find(estados_destino == s);
            
            for i_rama = idx_ramas'
                s0 = estados_origen(i_rama); 
               
                suma = suma + Alfas(s0,k-1) * Gammas(i_rama,k-1);
            end
            Alfas(s,k) = suma;
        end
        
        Asum(k) = sum(Alfas(:,k));
        Alfas(:,k) = Alfas(:,k) / Asum(k);
    end
end

