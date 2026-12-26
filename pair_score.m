function P = pair_score(f, D, sigma)
% PAIR_SCORE  Score each spacing in D using pairs of values about D apart.
% This is the PRI transform (Nishiguchi and Kobayashi, 2000) applied to burst
% frequencies. Each pair (f, f+D) adds the phasor exp(j*2*pi*f/D).
%  - No hopper has pairs closer than its own spacing, so D/2, D/3, ... stay low.
%  - At 2*D, 3*D, ... the phasors point in different directions and cancel.
f  = sort(f(:)) - min(f);
q  = sigma/10;                           % fine histogram for fast counting
h  = accumarray(round(f/q) + 1, 1);
i  = find(h);
x  = (i - 1)*q;
P  = zeros(size(D));
for k = 1:numel(D)
    n = count_near(h, q, x + D(k), 1.5*sigma);
    P(k) = abs(sum(h(i).*n.*exp(2j*pi*x/D(k))))/numel(f);
end
end
