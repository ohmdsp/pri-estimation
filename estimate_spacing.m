function est = estimate_spacing(x, Dmin, Dmax)
% ESTIMATE_SPACING  Grid spacing of noisy, incomplete data (one emitter).
%   x is a list of pulse arrival times (gives the PRI) or burst center
%   frequencies (gives the channel spacing).
%   est.D       spacing
%   est.anchor  position of the grid line nearest the middle of the data
%   est.R       concentration at est.D
%   est.order   multiple applied by the sub-harmonic check (1 = none)
%   est.gridD, est.gridR   the coarse sweep, for plotting
x    = x(:);
ref  = mean(x);          % work relative to the data, not to 0
y    = x - ref;
res  = 1/(max(x) - min(x));              % peak width in 1/D
nu   = 1/Dmax : res/4 : 1/Dmin;          % uniform in 1/D, 4 points per width
est.gridD = 1./nu;
est.gridR = circ_score(y, est.gridD);
[~, i]    = max(est.gridR);
D         = refine_peak(y, est.gridD(i), res/2);
[D, est.order] = promote_spacing(y, D, Dmax);
[est.R, zbar]  = circ_score(y, D);
est.D      = D;
est.anchor = ref + angle(zbar)/(2*pi)*D;
end
