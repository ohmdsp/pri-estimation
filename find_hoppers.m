function found = find_hoppers(f, Dmin, Dmax, sigma)
% FIND_HOPPERS  Channel spacings of several frequency hoppers mixed together.
%   f      burst center frequencies from all hoppers, in any order
%   sigma  standard deviation of the frequency measurements
% The number of hoppers is not needed. Pairs of bursts give the candidates, the
% circular score R refines them, and the best fit is removed before repeating.
% Assumes the hoppers have different spacings.
f     = f(:);
all_f = f;
N     = numel(f);
D     = Dmin : sigma/5 : Dmax;
found = struct('D', {}, 'first', {}, 'channels', {}, 'R', {}, 'used', {}, 'bursts', {});
while numel(f) > 50 && numel(found) < 12
    best = [];
    for D0 = top_peaks(D, pair_score(f, D, sigma), 10, 0.03)
        s = fit_hopper(f, D0, sigma);
        if ~isempty(s) && (isempty(best) || s.bursts > best.bursts), best = s; end
    end
    if isempty(best) || best.bursts < 0.03*N, break; end
    found(end+1) = best;
    f = f(~best.used);
end

% Removing one hopper leaves holes in the others. Refit each on all the bursts
% and keep the fit that explains more, then drop repeats of the same spacing.
keep = true(1, numel(found));
for i = 1:numel(found)
    s = fit_hopper(all_f, found(i).D, sigma);
    if ~isempty(s) && abs(s.D/found(i).D - 1) < 0.01 && s.bursts > found(i).bursts
        found(i) = s;
    end
    if any(abs([found(keep(1:i-1)).D]/found(i).D - 1) < 0.005), keep(i) = false; end
end
found = found(keep);
end
