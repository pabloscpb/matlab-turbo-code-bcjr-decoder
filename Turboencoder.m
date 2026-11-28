T = [1 0 0;  
     3 0 0;  
     4 0 1; 
     2 0 1;  
     3 1 1;  
     1 1 1;  
     2 1 0;  
     4 1 0]; 

ub = [1 0 1 0 1 0 0];
N = length(ub);  

estado = 1;
out1 = zeros(1, N);  
out2 = zeros(1, N);  

for k = 1:N
    in = ub(k);
    idx = estado + in * 4;
    nuevo_estado = T(idx, 1);
    out1(k) = T(idx, 2);  
    out2(k) = T(idx, 3);  
    estado = nuevo_estado;
end

fprintf('Encoder 1 Output:\n');
disp([out1; out2])

I = [3 4 1 5 2 6 7];

ub_int(I) = ub;
estado = 1;
out3 = zeros(1, N);  
for k = 1:N
    in = ub_int(k);
    idx = estado + in * 4;
    nuevo_estado = T(idx, 1);
    out3(k) = T(idx, 3);  
    estado = nuevo_estado;
end

fprintf('Encoder 2 Parity Output:\n');
disp(out3)

Turbo = [out1; out2; out3];

fprintf('Turbo Encoder Output:\n');
disp(Turbo)
