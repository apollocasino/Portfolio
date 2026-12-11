---
layout: project
title: "Rocket Airbrakes: System Dynamics and Feedback Control"
description: "MAE 3260 final group work on coast-phase modeling, linearization, actuator response and feedback control."
technologies:
  - MATLAB
  - Simulink
  - System Dynamics
  - Control Systems
featured: true
image: /assets/img/rocket-airbrakes/cover-split.svg
imagealt: "Cornell Rocketry airbrakes CAD: full deployed assembly on the left and mechanism close-up on the right"
permalink: /projects/rocket-airbrakes/
---

*Cover renderings: Cornell Rocketry Team. Left: full airbrake assembly. Right: detailed mechanism view. Mechanical assembly design credited to the team.*

**By:** Apollo Casino  
**Collaborators:** Jamie Dalvito and Rory Grant  
**Course:** MAE 3260 — System Dynamics, Cornell University  
**Semester:** Fall 2026

## Project overview

Original group report title: *Brake It Till You Make It: Feedback Control of Rocket Airbrakes for Apogee Targeting.*

**Topic of interest:** Active airbrake control of a high-power rocket during coast.

This portfolio entry documents my individual work on linearization and actuator modeling, with the other team members’ analyses included for context. The original group report is retained without changes.

{% assign report = site.static_files | where: "path", "/assets/img/rocket-airbrakes/final-group-report.pdf" | first %}
{% if report %}
[Download the original final group report (PDF)]({{ '/assets/img/rocket-airbrakes/final-group-report.pdf' | relative_url }})
{% else %}
*Original final group report PDF pending asset upload.*
{% endif %}

## Team contributions

**Table 1. Individual responsibilities (from the group report, p. 1)**

| Student | Responsibility |
| --- | --- |
| Jamie Dalvito | Nonlinear coast model, parameter estimation, open-loop simulation and fixed-brake baseline |
| **Apollo Casino** | **Linearization, transfer functions, first-order actuator modeling, state-space representation, block diagram, step response and Bode plot** |
| Rory Grant | Feedback control design and evaluation, command following and disturbance response |

## MAE 3260 concepts demonstrated

Ordinary differential equations; nonlinear modeling; local linearization; transfer functions; state-space representation; block diagrams; step and frequency response; open-loop and feedback control.

## Nonlinear coast modeling and open-loop results — Jamie Dalvito

The original report describes a nonlinear coast-phase model and compares simulated trajectories with fixed airbrake settings. The open-loop study uses a 10,000 ft target. The equations and figures below are reproduced from the group report.

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/equations-01-03.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/equations-01-03.png' | relative_url }}" alt="Equations (1)–(3). Coast-phase governing equations and drag model (report p. 2)." style="max-width:100%;height:auto;">
  <figcaption>Equations (1)–(3). Coast-phase governing equations and drag model (report p. 2).</figcaption>
</figure>
{% else %}
<p><em>Equations (1)–(3). Coast-phase governing equations and drag model (report p. 2). — original image pending upload.</em></p>
{% endif %}

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/equation-04.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/equation-04.png' | relative_url }}" alt="Equation (4). Reduced near-vertical coast model (report p. 2)." style="max-width:100%;height:auto;">
  <figcaption>Equation (4). Reduced near-vertical coast model (report p. 2).</figcaption>
</figure>
{% else %}
<p><em>Equation (4). Reduced near-vertical coast model (report p. 2). — original image pending upload.</em></p>
{% endif %}


**Table 2. Nonlinear model parameters as reported (pp. 2–3)**

| Parameter | Reported value | Source stated in report |
| --- | --- | --- |
| Burnout mass | 54 kg | Team data |
| Apogee without airbrakes | 11,500 ft | Jamie Dalvito OpenRocket model; Dalvito FDR 12/6 |
| Initial drag coefficient, increment, exponent | 0.53, 1.06, 1.5 | ANSYS Fluent CFD simulation |
| Body diameter | 6 in | Team data |
| Burnout state | 900 m AGL, 252.4 m/s (Mach 0.72), 5° tilt | Team data |
| Launch site | 875 m MSL, 35 °C | Midland, TX launch conditions |

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-01.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-01.png' | relative_url }}" alt="Figure 1. Simulated altitude (a) and vertical velocity (b) for fixed brake openings (report p. 3)." style="max-width:100%;height:auto;">
  <figcaption>Figure 1. Simulated altitude (a) and vertical velocity (b) for fixed brake openings (report p. 3).</figcaption>
</figure>
{% else %}
<p><em>Figure 1. Simulated altitude (a) and vertical velocity (b) for fixed brake openings (report p. 3). — original image pending upload.</em></p>
{% endif %}

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-02.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-02.png' | relative_url }}" alt="Figure 2. Apogee versus fixed opening (a) and Monte Carlo apogee distributions (b) (report p. 4)." style="max-width:100%;height:auto;">
  <figcaption>Figure 2. Apogee versus fixed opening (a) and Monte Carlo apogee distributions (b) (report p. 4).</figcaption>
</figure>
{% else %}
<p><em>Figure 2. Apogee versus fixed opening (a) and Monte Carlo apogee distributions (b) (report p. 4). — original image pending upload.</em></p>
{% endif %}


## My contribution — Linearization and actuator modeling

*Apollo Casino; original report pp. 5–8.*

### Local response to airbrake opening

The original analysis uses a local linear approximation of the coast-phase velocity model. It represents deviations from a nominal trajectory using a transfer function, with the sign of the gain reflecting the opposing effect of drag on upward velocity.

### Actuator dynamics and state-space representation

The original analysis connects commanded motor shaft position to the actual shaft position using a first-order actuator approximation, then relates the actuator motion to the plant. The report also gives a state-space representation of the combined model.

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-03.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-03.png' | relative_url }}" alt="Figure 3. Original actuator, linkage and plant block diagram (report p. 6)." style="max-width:100%;height:auto;">
  <figcaption>Figure 3. Original actuator, linkage and plant block diagram (report p. 6).</figcaption>
</figure>
{% else %}
<p><em>Figure 3. Original actuator, linkage and plant block diagram (report p. 6). — original image pending upload.</em></p>
{% endif %}


### Actuator step and frequency responses

The original report presents normalized frequency and time responses to illustrate first-order actuator behavior while keeping the actuator time constant symbolic. The report identifies experimental determination of the actuator time constant and linkage gain as remaining work.

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-04.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-04.png' | relative_url }}" alt="Figure 4. First-order actuator Bode plot with normalized frequency (report p. 7)." style="max-width:100%;height:auto;">
  <figcaption>Figure 4. First-order actuator Bode plot with normalized frequency (report p. 7).</figcaption>
</figure>
{% else %}
<p><em>Figure 4. First-order actuator Bode plot with normalized frequency (report p. 7). — original image pending upload.</em></p>
{% endif %}

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-05.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-05.png' | relative_url }}" alt="Figure 5. First-order actuator step response with normalized time (report p. 7)." style="max-width:100%;height:auto;">
  <figcaption>Figure 5. First-order actuator step response with normalized time (report p. 7).</figcaption>
</figure>
{% else %}
<p><em>Figure 5. First-order actuator step response with normalized time (report p. 7). — original image pending upload.</em></p>
{% endif %}


## Feedback control design and evaluation — Rory Grant

*Original report pp. 8–13.*

The feedback section documents a PI controller evaluation, including local command following and nonlinear simulation comparisons. Unlike the earlier open-loop section, this section explicitly uses an 11,500 ft reference target. The results are simulations rather than measured flight performance.

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-06.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-06.png' | relative_url }}" alt="Figure 6. Local PI command-following test: velocity deviation and commanded versus actual deployment (report p. 9)." style="max-width:100%;height:auto;">
  <figcaption>Figure 6. Local PI command-following test: velocity deviation and commanded versus actual deployment (report p. 9).</figcaption>
</figure>
{% else %}
<p><em>Figure 6. Local PI command-following test: velocity deviation and commanded versus actual deployment (report p. 9). — original image pending upload.</em></p>
{% endif %}

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-07.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-07.png' | relative_url }}" alt="Figure 7. Reference and actual vertical velocity histories for the four simulated flight conditions (report p. 10)." style="max-width:100%;height:auto;">
  <figcaption>Figure 7. Reference and actual vertical velocity histories for the four simulated flight conditions (report p. 10).</figcaption>
</figure>
{% else %}
<p><em>Figure 7. Reference and actual vertical velocity histories for the four simulated flight conditions (report p. 10). — original image pending upload.</em></p>
{% endif %}

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-08.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-08.png' | relative_url }}" alt="Figure 8. Commanded and actual deployment histories for the four simulated flight conditions (report p. 11)." style="max-width:100%;height:auto;">
  <figcaption>Figure 8. Commanded and actual deployment histories for the four simulated flight conditions (report p. 11).</figcaption>
</figure>
{% else %}
<p><em>Figure 8. Commanded and actual deployment histories for the four simulated flight conditions (report p. 11). — original image pending upload.</em></p>
{% endif %}

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-09.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-09.png' | relative_url }}" alt="Figure 9. Open-loop and PI apogee error comparison, using the 11,500 ft reference target (report p. 12)." style="max-width:100%;height:auto;">
  <figcaption>Figure 9. Open-loop and PI apogee error comparison, using the 11,500 ft reference target (report p. 12).</figcaption>
</figure>
{% else %}
<p><em>Figure 9. Open-loop and PI apogee error comparison, using the 11,500 ft reference target (report p. 12). — original image pending upload.</em></p>
{% endif %}


**Table 3. Reported open-loop and PI simulation results (p. 12; 11,500 ft reference target)**

| Flight condition | Open-loop apogee (ft) | PI apogee (ft) | Open-loop error (ft) | PI error (ft) |
| --- | ---: | ---: | ---: | ---: |
| Nominal | 11,500.00 | 11,500.00 | Approximately 0 | Approximately 0 |
| Burnout speed −5% | 10,796.48 | 10,796.48 | −703.52 | −703.52 |
| Burnout speed +5% | 12,218.40 | 11,498.12 | +718.40 | −1.88 |
| Headwind pulse | 11,497.93 | 11,497.93 | −2.07 | −2.07 |

{% assign graphic = site.static_files | where: "path", "/assets/img/rocket-airbrakes/figure-10.png" | first %}
{% if graphic %}
<figure style="margin: 1.5rem 0;">
  <img src="{{ '/assets/img/rocket-airbrakes/figure-10.png' | relative_url }}" alt="Figure 10. Open-loop and PI-controlled altitude histories for the four simulated flight conditions (report p. 13)." style="max-width:100%;height:auto;">
  <figcaption>Figure 10. Open-loop and PI-controlled altitude histories for the four simulated flight conditions (report p. 13).</figcaption>
</figure>
{% else %}
<p><em>Figure 10. Open-loop and PI-controlled altitude histories for the four simulated flight conditions (report p. 13). — original image pending upload.</em></p>
{% endif %}


## Results and limitations

The report presents an open-loop baseline and a separate feedback-control simulation study. The actuator response plots are normalized; the actuator time constant used in the feedback simulation was not experimentally measured. The group report does not establish actual flight performance.

**Report consistency note:** The open-loop analysis uses a 10,000 ft target, whereas the feedback evaluation uses 11,500 ft. Also, the open-loop narrative reports 19.5% within ±100 ft, whereas the legend of Figure 2 reports 20.8%. These differences are preserved, not silently reconciled. The two studies are not a direct like-for-like comparison.

## Source

Dalvito, J., Casino, A., and Grant, R., *Brake It Till You Make It: Feedback Control of Rocket Airbrakes for Apogee Targeting*, MAE 3260 final group report, Cornell University, Fall 2026. Figures, tables and original equations reproduced from the supplied group report.
