function t = sim_pulses(T, phi, N, pd, sigma)
% SIM_PULSES  Arrival times with missed pulses and Gaussian timing jitter.
t = phi + (0:N-1).'*T;
t = t(rand(N,1) < pd);
t = sort(t + sigma*randn(size(t)));
end
