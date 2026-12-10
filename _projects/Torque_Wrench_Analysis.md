---
layout: project
title: Torque Wrench Design and Optimization
description: "Redesign of a 600 in•lbf torque wrench using MATLAB, SolidWorks, Granta EduPack and ANSYS finite element analysis."
technologies:
  - ANSYS
  - MATLAB
  - SolidWorks
  - Granta EduPack
featured: true
image: /assets/img/torque-wrench/figure-16.png
imagealt: "ANSYS total deformation contour of the redesigned torque wrench, maximum displacement 1.1189 in"
permalink: /projects/torque-wrench-analysis/
---

Name: Apollo Casino

Collaborators: Rory Grant

## Introduction: Objectives and Constraints

As part of the final design project for MAE 3270: Mechanics of Engineering Materials, I was tasked with redesigning a 600 in•lbf torque wrench with a ⅜-in drive. The provided baseline design did not satisfy all design requirements. The goal of this project was to analyze the baseline design, identify its shortcomings, and develop and evaluate an improved torque wrench. Another objective was to increase the sensitivity of the wrench by increasing its elastic deflection at the rated torque of 600 in•lbf while maintaining structural safety. The design specifications are as follows:

**Table 1. Torque wrench design objectives and constraints**

| Design requirement | Specification |
| --- | --- |
| Rated Torque | 600 in•lbf |
| Square Drive Size | 3/8 in |
| Minimum Deflection at Loading Point | 1 in |
| Static Factor of Safety | ≥ 2.0 |
| Fracture Factor of Safety | ≥ 2.0 |
| Fatigue Factor of Safety | ≥ 1.5 |
| Required Fatigue Life | 100,000 cycles |
| Fatigue Loading | Fully reversed loading, ±600 in•lbf |
| Assumed Crack Depth | 0.04 in |

In addition to these requirements, the redesign considers cost, weight, machinability, corrosion resistance, and environmental impacts.

### Engineering Approach

The redesign process began with an analytical evaluation of the baseline design using MATLAB to facilitate future iterations. Using the script, given dimensions, and load case, I evaluated bending stress, torsional stress, elastic deformation, fracture resistance, and fatigue failure in the drive nib and handle. The same process was repeated for the redesign. Using Granta EduPack and the MATLAB script, I iterated through geometry and material choices until the design satisfied all analytical design requirements.

After obtaining the analytical results, I modeled both designs in SolidWorks. The baseline torque wrench was modeled as a rectangular prism with a drive nib at one end, according to the given dimensions. No additional features were added to the baseline design, as specified in the assignment. Both CAD models were imported into ANSYS Mechanical for static structural finite element analysis to assess the analytical predictions and identify critical stress locations.

## Baseline Design

### Analytical and FEM Results

#### Analytical Model

The baseline design was provided by Professor Alan T. Zehnder as the starting point for this project [3]. The design specified a torque wrench made of M42 steel with the dimensions and material properties listed below. The yield strength was obtained separately from Granta EduPack [2]; the specific heat-treatment condition was not recorded.

**Table 2. Baseline wrench dimensions and M42 steel properties**

| Dimension / Property | Value |
| --- | --- |
| Effective length: Distance from drive tip to applied load | 16 in |
| Handle width | 0.45 in |
| Handle thickness | 0.50 in |
| Drive nib length | 0.50 in |
| Drive nib width | 3/8 in |
| Young’s modulus | 32 • 10^6 psi |
| Poisson’s ratio | 0.29 |
| Yield strength | 89.9 • 10^3 psi |
| Ultimate tensile strength | 370 • 10^3 psi |
| Fracture toughness | 15 • 10^3 psi√in |
| Fatigue strength at 100,000 cycles, R = −1 | 150 • 10^3 psi |
| Density | 0.29 lb/in³ |
| Gravimetric cost | $6/lb |
| Material type | Brittle |
| Recyclable | Yes |
| Freshwater corrosion resistance | Acceptable |
| Machinability | Average |

In the analytical model, the torque wrench was divided into two components: the handle and the drive nib. The handle was treated as a cantilever beam with a point force of 37.5 lbf applied at its end, generating a torque of 600 in•lbf over the 16-in effective lever arm. The drive nib was modeled as a solid shaft with a square cross section subjected to pure torsion of 600 in•lbf. The model assumed a homogeneous, isotropic, linearly elastic material, uniform cross-sectional geometry, ideal fixed boundary conditions, and fully reversed fatigue loading with zero mean stress.

The following governing equations were implemented in MATLAB to calculate deflection and factors of safety (FoS).

**Table 3. Governing equations used in the analytical model**

| Parameter | Governing Equation |
| --- | --- |
| Applied force | P = T/L |
| Area moment of inertia | I = bh^3/12 |
| Maximum handle bending stress | σ = Mc/I, M = T, c = h/2 |
| Load point deflection | δ = PL^3/(3EI) |
| Square drive torsional shear stress | τ = T/(0.208w^3) |
| Drive maximum principal stress (pure torsion) | σ₁ = τ |
| Drive von Mises equivalent stress | σᵥₘ = √3 τ |
| Static FoS (baseline brittle criterion) | X₀ = Sᵤₜ/σ₁ |
| Mode I stress intensity factor | Kᵢ = Fg σ√(πa) |
| Fracture FoS | Xₖ = Kᵢc/Kᵢ |
| Fatigue FoS | Xₛ = 1/(σₐ/Sf + σₘ/Sᵤₜ), σₘ = 0 |
| Torque wrench sensitivity | S = δ/T |

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-01.jpg' | relative_url }}" alt="Baseline torque wrench geometry" loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 1. Baseline torque wrench geometry**

The analytical results showed that the baseline design failed three of the seven evaluated design checks. The MATLAB results are summarized below.

**Table 4. Baseline analytical results (MATLAB)**

| Analytical Result | Value |
| --- | --- |
| Applied force | 37.500 lbf |
| Maximum bending moment | 600 in•lbf |
| Area moment of inertia (handle) | 0.003797 in⁴ |
| Maximum handle bending stress | 35560 psi |
| Maximum drive nib shear stress | 54700 psi |
| Maximum tensile principal stress (drive nib) | 54700 psi |
| Maximum von Mises stress (drive nib) | 94740 psi |
| Load point deflection | 0.4214 in |
| Torque wrench sensitivity | 0.000702 in/(in•lbf) |

**Table 5. Baseline analytical design requirement and factor-of-safety checks**

| Requirement | Actual | Required | Status |
| --- | --- | --- | --- |
| Load point deflection | 0.421 in | 1.000 in | FAILED |
| Handle static FoS | 10.406 | 2.000 | PASSED |
| Drive static FoS | 6.764 | 2.000 | PASSED |
| Handle fracture FoS | 1.138 | 2.000 | FAILED |
| Drive fracture FoS | 0.691 | 2.000 | FAILED |
| Handle fatigue FoS | 4.219 | 1.500 | PASSED |
| Drive fatigue FoS | 1.583 | 1.500 | PASSED |

The baseline design passes the static FoS checks under the assumed brittle failure criterion, despite the maximum von Mises stress of 94.74 ksi exceeding the listed yield strength of 89.9 ksi. Because M42 steel was modeled as a brittle material, the static failure assessment used the maximum principal stress criterion rather than the von Mises yield criterion. The alternative yield check would not pass using the listed yield strength. Since the heat-treatment condition of the Granta yield strength was not recorded, its applicability to the baseline material is uncertain.

These analytical results indicate considerable room for improvement in deflection and fracture resistance, particularly in the drive nib. This motivated me to look for a material with higher fracture toughness and a lower Young’s modulus. It also motivated me to increase the effective lever arm to achieve greater deflection and reduce the required input force.

#### Finite Element Analysis

The baseline torque wrench CAD model was imported into ANSYS Mechanical for a static structural analysis. The upper 0.4 in of the drive nib was constrained using fixed supports on all four sides. A transverse load of 37.50 lbf was applied to the torque wrench handle at an effective lever arm of 16 in, creating a torque of 600 in•lbf at the drive nib. Additional mesh refinement was applied to the drive nib and the surrounding wrench handle.

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-02.png' | relative_url }}" alt="Baseline transverse force of 37.50 lbf applied at the handle end (ANSYS)." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 2. Baseline transverse force of 37.50 lbf applied at the handle end (ANSYS).**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-03.png' | relative_url }}" alt="Baseline fixed support applied to the upper 0.4 in of the drive nib (ANSYS)." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 3. Baseline fixed support applied to the upper 0.4 in of the drive nib (ANSYS).**

**Table 6. Baseline finite element analysis results**

| FEM Result | Minimum | Maximum |
| --- | --- | --- |
| Maximum principal stress (ksi) | −31.032 | 215.10 |
| Equivalent (von Mises) stress (ksi) | ≈ 0 | 213.23 |
| Total deformation (in) | 0 | 0.46674 |

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-04.png' | relative_url }}" alt="Baseline equivalent (von Mises) stress contour (ANSYS)" loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 4. Baseline equivalent (von Mises) stress contour (ANSYS)**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-05.png' | relative_url }}" alt="Baseline maximum principal stress contour (ANSYS)" loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 5. Baseline maximum principal stress contour (ANSYS)**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-06.png' | relative_url }}" alt="Baseline total deformation contour (ANSYS)" loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 6. Baseline total deformation contour (ANSYS)**

**Table 7. Comparison of baseline analytical and FEM results**

| Parameter | MATLAB | ANSYS | Difference (%) |
| --- | --- | --- | --- |
| Maximum principal stress (ksi) | 54.70 | 215.10 | 293.24% |
| Load point deflection (in) | 0.4214 | 0.46674 | 10.76% |
| Maximum equivalent stress (ksi) | 94.74 | 213.23 | 125.07% |

### Model Validation and Discussion

#### Stress Comparison

There are substantial differences between the stresses calculated in MATLAB and the ANSYS results: 293.24% for maximum principal stress and 125.07% for maximum equivalent stress. Both peak stresses occur along the edge of the fixed support, which constrains the upper 0.4 in of the drive nib. This location helps explain the large differences.

The MATLAB solution calculates torsional and bending stresses separately and does not account for localized stress concentrations caused by sharp geometric transitions. The ANSYS results show both maximum equivalent and maximum principal stresses occurring along the edge of the fixed support. The abrupt change in boundary conditions may also introduce a stress singularity. A mesh convergence study would be necessary to determine whether the peak stresses converge to finite values.

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-07.png' | relative_url }}" alt="Baseline equivalent (von Mises) stress near the fixed support" loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 7. Baseline equivalent (von Mises) stress near the fixed support**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-08.png' | relative_url }}" alt="Baseline maximum principal stress near the fixed support" loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 8. Baseline maximum principal stress near the fixed support**

#### Deflection Comparison

The percentage difference of 10.76% between the MATLAB and ANSYS deflection results is considerably smaller than the differences in stress. This discrepancy may be partly attributed to rotation of the drive nib. The unclamped portion of the drive nib has an effective torsional length of 0.1 in. Using this length, the known geometry and material properties to determine G and J, and a torque of 600 in•lbf, the rotation can be calculated as follows:

<p style="text-align:center;">G = E / [2(1 + ν)] = 12.403 × 10⁶ psi</p>

<p style="text-align:center;">J = 0.1406w⁴ = 0.0027804 in⁴</p>

<p style="text-align:center;">θ = Tℓ/(GJ) = 0.00174 rad</p>

<p style="text-align:center;">0.00174 × 16 in = 0.02784 in</p>

<p style="text-align:center;">0.46674 in − 0.4214 in = 0.04534 in</p>

<p style="text-align:center;">(0.02784 / 0.04534) × 100% = 61.4%</p>

The estimated rotation of the unclamped 0.1-in portion of the drive nib accounts for approximately 61.4% of the original difference between the ANSYS and MATLAB deflection results. Adding the torsional displacement to the bending deflection gives a corrected analytical deflection of 0.44924 in, reducing the percentage difference to 3.90%. The remaining discrepancy may be attributed to bending and transverse shear deformation of the unclamped portion of the drive nib due to the applied load.

## Redesigned Torque Wrench

### Design Development and Results

#### Geometry and Design Modifications

The analytical and FEM results for the baseline design motivated changes to the handle geometry and drive nib. I increased the effective handle length and slightly reduced its width in the bending direction. Both changes increase deflection. At a constant torque of 600 in•lbf, increasing the lever arm reduces the applied force without increasing the maximum bending moment. To compensate for the reduced width, I increased the handle thickness. Thickness has a smaller effect on bending stiffness than width because it enters the area moment of inertia linearly, whereas width enters cubically. Although the resulting area moment of inertia increased, the longer lever arm and lower Young’s modulus increased the overall analytical deflection.

The wrench head was widened to 1.125 in. Two fillets create a gradual transition between the head and handle to reduce stress concentrations. Additional fillets along the handle edges and at the base of the drive nib reduce sharp geometric transitions. These local geometric features were included in the SolidWorks and ANSYS models, while the MATLAB model retained the simplified rectangular handle and square drive. The principal dimensions of the redesigned wrench are summarized below.

**Table 8. Baseline and redesigned torque wrench geometry**

| Dimension | Baseline | Redesign |
| --- | --- | --- |
| Effective length | 16 in | 28 in |
| Handle width (bending direction) | 0.45 in | 0.425 in |
| Handle thickness | 0.50 in | 0.80 in |
| Square drive width | 3/8 in | 3/8 in |
| Drive nib length | 0.50 in | 0.50 in |
| Wrench head width | 0.45 in (uniform handle) | 1.125 in |
| Head transition fillet | None | 0.40 in |
| Handle edge fillet | None | 0.05 in |
| Drive nib base fillet | None | 0.05 in |

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-09.jpg' | relative_url }}" alt="Dimensioned overall view of the redesigned torque wrench, showing the 28-in effective lever arm and widened head." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 9. Dimensioned overall view of the redesigned torque wrench, showing the 28-in effective lever arm and widened head.**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-10.jpg' | relative_url }}" alt="Isometric detail of the redesigned drive nib and wrench head, showing the filleted drive-nib base." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 10. Isometric detail of the redesigned drive nib and wrench head, showing the filleted drive-nib base.**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-11.jpg' | relative_url }}" alt="Dimensioned top view of the redesigned wrench head, showing the ⅜-in square drive, 1.125-in head width and rounded head-to-handle transitions." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 11. Dimensioned top view of the redesigned wrench head, showing the ⅜-in square drive, 1.125-in head width and rounded head-to-handle transitions.**

#### Material Selection

Material: AerMet 100 high-alloy steel, solution treated and aged.

AerMet 100 was selected by evaluating several materials in the MATLAB script until all analytical design requirements were met. The material properties were obtained using Granta EduPack [1]. AerMet 100 was selected primarily for its high fracture toughness of 114 ksi√in, which is 7.6 times that of the M42 steel used in the baseline design. Additionally, AerMet 100 has a lower Young’s modulus than M42 steel, allowing for greater deflection. These were the two main areas of concern in the baseline design. AerMet 100 was modeled as a ductile material, so the static factors of safety for both the handle and drive nib were determined using the von Mises yield criterion. The listed mechanical properties were selected using the midpoints of the material property ranges. AerMet 100 is recyclable and has average machinability and acceptable freshwater corrosion resistance. However, it is more expensive per pound than M42 steel.

**Table 9. Mechanical and material properties of AerMet 100 [1]**

| Property | Value |
| --- | --- |
| Young's modulus | 28.7 • 10^6 psi |
| Poisson's ratio | 0.306 |
| Yield strength | 247.5 • 10^3 psi |
| Ultimate tensile strength | 295 • 10^3 psi |
| Fracture toughness | 114 • 10^3 psi√in |
| Fatigue strength at 100,000 cycles, R = −1 | 159 • 10^3 psi |
| Density | 0.285 lb/in³ |
| Gravimetric cost | $16/lb |
| Material type | Ductile |
| Recyclability | Yes |
| Freshwater corrosion resistance | Acceptable |
| Machinability | Average |

#### Analytical Results

The same MATLAB script, analytical model, and governing equations were used to evaluate the redesigned geometry and AerMet 100 material properties. The applied force at the end of the handle was reduced to 21.429 lbf because of the increased effective lever arm. For the static failure assessment, the von Mises yield criterion was used because AerMet 100 was modeled as a ductile material.

**Table 10. Redesigned wrench analytical results (MATLAB)**

| Analytical Result | Value |
| --- | --- |
| Applied force | 21.429 lbf |
| Maximum bending moment | 600 in•lbf |
| Area moment of inertia (handle) | 0.005118 in⁴ |
| Maximum handle bending stress | 24910 psi |
| Maximum drive nib shear stress | 54700 psi |
| Maximum tensile principal stress (drive nib) | 54700 psi |
| Maximum von Mises stress (drive nib) | 94740 psi |
| Load point deflection | 1.0676 in |
| Torque wrench sensitivity | 0.001779 in/(in•lbf) |

**Table 11. Redesigned wrench analytical design requirements and safety factors (MATLAB)**

| Requirement | Minimum | Result | Pass/Fail |
| --- | --- | --- | --- |
| Load point deflection | 1 in | 1.068 in | PASSED |
| Handle static FoS | 2 | 9.934 | PASSED |
| Drive static FoS | 2 | 2.612 | PASSED |
| Handle fracture FoS | 2 | 12.372 | PASSED |
| Drive fracture FoS | 2 | 5.249 | PASSED |
| Handle fatigue FoS | 1.5 | 6.382 | PASSED |
| Drive fatigue FoS | 1.5 | 1.678 | PASSED |

The redesigned torque wrench passes all seven analytical design checks. The lowest analytical factor of safety is 1.678 for fatigue of the drive nib at 100,000 fully reversed loading cycles. These factors of safety were calculated using the MATLAB model, which does not account for the increased geometric complexity of the redesign. The widened head and fillets were intended to improve load transfer and reduce stress concentrations, but their effects must be assessed using the FEM results.

#### FEM Setup and Boundary Conditions

The redesigned CAD model was imported into ANSYS Mechanical for static structural analysis using the same procedure as the baseline design. The upper 0.4 in of all four drive nib faces were constrained with fixed supports. A transverse force of 21.429 lbf was applied at the end of the handle, producing the required torque of 600 in•lbf over the 28-in effective lever arm. I used ANSYS to calculate total deformation, maximum principal stress, and maximum von Mises equivalent stress.

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-12.png' | relative_url }}" alt="Transverse force of 21.429 lbf applied at the end of the redesigned wrench handle (ANSYS)." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 12. Transverse force of 21.429 lbf applied at the end of the redesigned wrench handle (ANSYS).**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-13.png' | relative_url }}" alt="Fixed support applied to the upper portion of the redesigned square drive nib (ANSYS)." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 13. Fixed support applied to the upper portion of the redesigned square drive nib (ANSYS).**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-14.png' | relative_url }}" alt="Redesigned wrench maximum principal stress distribution at the drive nib and head (ANSYS)." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 14. Redesigned wrench maximum principal stress distribution at the drive nib and head (ANSYS).**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-15.png' | relative_url }}" alt="Redesigned wrench equivalent (von Mises) stress distribution at the drive nib and head (ANSYS)." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 15. Redesigned wrench equivalent (von Mises) stress distribution at the drive nib and head (ANSYS).**

<figure style="margin: 1.5rem 0;"><img src="{{ '/assets/img/torque-wrench/figure-16.png' | relative_url }}" alt="Redesigned wrench total deformation contour, with maximum deformation at the loaded handle end (ANSYS)." loading="lazy" style="max-width:100%;height:auto;"></figure>

**Figure 16. Redesigned wrench total deformation contour, with maximum deformation at the loaded handle end (ANSYS).**

#### Stress Distribution

**Table 12. Redesigned wrench finite element analysis results**

| FEM Result | Minimum | Maximum |
| --- | --- | --- |
| Maximum principal stress (ksi) | −13.58 | 102.47 |
| Equivalent (von Mises) stress (ksi) | ≈ 0 | 113.42 |
| Total deformation (in) | 0 | 1.1189 |

The stress distribution in the redesigned torque wrench follows a pattern similar to that of the baseline design. Both peak von Mises equivalent stress and maximum principal stress occur along the edge of the fixed support. However, the maximum equivalent and principal stresses decreased by 46.81% and 52.36%, respectively. The required square drive dimensions remained unchanged. I attribute the reductions in peak stress, in part, to the fillets at the base of the drive nib and the widened wrench head, which may reduce the interaction of geometric stress concentrations with the fixed-support boundary. The effects of mesh resolution and boundary conditions remain a source of uncertainty.

**Table 13. Comparison of baseline and redesigned wrench FEM results**

| FEM Value | Baseline Value | Redesign Value | Reduction (%) |
| --- | --- | --- | --- |
| Maximum principal stress (ksi) | 215.10 | 102.47 | 52.36% |
| Equivalent (von Mises) stress (ksi) | 213.23 | 113.42 | 46.81% |

#### Performance and Design Verification

**Table 14. Redesigned wrench analytical and FEM results**

| Parameter | MATLAB | ANSYS | Difference (%) |
| --- | --- | --- | --- |
| Maximum principal stress (ksi) | 54.70 | 102.47 | 87.33% |
| Maximum equivalent stress (ksi) | 94.74 | 113.42 | 19.71% |
| Load point deflection (in) | 1.06755 | 1.11890 | 4.81% |
| Sensitivity (in/(in•lbf)) | 0.001779 | 0.001865 | 4.81% |

The maximum normal and equivalent stresses calculated in MATLAB are unchanged from the baseline because the governing equations, nominal drive nib cross section, and applied torque of 600 in•lbf remained the same. Therefore, I compared the redesigned FEM stress results directly with those of the baseline, in addition to comparing them with the MATLAB results. The simplified MATLAB model does not capture the additional geometric features of the redesign.

As in the baseline design, torsional rotation of the unclamped 0.1-in portion of the drive nib may explain the difference between the MATLAB and ANSYS deflection results. The calculation is as follows:

<p style="text-align:center;">G = E / [2(1 + ν)] = 10.988 × 10⁶ psi</p>

<p style="text-align:center;">J = 0.1406w⁴ = 0.0027804 in⁴</p>

<p style="text-align:center;">θ = Tℓ/(GJ) = 0.001964 rad</p>

<p style="text-align:center;">0.001964 × 28 in = 0.05499 in</p>

<p style="text-align:center;">1.1189 in − 1.06755 in = 0.05135 in</p>

<p style="text-align:center;">(0.05499 / 0.05135) × 100% = 107.089%</p>

<p style="text-align:center;">|(1.06755 + 0.05499 − 1.1189)/(1.06755 + 0.05499)| × 100% = 0.324%</p>

Adding the torsional displacement reduces the percentage difference to 0.324%. In contrast to the baseline design, the corrected analytical deflection slightly exceeds the ANSYS result. The estimated torsional displacement is approximately 107.09% of the original difference between the two results. This overestimation may arise because the MATLAB model does not account for the widened wrench head, which increases local stiffness and reduces deformation.

Although the redesigned torque wrench passes all seven analytical design checks, the higher localized stresses obtained through FEM may reduce the calculated factors of safety. Using the maximum FEM equivalent stress of 113.42 ksi, the static factor of safety is 2.182, above the required value of 2.0. However, a preliminary fatigue assessment using the same peak stress and the fully reversed loading assumption yields a factor of safety of 1.402, below the required value of 1.5. Further investigation of the localized stress concentration and mesh convergence would be necessary to determine whether this represents a physical limitation of the design.

#### Manufacturing, Cost and Sustainability

**Table 15. Redesigned wrench weight, cost and material characteristics**

| Parameter | Redesign |
| --- | --- |
| Finished volume (in³) | 10.12 |
| Finished weight (lb) | 2.88 |
| Material price ($/lb) | 16 |
| Finished-part material value ($) | 46.08 |
| Raw stock dimensions (0.25-in allowance per overall dimension) | 1.55 in × 28.75 in × 1.375 in |
| Estimated raw stock cost ($) | 279.41 |
| Recyclability | Yes |
| Machinability | Average |
| Corrosion resistance | Acceptable |

Additional design considerations included minimizing weight, cost, and environmental impacts. The redesigned torque wrench has a finished volume of 10.12 in³ and a weight of 2.88 lb. Although this weight appears manageable, the long handle may make the wrench cumbersome in confined workspaces. The material is recyclable and has average machinability and acceptable corrosion resistance. However, reducing cost remains a challenge. The estimated material value of the finished wrench is $46.08, while the estimated cost of rectangular raw stock, including a 0.25-in allowance added to each overall dimension for machining, is $279.41. These figures represent material costs rather than total manufacturing costs. The high stock cost could make commercial production difficult. Alternative manufacturing methods are worth investigating because the finished part uses only approximately 16.52% of the raw stock volume.

## Engineering Reflection and Future Development

### Commercial Design Considerations

I do not believe that this redesign is ready for commercial production. The estimated raw material cost is high, as further discussed in Knowledge and Skills for Further Development. The long handle can be useful because the 28-in effective lever arm requires only 21.429 lbf to reach the rated torque. I would also improve the grip by investigating whether some material near the end of the handle could be replaced with a rubber or similar material for greater comfort and grip. The internal bending moment is relatively low near the handle end, making this a reasonable area to investigate, although the modification would require further structural evaluation.

### Knowledge and Skills for Further Development

Before approving this torque wrench for manufacturing and commercial use, I would continue studying its geometry and material selection. One option I would like to investigate is a wrench made from multiple materials. The main material-selection challenges were fracture resistance in the drive nib and achieving the minimum deflection. Using two materials could allow a more fracture-resistant material, such as AerMet 100, to be used for the wrench head and a material with a lower Young’s modulus for the handle. This could reduce cost by limiting the use of AerMet 100 or an equivalent material to a smaller portion of the wrench. However, the material interface would introduce additional manufacturing and joint-design challenges. Alternative manufacturing methods, such as forging or additive manufacturing, would also be useful to research for further development.

### Professional Research and Learning Resources

To learn more about designing torque wrenches, I would consult manufacturing companies, experienced engineers, and workers who use these tools every day. Through conversations with these groups, I would learn about manufacturing challenges, common sources of failure, and the features that make a torque wrench easy to use.

### Lifelong Learning in Engineering

Lifelong learning is essential for engineers because new technologies introduce new problems and sources of failure. Engineering is a constantly evolving field, with ongoing developments in materials, manufacturing methods, and simulation tools. If engineers stop learning after graduation, they may fall behind as newer methods make previously impractical designs possible. Throughout my engineering career, I plan to expand my knowledge by working on a wide range of projects with a variety of people. This will expose me to different engineering methods and perspectives.

## Conclusion

The baseline model failed three of the seven analytical design checks: the minimum deflection of 1 in and the required fracture factor of safety of 2.0 for both the handle and drive nib. To address these concerns, I redesigned the wrench using different geometry and material. The effective lever arm increased from 16 to 28 in, and AerMet 100 replaced M42 steel. Additional changes included fillets, a widened wrench head, and modified handle cross-sectional dimensions. The rated torque and required square drive dimensions remained unchanged. The redesign passed all seven analytical design checks, and the FEM results showed a 52.36% reduction in peak principal stress and a 139.7% increase in load-point displacement. Further investigation is required to address the preliminary FEM-based fatigue concern, high material cost, and long handle. Next steps would include a more in-depth material and geometric trade study and additional FEM validation.

## References and Supporting Files

### References

[1] ANSYS, Inc., Ansys Granta EduPack, 2026 R1, MaterialUniverse Database, “AerMet 100, High Alloy Steel, Solution Treated and Aged,” accessed December 2026.

[2] ANSYS, Inc., Ansys Granta EduPack, 2026 R1, MaterialUniverse Database, M42 steel (yield strength; specific heat-treatment condition not recorded), accessed December 2026.

[3] A. T. Zehnder, MAE 3270: Last HW, Design Project, Cornell University, Fall 2026.

### MATLAB source files

- [Download baseline analytical model (.m)]({{ '/assets/files/torque-wrench/baseline-analysis.m' | relative_url }})
- [Download redesign analytical model (.m)]({{ '/assets/files/torque-wrench/redesign-analysis.m' | relative_url }})

