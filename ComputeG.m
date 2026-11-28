function [ G ] = ComputeG( Le, Lc, Tbp, inputs )
N = length(Le);
G = zeros(8, N);

for i = 1:N
    for j = 1:8
        cs = Tbp(j,2);
        cp = Tbp(j,3);
        ys = inputs(1,i);
        yp = inputs(2,i);
        G(j,i) = gammas(Le(i), Lc, cs, cp, ys, yp);
    end
end
end
