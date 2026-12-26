function s = fit_hopper(f, D0, sigma)
% FIT_HOPPER  Refine a candidate spacing D0 with the circular score R, then
% check that it explains a run of occupied channels.
% Returns [] if there is no such run. Fields:
%   D        refined spacing          first    lowest channel found
%   channels number of channels       R        score of the bursts that fit
%   used     logical index of the bursts that fit
%   bursts   number that fit, less the number expected by chance
s  = [];
f  = f(:);  f0 = min(f);  y = f - f0;
w  = 2.5*sigma;
q  = sigma/10;
h  = accumarray(round(y/q) + 1, 1);
cnt = @(x) count_near(h, q, x, w);

% 1. Give more weight to bursts that have partners one spacing away
own = cnt(y);
W   = max(min(own, cnt(y + D0)), min(own, cnt(y - D0)))./own;
if ~any(W), return; end
ref = mean(y);
res = 1/max(y);
nu  = 1/(1.02*D0) : res/5 : 1/(0.98*D0);
z   = zeros(size(nu));
for i = 1:numel(nu), z(i) = sum(W.*exp(2j*pi*(y - ref)*nu(i))); end
[~, i] = max(abs(z));
D   = 1/nu(i);
off = ref + angle(z(i))/(2*pi)*D;

% 2. Which grid lines hold more bursts than the space between them?
k    = (ceil((0 - off)/D) - 1 : floor((max(y) - off)/D) + 1).';
line = off + k*D;
n    = cnt(line);
bg   = zeros(size(line));
for a = [0.25 0.4 0.5 0.6 0.75], bg = bg + cnt(line + a*D)/5; end
occ  = n > max(bg + 3*sqrt(bg + 1), 4);

% 3. Best run of occupied lines, allowing single gaps
best = 0;  i = 1;  K = numel(k);
while i <= K
    if ~occ(i), i = i + 1; continue; end
    j = i;
    while (j+1 <= K && occ(j+1)) || (j+2 <= K && occ(j+2)), j = j + 1; end
    r = i:j;  extra = sum(n(r) - bg(r));
    if sum(occ(r)) >= 3 && mean(occ(r)) >= 0.8 && extra > best
        best = extra;  i1 = i;  j1 = j;
    end
    i = j + 1;
end
if best == 0, return; end

% 4. Final refinement with R, using only the bursts on those lines. Repeat,
%    because a better spacing also selects the bursts better.
lo = line(i1);  hi = line(j1);
near = @(D, off) y > lo - w & y < hi + w & abs(y - off - round((y - off)/D)*D) < w;
for pass = 1:6
    u   = near(D, off);
    ref = mean(y(u));
    D   = refine_peak(y(u) - ref, D, 0.5/(hi - lo));
    [R, zb] = circ_score(y(u) - ref, D);
    off = ref + angle(zb)/(2*pi)*D;
end
s.D        = D;
s.first    = f0 + off + round((line(i1) - off)/D)*D;
s.channels = j1 - i1 + 1;
s.R        = R;
s.used     = near(D, off);
s.bursts   = best;
end
