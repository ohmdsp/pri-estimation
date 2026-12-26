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

Run any demo from this folder, for example `octave --no-gui demo_pri.m`. Plots are
saved in `figures/`.

## Limits

- The PRI must be constant. Staggered or jittered PRI patterns are not handled.
- `estimate_spacing` assumes one emitter. With several, sub-harmonics from
  different emitters can overlap and form the strongest peak. `demo_multi.m`
  shows this. It does not solve it.
