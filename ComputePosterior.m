function [ Le_new ] = ComputePosterior( Le, Lc, Tbp, decoder_inputs )
N = length(Le);

G = ComputeG(Le, Lc, Tbp, decoder_inputs);
Gpar = ComputeGpar(Lc, Tbp, decoder_inputs);

A = zeros(4, N+1);
Asum = zeros(1, N+1);
A(1,1) = 1.0;

% FORWARD
for i = 2:N+1
    for j = 1:8
        from_state = mod(j-1, 4) + 1;
        to_state = Tbp(j,1);
        A(to_state,i) = A(to_state,i) + A(from_state,i-1) * G(j,i-1);
    end
    Asum(i) = sum(A(:,i));
    A(:,i) = A(:,i) / Asum(i);  % normalización
end

% BACKWARD
B = zeros(4, N);
B(1,N) = 1.0;

for i = N-1:-1:1
    for j = 1:8
        from_state = mod(j-1, 4) + 1;
        to_state = Tbp(j,1);
        B(from_state,i) = B(from_state,i) + B(to_state,i+1) * G(j,i+1);
    end
    B(:,i) = B(:,i) / Asum(i+1);  % normalización
end

% RAMAS
R = zeros(8,N);

for i = 1:N
    for j = 1:8
        from_state = mod(j-1, 4) + 1;
        to_state = Tbp(j,1);
        R(j,i) = A(from_state,i) * B(to_state,i) * Gpar(j,i);
    end
end

% Extrínseco
Le_new = log(sum(R(5:8,:)) ./ sum(R(1:4,:)));
end
