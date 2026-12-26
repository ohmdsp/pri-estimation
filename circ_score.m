function [R, zbar] = circ_score(x, D)
% CIRC_SCORE  Circular concentration of x for each candidate spacing in D.
%   zbar = mean(exp(j*2*pi*x/D)),  R = |zbar|
% R is near 1 when x sits on a grid of spacing D (any offset), and near 0
% when it does not. mod(x,D)/D gives the same phase, so mod is not needed.
x = x(:);
zbar = zeros(size(D));
block = max(1, floor(2e5/numel(x)));     % candidates per block, limits memory
for i = 1:block:numel(D)
    k = i:min(i+block-1, numel(D));
    p = 2*pi*(x*(1./reshape(D(k), 1, [])));
    zbar(k) = mean(cos(p), 1) + 1j*mean(sin(p), 1);
end
R = abs(zbar);
end
