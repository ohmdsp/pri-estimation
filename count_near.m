function n = count_near(h, q, x, w)
% COUNT_NEAR  Number of values within w of each x, from histogram h (bin size q,
% first bin centered at 0).
c  = [0; cumsum(h(:))];
N  = numel(h);
hi = min(max(round((x + w)/q) + 1, 0), N);
lo = min(max(round((x - w)/q), 0), N);
n  = reshape(c(hi + 1) - c(lo + 1), size(x));
end
