# PRI and channel spacing estimation

MATLAB/Octave code that estimates the pulse repetition interval (PRI) of a pulse
train, or the channel spacing of a frequency hopper, when many detections are
missing. All data is simulated. No toolboxes are needed.

The paper with the theory and results is
[Estimation of PRI and Channel Spacing in Frequency Hopping Spread Spectrum Signals](Estimation_of_PRI_and_Channel_Spacing_in_Frequency_Hopping_Spread_Spectrum_Signals.pdf).

For each candidate spacing `D`, the code computes `R = |mean(exp(j*2*pi*x/D))|`
and looks for the peak. Missing detections do not lower the peak.

| File | What it does |
| --- | --- |
| `estimate_spacing.m` | Coarse sweep, fine search and sub-harmonic check for one emitter |
| `circ_score.m` | The score R |
| `refine_peak.m` | Fine search around a peak |
| `promote_spacing.m` | Sub-harmonic check that tests whole multiples |
| `gcd_order.m` | Sub-harmonic check using the GCD of hop indices |
| `sim_pulses.m`, `sim_hops.m` | Simulated data |
| `demo_pri.m` | PRI with 45% of pulses missing |
| `demo_subharmonics.m` | Channel spacing sweep and unit-circle plots |
| `demo_strays.m` | The two sub-harmonic checks with stray detections |
| `demo_reliability.m` | PRI error as more pulses are missed |
| `demo_multi.m` | Five hoppers at once, including the false peaks |
| `find_hoppers.m` | Finds the channel spacings of several hoppers, without knowing how many |
| `pair_score.m` | Finds candidate spacings from pairs of bursts (PRI transform) |
| `fit_hopper.m` | Refines a candidate with R and checks that its channels are occupied |
| `count_near.m`, `top_peaks.m` | Helper functions |
| `demo_hoppers.m` | `find_hoppers` on the same five hoppers as `demo_multi.m` |
| `trials_hoppers.m` | Random tests, for example `trials_hoppers(5, 2500, 10e3, 201:250)` |

Run any demo from this folder, for example `octave --no-gui demo_pri.m`. Plots are
saved in `figures/`.

## Limits

- The PRI must be constant. Staggered or jittered PRI patterns are not handled.
- `estimate_spacing` assumes one emitter. With several, sub-harmonics from
  different emitters can overlap and form the strongest peak, as `demo_multi.m`
  shows. Use `find_hoppers` instead.
- `find_hoppers` needs a rough value for the frequency measurement noise. It
  assumes the hoppers have different spacings, and it is less reliable when each
  channel is visited only a few times.
- `find_hoppers` is for channel spacing. It has not been tested on arrival times.

## Background

The score R was proposed for period estimation by Fogel and Gavish (ICASSP 1988).
The pair score is the PRI transform of Nishiguchi and Kobayashi (IEEE Trans. AES,
2000), applied here to burst frequencies. The paper has the full references.

## License and credit

The code is free to use under the [MIT License](LICENSE). Keep the copyright
notice if you copy or adapt it. The license covers the code. The paper is
copyright David Ohm.

If this work helps with a paper, report or product, please cite it:

> D. Ohm, "Estimation of PRI and Channel Spacing in Frequency Hopping Spread
> Spectrum Signals," 2026. https://github.com/ohmdsp/pri-estimation
