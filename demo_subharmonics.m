% One hopper: channel spacing sweep, and what sub-harmonics look like on the
% unit circle.
clear; close all; rng(2);
df = 860e3; f0 = 914.25e6; sigma = 7e3;
f   = sim_hops(df, f0, 80, 4000, 0.35, sigma);
est = estimate_spacing(f, 100e3, 1.2e6);
e   = (est.anchor - f0)/df;
fprintf('bursts   %d of 4000\n', numel(f));
fprintf('spacing  %.3f kHz (true %.3f)\n', est.D/1e3, df/1e3);
fprintf('channel line near band center: error %+.3f kHz\n', (e-round(e))*df/1e3);
fprintf('R        %.4f\n', est.R);

figure('Color','w','Position',[50 50 1200 480]);
plot(est.gridD/1e3, est.gridR, 'LineWidth', 1.3); grid on; hold on
names = {'true','1/2','1/3','1/4'};
for m = 1:4
    text(df/m/1e3, circ_score(f-mean(f), df/m)+0.045, names{m}, ...
        'HorizontalAlignment','center','FontSize',14);
end
xlabel('Candidate spacing (kHz)'); ylabel('R'); xlim([100 1200]); ylim([0 1.12]);
title('Channel spacing sweep, true spacing 860 kHz'); set(gca,'FontSize',15);
print('figures/spacing_sweep.png','-dpng','-r130');

% Offset is put at a fixed angle on the true circle so the rotation shows
y = f - f0 + 0.07*df;
c = [df./(1:7), 1.314*df];
th = linspace(0, 2*pi, 400);
figure('Color','w','Position',[50 50 1400 760]);
for i = 1:8
    [R, zb] = circ_score(y, c(i));
    z = exp(2j*pi*y/c(i));
    subplot(2,4,i); hold on
    plot(cos(th), sin(th), 'Color', [.6 .6 .6]);
    plot(real(z), imag(z), '.', 'MarkerSize', 9, 'Color', [0 .45 .74]);
    plot([0 real(zb)], [0 imag(zb)], 'Color', [.85 .2 .1], 'LineWidth', 3);
    axis equal; axis([-1.15 1.15 -1.15 1.15]); axis off
    if i == 1, s = 'True spacing';
    elseif i < 8, s = sprintf('True spacing / %d', i);
    else, s = 'Wrong spacing'; end
    title({s, sprintf('%.0f kHz, R = %.2f', c(i)/1e3, R)}, 'FontSize', 15);
end
print('figures/unit_circles.png','-dpng','-r130');
