% Five hoppers at once, same data as demo_multi.m: pairs of bursts find the
% candidate spacings, and the circular score R refines them.
clear; close all; rng(5);
df  = [358 500 678 763 1000]*1e3;
f0  = [914.25 918.10 915.30 912.90 915.80]*1e6;
Nch = [8 3 20 40 80];
N   = [2000 2000 2800 3000 3000];
sigma = 10e3;
f = [];
for m = 1:5, f = [f; sim_hops(df(m), f0(m), Nch(m), N(m), 0.6, sigma)]; end

D  = 280e3 : sigma/5 : 1200e3;
P  = pair_score(f, D, sigma);
nu = 1/1.2e6 : 0.25/(max(f)-min(f)) : 1/280e3;
R  = circ_score(f - mean(f), 1./nu);
fprintf('strongest pair-score peaks (kHz): %s\n', sprintf('%.0f ', top_peaks(D, P, 7, 0.03)/1e3));

s = find_hoppers(f, 280e3, 1.2e6, sigma);
fprintf('   spacing kHz (true)     first channel MHz (true)   channels (true)      R\n');
for a = s
    [~, m] = min(abs(df - a.D));
    fprintf('%10.2f (%4.0f) %18.4f (%.4f) %11d (%d) %12.3f\n', a.D/1e3, df(m)/1e3, ...
        a.first/1e6, f0(m)/1e6, a.channels, Nch(m), a.R);
end

figure('Color','w','Position',[50 50 1200 1150]);
subplot(3,1,1); plot(1e-3./nu, R, 'LineWidth', 1.2); hold on; grid on
for m = 1:5, plot(df(m)/1e3*[1 1], [0 0.45], '--', 'Color', [.1 .6 .2], 'LineWidth', 1.3); end
xlim([280 1200]); ylim([0 0.45]); ylabel('R'); title('All bursts: the strongest peak is false');
xlabel('Candidate spacing (kHz)'); set(gca,'FontSize',15);
subplot(3,1,2); h1 = plot(D/1e3, P, 'LineWidth', 1.2); hold on; grid on
for m = 1:5, h2 = plot(df(m)/1e3*[1 1], [0 1.1*max(P)], '--', 'Color', [.1 .6 .2], 'LineWidth', 1.3); end
xlim([280 1200]); ylim([0 1.1*max(P)]); ylabel('Pair score');
title('Pairs of bursts: true spacings stand out'); legend([h1 h2], 'Score', 'True spacings');
xlabel('Candidate spacing (kHz)'); set(gca,'FontSize',15);
subplot(3,1,3);
[~, i] = min(abs([s.D] - 358e3));  a = s(i);
u   = abs(f - a.first - round((f - a.first)/a.D)*a.D) < 2.5*sigma & ...
      f > a.first - a.D/2 & f < a.first + (a.channels - 0.5)*a.D;
Dz  = linspace(335e3, 380e3, 1500);
plot(Dz/1e3, circ_score(f(u) - mean(f(u)), Dz), 'LineWidth', 2); hold on; grid on
plot(Dz/1e3, circ_score(f - mean(f), Dz), 'LineWidth', 1.2, 'Color', [.6 .6 .6]);
plot([358 358], [0 1.05], '--', 'Color', [.1 .6 .2], 'LineWidth', 1.3);
xlim([335 380]); ylim([0 1.05]); ylabel('R'); xlabel('Candidate spacing (kHz)');
title('Refining the 358 kHz candidate'); legend('Selected bursts','All bursts','True spacing','Location','east');
set(gca,'FontSize',15);
print('figures/hoppers.png','-dpng','-r130');
