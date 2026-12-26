function [D, order] = promote_spacing(y, D, Dmax, mmax)
% PROMOTE_SPACING  Undo a sub-harmonic pick by testing whole multiples of D.
% If the true spacing is m*D, then R(m*D) is as high as R(D) or higher.
% If D is already the true spacing, R(m*D) is near zero.
if nargin < 4, mmax = 8; end
res   = 1/(max(y) - min(y));
R0    = circ_score(y, D);
D0    = D;
order = 1;
for m = mmax:-1:2
    if m*D0 > Dmax, continue; end
    [Dm, Rm] = refine_peak(y, m*D0, res/2);
    if Rm > 0.9*R0
        D = Dm; order = m; return
    end
end
end
