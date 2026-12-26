% How the PRI estimate holds up as more pulses are missed.
clear; rng(4);
trials = 50;
fprintf('missed   mean pulses   correct PRI   rms error (ppm)\n');
for pd = [0.9 0.55 0.2 0.05]
    e = zeros(trials,1); n = e;
    for k = 1:trials
        T = (0.6 + 1.2*rand)*1e-3;
        t = sim_pulses(T, T*rand, 1000, pd, 8e-6);
        est = estimate_spacing(t, 0.5e-3, 2e-3);
        e(k) = 1e6*(est.D/T - 1); n(k) = numel(t);
    end
    ok = abs(e) < 100;
    fprintf('%5.0f%% %12.0f %9d/%d %14.2f\n', 100*(1-pd), mean(n), nnz(ok), trials, sqrt(mean(e(ok).^2)));
end
