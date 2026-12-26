function f = sim_hops(df, f0, Nch, N, pd, sigma)
% SIM_HOPS  Burst center frequencies of a random hopper, some bursts missed.
f = f0 + (randi(Nch, N, 1) - 1)*df;
f = f(rand(N,1) < pd);
f = f + sigma*randn(size(f));
end
