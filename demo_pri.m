% One emitter: PRI from arrival times with 45% of the pulses missing.
clear; close all; rng(1);
T = 1.270e-3; phi = 0.42e-3; sigma = 8e-6;
t   = sim_pulses(T, phi, 4000, 0.55, sigma);
est = estimate_spacing(t, 0.5e-3, 2.0e-3);
phi_hat = mod(est.anchor, est.D);
fprintf('pulses   %d of 4000\n', numel(t));
fprintf('PRI      %.7f ms (true %.7f), error %+.4f ppm\n', 1e3*est.D, 1e3*T, 1e6*(est.D/T-1));
fprintf('phase    %.2f us (true %.2f)\n', 1e6*phi_hat, 1e6*phi);
fprintf('R        %.4f (theory %.4f)\n', est.R, exp(-2*pi^2*sigma^2/T^2));

y = t - mean(t);
Df = T + linspace(-1.5e-6, 1.5e-6, 1201);
figure('Color','w','Position',[50 50 1200 800]);
subplot(2,1,1); plot(1e3*est.gridD, est.gridR, 'LineWidth', 1.2); grid on
xlabel('Candidate PRI (ms)'); ylabel('R'); ylim([0 1.05]); xlim([0.5 2]);
title('Coarse sweep'); set(gca,'FontSize',15);
subplot(2,1,2); plot(1e6*(Df-T), circ_score(y, Df), 'LineWidth', 1.6); grid on; hold on
plot([0 0], [0 1.05], 'r--', 'LineWidth', 1.4);
xlabel('Candidate PRI minus true PRI (\mus)'); ylabel('R'); ylim([0 1.05]);
title('Fine sweep around the peak'); legend('R','True PRI'); set(gca,'FontSize',15);
print('figures/pri_sweep.png','-dpng','-r130');
