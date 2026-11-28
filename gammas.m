function [ out ] = gammas( Le, Lc, cs, cp, ys, yp )
% Le: info extrínseca
% Lc: constante del canal
% cs/cp: bits codificados (bipolares)
% ys/yp: recibidos del canal

out = exp(0.5 * Le * cs + 0.5 * Lc * (ys * cs + yp * cp));
end
