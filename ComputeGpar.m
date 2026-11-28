function [ Ge ] = ComputeGpar( Lc, Tbp, inputs )
N = length(inputs(1,:));
Ge = zeros(8,N);

for i = 1:N
    for j = 1:8
        cp = Tbp(j,3);
        yp = inputs(2,i);
        Ge(j,i) = gammas_par(Lc, cp, yp);
    end
end
end
