function g = gcd_order(y, D)
% GCD_ORDER  Sub-harmonic order from the GCD of hop-index differences.
% Exact for one clean emitter. A single stray value can force g = 1.
[~, zbar] = circ_score(y, D);
off = angle(zbar)/(2*pi)*D;
d = unique(diff(sort(round((y(:) - off)/D))));
d = d(d > 0);
g = 0;
for i = 1:numel(d)
    g = gcd(g, d(i));
    if g == 1, break; end
end
g = max(g, 1);
end
