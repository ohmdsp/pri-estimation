% Five hoppers at once: the sweep shows real spacings and false ones.
clear; close all; rng(5);
df  = [358 500 678 763 1000]*1e3;
f0  = [914.25 918.10 915.30 912.90 915.80]*1e6;
Nch = [8 3 20 40 80];
N   = [2000 2000 2800 3000 3000];
f = []; id = [];
for m = 1:5
    fm = sim_hops(df(m), f0(m), Nch(m), N(m), 0.6, 10e3);
    f = [f; fm]; id = [id; m*ones(size(fm))];
end
y = f - mean(f);
D = 1./(1/1.2e6 : 0.25/(max(f)-min(f)) : 1/280e3);
R = circ_score(y, D);

% strongest separate peaks
pk = find(R(2:end-1) > R(1:end-2) & R(2:end-1) >= R(3:end)) + 1;
[~, o] = sort(R(pk), 'descend'); pk = pk(o); keep = [];
for i = pk(:).'
    if all(abs(D(keep) - D(i)) > 0.05*D(i)), keep(end+1) = i; end
end
fprintf('strongest peaks\n');
for i = keep(1:7), fprintf('  %7.1f kHz   R = %.3f\n', D(i)/1e3, R(i)); end
fprintf('R at each true spacing (all bursts / that emitter alone)\n');
for m = 1:5
    fprintf('  %7.1f kHz   %.3f / %.3f   share of bursts %.2f\n', df(m)/1e3, ...
        circ_score(y, df(m)), circ_score(y(id==m), df(m)), mean(id==m));
end
w = D > 300e3 & D < 350e3;
[~, i] = max(circ_score(y(id==5), D(w))); Dw = D(w);
fprintf('1000 kHz emitter alone peaks at %.1f kHz in the 300-350 kHz range\n', Dw(i)/1e3);
g = [gcd_order(y, 1000e3/3), gcd_order(y(id==5), 1000e3/3)];
fprintf('GCD at 333.3 kHz: %d with all emitters, %d with the 1000 kHz emitter alone\n', g);

figure('Color','w','Position',[50 50 1200 520]);
plot(D/1e3, R, 'LineWidth', 1.2); grid on; hold on
for m = 1:5
    h = plot(df(m)/1e3*[1 1], [0 0.45], '--', 'Color', [.1 .6 .2], 'LineWidth', 1.4);
end
i = keep(1); h2 = plot(D(i)/1e3, R(i), 'o', 'Color', [.85 .2 .1], 'MarkerSize', 12, 'LineWidth', 2.5);
legend([h h2], 'True spacings', 'Strongest peak (false)', 'Location', 'northeast');
xlabel('Candidate spacing (kHz)'); ylabel('R'); ylim([0 0.45]); xlim([280 1200]);
title('Five hoppers in one sweep'); set(gca,'FontSize',15);
print('figures/multi_sweep.png','-dpng','-r130');
