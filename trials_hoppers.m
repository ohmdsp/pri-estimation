function trials_hoppers(M, N, sigma_used, seeds)
% TRIALS_HOPPERS  Random tests of the plain sweep and the pair method.
%   M hoppers with random spacings (300 to 1100 kHz), 8 to 59 channels each and
%   N bursts each, 60% detected, 10 kHz frequency noise.
%   sigma_used is the noise level given to find_hoppers.
% Example: trials_hoppers(5, 2500, 10e3, 1:20)
hit = [0 0]; wrong = [0 0]; right = [0 0]; e = [];
for sd = seeds
    rng(sd);
    df = 0;
    while numel(df) < M || any(diff(log(sort(df))) < 0.05), df = 300e3 + 800e3*rand(1,M); end
    f = [];
    for m = 1:M
        Nch = min(7 + randi(52), floor(40e6/df(m)));
        f = [f; sim_hops(df(m), 900e6 + 15e6*rand, Nch, N, 0.6, 10e3)];
    end
    y   = f - mean(f);
    nu  = 1/1.2e6 : 0.25/(max(f)-min(f)) : 1/280e3;
    est = {top_peaks(1./nu, circ_score(y, 1./nu), M, 0.03)};   % told the number M
    s   = find_hoppers(f, 280e3, 1.2e6, sigma_used);           % not told
    est{2} = [s.D];
    for a = 1:2
        err = abs(bsxfun(@rdivide, est{a}(:), df) - 1);
        if isempty(err), err = ones(0, M); end
        ok = min([err; ones(1, M)], [], 1) < 0.005;
        bad = size(err, 1) - sum(ok);                          % false or repeated
        hit(a) = hit(a) + sum(ok);  wrong(a) = wrong(a) + bad;
        right(a) = right(a) + (all(ok) && bad == 0);
        if a == 2, b = min([err; ones(1, M)], [], 1); e = [e b(ok)]; end
    end
end
T = numel(seeds);
fprintf('%d hoppers, %d bursts each, sigma given %g kHz, %d runs\n', M, N, sigma_used/1e3, T);
fprintf('  plain sweep:  found %5.1f%%, false per run %.2f, fully correct %d\n', 100*hit(1)/(M*T), wrong(1)/T, right(1));
fprintf('  pairs then R: found %5.1f%%, false per run %.2f, fully correct %d, median error %.1f ppm\n', ...
    100*hit(2)/(M*T), wrong(2)/T, right(2), 1e6*median(e));
end
