% Sub-harmonic check with stray detections: GCD against testing multiples.
% Each trial starts from a wrong pick at 1/2, 1/3 or 1/4 of the true spacing.
clear; rng(3);
df = 860e3; trials = 100;
fprintf('strays   GCD correct   multiples correct   (of %d)\n', trials);
for ns = [0 1 5 50 300]
    ok = [0 0];
    for k = 1:trials
        f = sim_hops(df, 914.25e6, 80, 1000, 0.35, 7e3);
        f = [f; 914.25e6 + 79*df*rand(ns,1)];
        y = f - mean(f);
        m = 1 + randi(3);
        D = refine_peak(y, df/m, 0.5/(max(y)-min(y)));
        ok(1) = ok(1) + (gcd_order(y, D) == m);
        [~, o] = promote_spacing(y, D, 1.2e6);
        ok(2) = ok(2) + (o == m);
    end
    fprintf('%5d %12d %18d\n', ns, ok);
end
