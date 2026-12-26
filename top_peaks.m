function Dp = top_peaks(D, v, n, sep)
% TOP_PEAKS  Locations of the n highest peaks, at least a fraction sep apart.
pk = find(v(2:end-1) > v(1:end-2) & v(2:end-1) >= v(3:end)) + 1;
[~, o] = sort(v(pk), 'descend');
Dp = [];
for i = pk(o)
    if all(abs(Dp - D(i)) > sep*D(i)), Dp(end+1) = D(i); end
    if numel(Dp) == n, break; end
end
end
