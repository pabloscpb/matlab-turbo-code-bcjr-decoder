function [ out ] = gammas_par(Lc, cp, yp)


out = exp(0.5 * Lc * yp * cp);
end
