function [D, R] = refine_peak(x, D0, half_width)
% REFINE_PEAK  Fine search for the peak of R near D0.
% half_width is in units of 1/D (Hz for arrival times).
for pass = 1:2
    nu = linspace(1/D0 - half_width, 1/D0 + half_width, 201);
    [R, i] = max(circ_score(x, 1./nu));
    D0 = 1/nu(i);
    half_width = half_width/50;
end
D = D0;
end
