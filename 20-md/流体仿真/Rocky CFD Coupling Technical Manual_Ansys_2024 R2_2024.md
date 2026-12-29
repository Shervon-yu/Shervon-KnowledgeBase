---
id: "6bb377751830"
title: "Rocky-CFD-Coupling-Technical-Manual"
authors: "Ansys"
edition: "2024-R2"
year: "2024"
kind: "book"
topic: "NA"
pages: ""
ocr: "auto"
quality: "ok"
sha256: "6bb3777518303bfad13c0c77d68da4b289593df4931b7a365bbded4aad9f86b6"
src: "10-source/Rocky CFD Coupling Technical Manual_Ansys_2024 R2_2024"
files: "1"
added: "2026-12-16"
missing: ""
---

<!-- page: 1 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p1_1.jpg)

\nsys 2024/R2

POWERING INNOVATION THAT DRIVES HUMAN ADVANCEMENT

®2024 ANSYS, Inc. or its affiliated companies LIT rized use distribution, or duplication isprohibited

**Rocky CFD Coupling Technical Manual**

Ansys

ANSYS, Inc. Southpointe 2600 Ansys Drive

Canonsburg, PA 15317

ansysinfo@ansys.com

http://www.ansys.com

(T) 724-746-3304

(F) 724-514-9494

Release 2024 R2 July 2024

ANSYS, Inc. and ANSYS Europe, Ltd. are UL registered ISO 9001: 2015 companies.

<!-- page: 2 -->

**Copyright and Trademark Information**

© 2024 ANSYS, Inc. Unauthorized use, distribution or duplication is prohibited.

ANSYS, Ansys Workbench, AUTODYN, CFX, FLUENT and any and all ANSYS, Inc. brand, product, service and feature names, logos and slogans are registered trademarks or trademarks of ANSYS, Inc. or its subsidiaries located in the United States or other countries. ICEM CFD is a trademark used by ANSYS, Inc. under license. CFX is a trademark of Sony Corporation in Japan. All other brand, product, service and feature names or trademarks are the property of their respective owners. FLEXlm and FLEXnet are trademarks of Flexera Software LLC.

**Disclaimer Notice**

THIS ANSYS SOFTWARE PRODUCT AND PROGRAM DOCUMENTATION INCLUDE TRADE SECRETS AND ARE CONFID-ENTIAL AND PROPRIETARY PRODUCTS OF ANSYS, INC., ITS SUBSIDIARIES, OR LICENSORS. The software products and documentation are furnished by ANSYS, Inc., its subsidiaries, or affiliates under a software license agreement that contains provisions concerning non-disclosure, copying, length and nature of use, compliance with exporting laws, warranties, disclaimers, limitations of liability, and remedies, and other provisions. The software products and documentation may be used, disclosed, transferred, or copied only in accordance with the terms and conditions of that software license agreement.

ANSYS, Inc. and ANSYS Europe, Ltd. are UL registered ISO 9001: 2015 companies.

**U.S. Government Rights**

For U.S. Government users, except as specifically granted by the ANSYS, Inc. software license agreement, the use, duplication, or disclosure by the United States Government is subject to restrictions stated in the ANSYS, Inc. software license agreement and FAR 12.212 (for non-DOD licenses).

**Third-Party Software**

See the legal information in the product help files for the complete Legal Notice for ANSYS proprietary software and third-party software. If you are unable to access the Legal Notice, contact ANSYS, Inc.

Published in the U.S.A.

<!-- page: 3 -->

**Table of Contents**

- 1. Introduction
- 1.1. Granular-fluid systems .
- 1.2. Why is it so complicated to model these systems? 12
- 1.3. Why not just CFD? ....... 12
- 1.3.1.The Eulerian approach . 12
- 1.3.2.The Lagrangian approach . 2
- 1.4.Why couple DEM and CFD together?
- 1.5. What are the available DEM-CFD coupling modes? 13
- 2. Governing equations .... 15
- 2.1. Particle phase modeling . 15
- 2.1.1. Translational and rotational motion of a particle 15
- 2.1.2. Energy balance in a particle . 15
- 2.2. Fluids modeling .. 16
- 2.2.1. Multiphase coupling .... 16
- 2.2.1.1. Mass and momentum conservation equations 16
- 2.2.1.2. Energy conservation equation . 17
- 2.2.2. Single-phase coupling ..... 18
- 2.2.2.1. Porous conservation equations . 18
- 2.2.2.2. Porous coupled simulation 18
- 3. Particle-fluid interaction forces 19
- 3.1. Pressure gradient force 19
- 3.2. Drag force ... 19
- 3.2.1. Dilute flow drag laws .. 20
- 3.2.1.1. Schiller & Naumann (1933) 20
- 3.2.1.2. DallaValle (1948) . 20
- 3.2.1.3. Morsi and Alexander (1972) 20
- 3.2.1.4. Haider & Levenspiel (1989) 22
- 3.2.1.5. Ganser (1993) . 23
- 3.2.2. Fiber drag laws .... 24
- 3.2.2.1. Marheineke & Wegener (2011) 24
- 3.2.3. Dense flow drag laws ... 29
- 3.2.3.1.Wen & Yu (1966) 29
- 3.2.3.2. Ergun (1952) . 30
- 3.2.3.3. Gidaspow, Bezburuah & Ding (1992) 30
- 3.2.3.4. Huilin & Gidaspow (2003) 31
- 3.2.3.5. Di Felice (1994) .. 31
- 3.2.3.6. Parameterized Syamlal AMP O'Brien 31
- 3.2.3.7. Hill-Koch (2001) . 33
- 3.2.3.8. Hill-Koch-Ladd (2006) 33
- 3.2.3.9. Comparison of dense flow drag laws 34
- 3.3. Virtual mass force ...... 36
- 3.3.1. Virtual mass models 37
- 3.3.1.1. Constant value 37
- 3.3.1.2. Ishii & Mishima (1984) 37
- 3.3.1.3. Paladino (2005) 37
- 3.4. Lift force .... 38
- 3.4.1. Lift laws . 39
- 3.4.1.1. Saffman (1968) 39
- 3.4.1.2. Mei (1992) . 40

<!-- page: 4 -->

- 3.5. Fluid-generated torque .. 41
- 3.5.1. Torque laws ...... 41
- 3.5.1.1. Dennis, Singh & Ingham (1980) 42
- 3.6.Turbulent dispersion force . 42
- 3.6.1.Turbulent dispersion model 42
- 3.6.1.1. Eddy fluctuating velocity 43
- 3.6.1.2. Eddy lifetime . . . . . . 43
- 3.6.1.3. Particle-eddy interaction time 44
- 4. Heat transfer ........ 45
- 4.1. Heat transfer between fluid and particle . 46
- 4.1.1. Fluid-particle heat transfer correlations 47
- 4.1.1.1. Ranz and Marshall (1952) 47
- 4.1.1.2. Whitaker (1972) .. 47
- 4.1.1.3. Gunn (1978) .... 47
- 4.1.2. Comparison of heat transfer correlations 48
- 5. Coarse Grain Model ..... 51
- 5.1. Momentum transfer using CGM . 51
- 5.1.1. Pressure gradient force for CGM . . 53
- 5.1.2. Drag force for CGM . 53
- 5.1.3. Turbulence dispersion force for CGM 53
- 5.1.4. Virtual (added) mass force for CGM 53
- 5.1.5. Lift force for CGM ... 53
- 5.1.6. Fluid added torque for CGM 53
- 5.2. Heat transfer using CGM ... 54
- 6. Computational details ......... 57
- 6.1. Fluid phase calculation ... 57
- 6.2. Source terms linearization .. . 57
- 6.2.1. Momentum terms .. 57
- 6.2.2. Heat transfer terms 58
- 6.3. Lagrangian to Eulerian mapping .. 59
- 6.3.1. Uniform distribution L-E mapping 60
- 6.3.1.1. Known issues ... 62
- 6.3.2. Volumetric diffusion L-E mapping 62
- 6.3.2.1. Formulation . . . . . . . . . . . . 62
- 6.3.2.2. Operation ... 64
- 6.3.2.3. Mapping other physical quantities . 65
- 6.3.2.4. Selection of fluid cell zones . 66
- 6.3.2.5. Mapping across sliding interfaces 66
- 6.4.Two-way coupling algorithm 69
- 6.5. Sub-stepping algorithm . 71
- 7. 1-Way Fluent coupling 75
- 7.1. Mesh generation .. 75
- 7.2. Simulation setup ... 75
- 7.2.1. Pressure contributions . 75
- 7.2.2. Thermal contributions 76
- 7.3. 1-way coupling limitations . 76
- 8. 2-way Fluent coupling ...... 79
- 8.1. General information . 79
- 8.2. Mesh generation .. 81
- 8.3. CFD simulation setup . 81
- 8.3.1. Multiphase model . 81

<!-- page: 5 -->

- 8.3.2. Single fluid phase 82
- 8.3.3. Numerics . 82
- 8.3.4. Solution data export .. 82
- 8.3.5. Third-party User-Defined Functions (UDFs) 83
- 8.3.6. Particle phase User-Defined Memories (UDMs) 83
- 8.4. 2-way coupling limitations ...... 84
- 9. 2-way Fluent semi-resolved coupling 87
- 9.1. Technical aspects of the semi-resolved method 87
- 9.1.1. Grid . 87
- 9.1.2. Boundary Conditions .... 88
- 9.2. Usage guidelines: Unresolved vs. Semi-Resolved 88
- Bibliography .. 91

<!-- page: 6 -->

<!-- page: 7 -->

**List of Figures**

- 3.1. Comparison of single particle drag laws for dilute flows to experimental data. 22
- 3.2. Schematic depiction of some parameters considered in the drag law. . 25
- 3.3. Drag resistance in the normal direction, according to the drag law. 28
- 3.4. Drag resistance in the tangential direction, according to the drag law. 29
- 3.5. Comparison of dense flow drag laws for \alpha _ { f } { = } 0 . 4 35
- 3.6. Comparison of dense flow drag laws for \mathrm{Re}_{p}=1000 36
- 3.7. Comparison of virtual mass models as the volume fraction of the solid phase varies. 38
- 3.8. Comparison of Saffman and Mei lift laws. 41
- 4.1. Comparison of the Gunn correlation with \alpha _ { f } { = } 0 . 3 7 and \mathrm { P r } { = } 0 . 7 to experimental data for fixed beds of
- spherical particles. 48
- 4.2. Comparison of Nusselt number predictions of different correlations with \mathrm { P r } { = } 7 . 5 to experimental data
- for a single spherical particle in water. 49
- 4.3. Comparison of Nusselt number predictions of different correlations with \mathrm{Pr}=0.71 to experimental data
- for a single spherical particle in air. 50
- 5.1. Terminal velocity conservation when using CGM scale-up. ....... 52
- 5.2. Fluid force on a CGM parcel is equal to the sum of the forces over the original particles. 52
- 5.3.The heat exchange conserves the temperature variations of the original system when using CGM. 55
- 6.1. Schematic representation of many particles with volumes smaller than CFD cells, with volume fraction
- values calculated by represented as cell colors. In this situation the volume fraction distribution is realist-
- c 59
- 6.2. Schematic representation of 3 particles with volumes greater than CFD cells, with volume fraction values
- calculated by represented as cell colors. In this situation the volume fraction distribution is unrealistic - there
- are cells with more than 100% of solid volume while neighboring cells are empty of solid volume. 59
- 6.3. Schematic depiction of a super-cell and its averaging radius. 60
- 6.4. Addition of contributions of two overlapped super-cells when uniform averaging scheme is used: (a)
- contribution for the super-cell delimited by the red circle, (b) contribution for the super-cell delimited by
- the orange circle, (c) added contributions from the two previous super-cells. 61
- 6.5. Representation of 2 iterations of the volumetric diffusion L-E mapping over a regular two-dimensional
- Cartesian mesh containing in its center cell a particle whose volume is two times greater than the cell's
- volume. 65
- 6.6. A particle near the sliding interface between two rotating meshes. 67
- 6.7. Resulting volume fraction distribution when the situation represented by Figure 6.6 is mapped with the
- sliding interface selected under Mapping Cell Zone Interfaces. 68
- 6.8. Resulting volume fraction distribution when the situation represented by Figure 6.6 is mapped with the
- sliding interface not selected under Mapping Cell Zone Interfaces 68
- 6.9. Coupling algorithm. . 70
- 6.10. Sub-stepping algorithm. 71
- 6.11. Sub-stepping linear interpolation. 72
- 7.1. Operating Conditions panel in Ansys Fluent. . 76
- 8.1. Motion settings in Fluent (top) are automatically converted into a new Motion Frame in Rocky (bot-
- tom). 80

<!-- page: 8 -->

<!-- page: 9 -->

**List of Tables**

- 3.1.Values of constants according to ranges of the Reynolds number as implemented in Rocky. . . 21
- 3.2. Coefficient values for the correlations (valid on ) . 27
- 8.1. Rocky user-defined memories about the particle phase for post-processing in Fluent. UDMs 11 though
- 13 are available only in thermal simulations.The numeration of the UDMs may contain an offset if the case
- employs third-party UDMs according to section Third-party User-Defined Functions (UDFs). . 83

<!-- page: 10 -->

<!-- page: 11 -->

## Chapter 1: Introduction

This manual aims to provide the Rocky-Fluent coupling implementation details.

In chapter Governing equations (p. 15), the governing equations for both fluid and particle phases adopting the Euler-Lagrange approach are given.

In chapter Particle-fluid interaction forces (p. 19), the calculation of interaction forces between particles and fluid is detailed. Section Drag force (p. 19) presents a description of the drag laws implemented in the one-way and two-way Rocky DEM-CFD coupling. Section Lift force (p. 38) provides documentation on lift force calculations and on the options of lift coefficient laws that are implemented in the Rocky DEM-CFD coupling modules.

In chapter Heat transfer (p. 45), the heat transfer calculation between particles and fluids as well as during contacts is described and Nusselt laws currently available in this DEM-CFD implementation are detailed.

In chapter Computational details (p. 57), the computational details of the coupling between Rocky and Fluent are detailed and the coupling algorithm is given.

### 1.1. Granular-fluid systems

Many processes in various industries involve the simultaneous flow of fluids and particles. Just to cite a few examples:

• Slurry mills (mining industry)

• Cyclones, desanders, and drill cutting removal (oil and gas industry)

• Pneumatic conveyors (multiple industries)

• Wastewater management (waste disposal industry)

• Grains drying and sorting (agriculture and food industries)

• Biomass reactors (energy industry)

• Fluidized beds and catalytic reactors (chemical and nuclear industries)

In all these cases it is important to take the fluid flow into account in order to get the correct behavior of the particles. Design and scale-up, as well as optimization of such processes, require a deep understanding of the thermo-hydrodynamics, which is determined by the particle-level interactions between the fluids, particles, and boundaries. So it is clear that we need a modeling strategy to deal with granular-fluid systems.

<!-- page: 12 -->

### 1.2.Why is it so complicated to model these systems?

The complexity of the fluid-solid flow present in these systems makes modeling them a challenging task. The primary source of difficulties is due to differences in order of magnitudes amongst the characteristic scales existing in the problem.

First of all, there is the device scale, which is naturally respected. Secondly, the typical fluid-flow scales are captured in a CFD solution by solving the flow at the mesh scale, which is generally much bigger than the particle but yet quite small when compared to the device scale. Finally, there is the fluid-particle interactions scale, which has the magnitude of the smaller particles, therefore making it computationally prohibitive to solve the flow in a sub-particle resolution for most industrial applications. These difficulties are what makes the coupled DEM-CFD approach so promising: it provides an intermediate level between using the sub-particle resolution for the fluid and the mesh resolution for both fluids and particles.

### 1.3.Why not just CFD?

There are two main approaches to deal with solids in CFD: The Eulerian approach and the Lagrangian approach.

#### 1.3.1.The Eulerian approach

In the Eulerian approach, both the fluids and solid phases are treated as interpenetrating continua in a computational cell that is much larger than the individual particles, but still small compared to the size of the process scale. Therefore, continuum equations are solved for both phases with an appropriate interaction term to model them. This, in turn, means that constitutive equations for interand intra-phase interaction are needed. Since the volume of a phase cannot be occupied by the other phases, the concept of phasic volume fraction is introduced. Location-based mapping techniques are applied and local mean variables are used in order to obtain conservation equations for each phase. The advantage of this approach is its reasonable computational cost for practical application problems, making it the most used granular-fluid modeling technique in use today [38] (p. 93).

The problem relies on the fact that finding general equations for granular systems is difficult due to the changing nature of how solids flow. However, the capacity of the continuous approach to produce accurate results is directly dependent on the constitutive relations adopted for modeling interactions between the phases and the rheology of the particulate material, which are quite difficult to obtain [54] (p. 93).

Moreover, due to the continuum interpenetrating approach, no individual particle information is available, and this might be the data sought. Not to mention that prescribing a particle size distribution can increase your computational cost, since in general several phases are created to model several particle sizes.

#### 1.3.2.The Lagrangian approach

In the Lagrangian approach, the fluid is still treated as continuum by solving the Navier-Stokes equations, while the dispersed phase is solved by tracking a large number of particles through the flow field. Each particle (or group of particles) is individually tracked along the fluid phase by the result of forces acting on them by numerically integrating Newton's equations that govern the translation and rotation of the particles [55] (p. 93).

<!-- page: 13 -->

This approach is made considerably simpler when particle-particle interactions can be ignored. This requires that the dispersed second phase occupies a low volume fraction, which is not the reality in the majority of the industrial applications. Due to the fact that no particle interaction is resolved, the model is inappropriate for modeling applications where the volume fraction of the second phase cannot be ignored, such as fluidized beds. For applications such as these, particle-particle interactions need to be taken into account when solving the dispersed phase.

### 1.4.Why couple DEM and CFD together?

The coupled DEM-CFD approach is a promising alternative for modeling granular-fluid systems since it can capture the discrete nature of the particle phase while maintaining the computational tractability. This is accomplished by solving the fluid flow at the cell level instead of at the detailed particle level. Due to the reduced fluid calculations required, this technique enlarges the range of equipment and processes that can be studied with numerical simulations.

The coupling of DEM with a finite volume method for the solution of fluid phase in a computational cell level was first reported by [56] (p. 94) and [57] (p. 94), using the soft-sphere model and hard-sphere model for the interaction force between particles, respectively. Since then, numerous authors have published their work using the Euler-Lagrange type of model to study granular flow ([58] (p. 94),[59] (p. 94), [60] (p. 94), [61] (p. 94), [62] (p. 94), [63] (p. 94)), proving this approach as a very promising method.

In the DEM-CFD method, the fluid flow is obtained by the conventional continuum approach, providing information to calculate the fluid forces acting on individual particles while the motion of the particle is obtained by using a discrete particle method.

Some specific benefits to using the DEM-CFD coupled method vs. using CFD alone are listed below.

• Unlike continuum methods, the motion of every particle is simulated, so particle-particle interactions are taken into account. Therefore there is no need to provide equations of state-motion of granular systems, which are quite difficult to derive.

By the same token, there is no limitation of low particle size concentration and particle size distribution is easily prescribed without increasing CFD solver computational cost.

• It is possible to deal with non-spherical particles.

• It is possible to model adhesive-cohesive materials by modeling the attractive force between a pair of particles and between particles and walls.

• Additionally, particle-particle and particle-walls heat transfer as well as the convective heat transfer with the fluid can be included.

### 1.5.What are the available DEM-CFD coupling modes?

The setup time and/or computational time of the simulation can be decreased by selecting the simplest DEM-CFD coupling strategy that supports the requirements of the simulation. There are two coupling strategies available in Rocky: one-way and two-way. In general, a one-way coupling carries information in a single direction (i.e. fluid affects solid but solid does not affect fluid or vice-versa). On the other hand, in a two-way coupling both phases can interact and affect each other. Below are listed all the couplings available in Rocky.

<!-- page: 14 -->

No Coupling - This turns off the DEM-CFD coupling. Choose it when the influences of fluid domains over the Rocky particles are not relevant.

**• 1-Way**

**Note:**

The arrow in each 1-Way method name indicates the direction of the coupling.

Constant (Fluid Particle) - Choose this strategy over the Fluent (Fluid Particle) method when the solution in the CFD domain can be reduced to homogeneous fluid velocity, pressure and density for the entire DEM domain. In this case Fluent is not required, as the user sets the fluid and flow characteristics directly in Rocky.

Fluent (Fluid Particle) - In this coupling strategy, Fluent is required only during the setup stage of the simulation in order to generate either the steady-state or transient solution of the CFD domain. Choose this strategy when the influence of the particles over the fluid flow can be ignored (for example, for very diluted flows).

– LBM (Particle Fluid) - This strategy allows the user to define a lattice of air-like fluid and simple flow conditions, and is useful for predicting particle induced flow in which particles induce fluid motion but are not affect by fluid forces.

**• 2-Way**

Fluent - This is the most general coupling strategy available, requiring Fluent to be executed along with the Rocky simulation. The coupling is based on correlations to compute drag and non-drag fluid forces acting on particles based on local fluid flow conditions. Choose it when the influence of the particles on the fluid flow cannot be ignored and particles are smaller than the grid cell.

Fluent Semi-Resolved - This strategy, which can yield similar results to the 2-Way Fluent option, should be selected when the ratio between particle size and mesh cell size is much bigger than 1. In this approach pressure and viscous forces are integrated over the surface of the particle in order to compute the fluid forces acting on it. The semi-resolved method is particularly useful when such a resolution is needed and relying on correlations to compute fluid forces may not be enough. Choose it if the particle influence on the fluid flow cannot be ignored and the transient solution in the CFD domain is relevant.

**Note:**

Refer to the Rocky User Manual for further information about this coupling strategy.

**• SPH**

This Lagrangian mesh-free method is useful for accounting for the fluid effect on particles in problems with high solid content and free surface flows, especially when splashing or surface fragmentation happens, by discretizing the fluid into a set of fluid elements.

<!-- page: 15 -->

## Chapter 2: Governing equations

In the Rocky-Fluent coupling, the fluid flow is obtained by the conventional continuum approach using Ansys Fluent, in which the conservation equations for mass, momentum, and energy are solved by the finite volume method. The solid phase flow is modeled using the discrete approach within Rocky. The coupling between solid and fluid is accomplished by interphase momentum and heat transfer terms due to the interaction between phases.

In this section, governing equations solved for the fluid and solid phases are provided and the coupling methodology is described in detail.

### 2.1. Particle phase modeling

#### 2.1.1.Translational and rotational motion of a particle

In the frame of the DEM, all particles within the computational domain are tracked in a Lagrangian way, by solving explicitly Euler's first and second laws, that govern translational and rotational particle motion, respectively:

$$ m _ { p } { \frac { d { \bf { v } } _ { p } } { d t } }   =   { \bf { F } } _ { c }   +   { \bf { F } } _ { f \rightarrow p }   +   m _ { p } g\tag{2.1} $$

$$ \begin{array} { r } { J _ { p } \frac { d \boldsymbol { \omega } _ { p } } { d t }   =   \mathbf { M } _ { c }   +   \mathbf { M } _ { f \rightarrow p } } \end{array}\tag{2.2} $$

where $m _ { p }$ is the particle mass, $g$ is the gravitational acceleration vector, $\mathbf { F } _ { c }$ is the contact force that accounts for particle-particle and particle-wall interactions, $\mathbf { \omega } _ { p }$ is the angular velocity vector, $\mathrm { J } _ { p }$ is its moment of inertia tensor and $\mathbf { M } _ { c }$ is the net torque generated by tangential forces that causes the rotation of the particle.

Due to the fluid interaction, two additional terms appear when comparing with a pure DEM simulation: $\mathbf { F } _ { f \rightarrow p }$ is the additional force accounting for the interaction with the fluid phase and $\mathbf { M } _ { f \rightarrow p }$ is the additional torque due to the fluid phase velocity gradient, whose calculations are further described in section Particle-fluid interaction forces (p. 19).

#### 2.1.2. Energy balance in a particle

If the thermal model is activated, an additional equation for the energy balance is solved along with the equations governing the motion of the particle. In the current implementation, the particle tem-

<!-- page: 16 -->

perature is assumed to be uniform, i.e., no radial or circumferential temperature variation is admitted. This approximation is reasonable for small or highly conductive particles.

**Note:**

For more information on the thermal model used in Rocky, refer to the Rocky Technical Manual.

The temperature variation of a particle can be obtained over time according to the differential equation:

$$ \begin{array} { r } { m _ { p } c _ { p } \frac { d T _ { p } } { d t }   =   \dot { q } } \end{array}\tag{2.3} $$

where $c _ { p }$ is the specific heat of the particle material and $\dot { q }$ is the total particle heat transfer rate.

This heat transfer rate accounts for the heat transfer that occurs during the contact with other particles or walls, $\dot { q } _ { c ^ { \prime } }$ and the convective heat transfer between particle and fluid phase, $\dot { q } _ { f \rightarrow p ^ { \prime } }$ according to the expression:

$$ \dot { q }   =   \dot { q } _ { c }   +   \dot { q } _ { f \rightarrow p }\tag{2.4} $$

The convective heat transfer $( \dot { q } _ { { \scriptstyle f \rightarrow p } } )$ between particle and fluid is calculated by assuming a lumped capacitance system $( B i < 0 . 1 )$ and using one of many correlations available in the literature for dense particulate systems. The convective fluid-particle heat transfer calculation is described in section Heat transfer between fluid and particle (p. 46).

### 2.2. Fluids modeling

The current version of Rocky offers two approaches to perform the two-way coupling between the particles and the fluid:

• Multiphase coupling - This coupling approach relies on the Eulerian multiphase model of Fluent, where Rocky particles are represented by a further dedicated phase. The multiphase approach supports an arbitrary number of fluid phases.

• Single-phase coupling - In this coupling approach, the effect of the Rocky particles over the fluid is achieved by setting the domain in Fluent as a porous medium.

Rocky automatically chooses between the multiphase or the single-phase approach based on the Fluent case that is imported by the two-way coupled simulation. The following sections explain in detail both coupling approaches.

#### 2.2.1. Multiphase coupling

When the Multiphase Model is set to Eulerian in the Fluent case, Rocky models the fluid according to the following sections.

#### 2.2.1.1. Mass and momentum conservation equations

The fluid phases are described by the classical Navier-Stokes equations averaged in volume [40] (p. 93). The averaged mass conservation equation is given by:

<!-- page: 17 -->

$$ \begin{array} { r } { \frac { \partial } { \partial t } ( \alpha _ { f } \rho _ { f } )   +   \nabla   \cdot   ( \alpha _ { f } \rho _ { f } { \bf u } ) \; = \; 0 } \end{array}\tag{2.5} $$

whereas the averaged momentum conservation equation is written as:

$$ \begin{array} { r } { \frac { \partial } { \partial t } \bigl ( \alpha _ { f } \rho _ { f } { \bf u } \bigr )   +   \nabla   \cdot   \bigl ( \alpha _ { f } \rho _ { f } { \bf u } { \bf u } \bigr ) \; = \; - \; \alpha _ { f } \nabla p   +   \nabla   \cdot   \bigl ( \alpha _ { f } { \bf T } _ { f } \bigr )   +   \alpha _ { f } \rho _ { f } { \bf g }   +   { \bf F } _ { p \rightarrow r } } \end{array}\tag{2.6} $$

where $\alpha _ { f }$ stands for the fluid volume fraction, is the shared pressure, is the fluid density, is $\rho _ { f }$ the fluid phase velocity vector and $\mathbf { T } _ { f }$ is the stress tensor of the fluid phase, defined as:

$$ { \bf T } _ { f } { = } \mu _ { f } ( \nabla { \bf u } { + } \nabla { \bf u } ^ { T } ) { + } \left( \lambda _ { f } { - } \frac { 2 } { 3 } \mu _ { f } \right) \nabla { \bf \cdot } { \bf u } { \bf I }\tag{2.7} $$

In Equation 2.6 (p. 17) $F _ { p \rightarrow f }$ represents the source term of momentum from interaction with the particulate phase, calculated according to the expression:

$$ \mathbf { F } _ { p \rightarrow _ { f } } { = } { - } \frac { { \displaystyle \sum } _ { p = 1 } ^ { N } \mathbf { F } _ { f \rightarrow p } } { V _ { c } }\tag{2.8} $$

Where $V _ { c }$ is the computational cell volume, N is the number of particles inside the computational cell volume and $\mathbf { F } _ { p \rightarrow f }$ accounts for the forces generated by the fluid on the particle ${ \mathfrak { S } } ,$ calculated according to the equations in section Particle-fluid interaction forces (p. 19) .

#### 2.2.1.2. Energy conservation equation

In order to describe energy conservation, a separate enthalpy equation is written for each fluid phase, according to:

$$ \frac { \partial } { \partial t } \big ( \alpha _ { f } \rho _ { _ { f } } h _ { f } \big ) { + } \nabla { \cdot } \big ( \alpha _ { f } \rho _ { _ { f } } { \bf u } h _ { f } \big ) \: = \: \alpha _ { f } \frac { \partial p _ { _ { f } } } { \partial t } { + } \alpha _ { f } { \bf T } _ { f } { : } \nabla { \bf u } { - } \nabla { \cdot } { \bf q } _ { _ { f } } { + } Q _ { p \to _ { f } }\tag{2.9} $$

where $h _ { f }$ is the specific enthalpy of the fluid phase, $q _ { f }$ is the heat flux and $Q _ { p \rightarrow _ { f } }$ is the heat exchange between the fluid and particulate phases.

The heat exchange with the particulate phase is calculated according to the equation:

$$ Q _ { p \rightarrow _ { f } } { = } { - } \frac { { \displaystyle \sum _ { p = 1 } ^ { N } } { \dot { q } } _ { f \rightarrow p } } { V _ { c } }\tag{2.10} $$

where $\dot { q } _ { f \rightarrow p }$ is the heat transfer rate between the fluid and particle, the calculation for which is shown in section Heat transfer between fluid and particle (p. 46).

<!-- page: 18 -->

#### 2.2.2. Single-phase coupling

When the Multiphase model is turned off in the Fluent case, Rocky adapts the Fluent setup to treat the DEM particles as a porous media and to assign to the fluid phase momentum and energy source terms (that account for fluid-particle interactions) calculated by Rocky during coupled simulations. The porosity distribution of the domain is a function of the concentration of the solid phase as the simulation progresses.

#### 2.2.2.1. Porous conservation equations

Considering a single-phase flow through a porous medium and assuming that there is no mass transfer between phases, the averaged mass conservation equation of the fluid phase is given by:

$$ \frac { \partial } { \partial t } \big ( \gamma \rho _ { _ f } \big ) { + } \nabla { \cdot } \big ( \gamma \rho _ { _ f } { \bf u } \big )   =   0\tag{2.11} $$

where $\gamma$ is the porosity of the medium. Likewise, the averaged momentum conservation equation is:

$$ \frac { \partial } { \partial t } ( \gamma \rho _ { f } \mathbf { u } )   +   \nabla   \cdot   ( \gamma \rho _ { f } \mathbf { u } \mathbf { u } ) =   - \gamma \nabla p   +   \nabla   \cdot   ( \gamma \mathbf { T } _ { f } )   +   \gamma \rho _ { f } \mathbf { g }   +   \mathbf { F } _ { p \rightarrow f }\tag{2.12} $$

and the averaged energy conservation equation is:

$$ \frac { \partial } { \partial t } ( \gamma \rho _ { _ f } h _ { f } )   +   \nabla   \cdot   ( \gamma \rho _ { _ f } { \bf u } h _ { f } ) = \gamma \frac { \partial p } { \partial t }   +   \gamma { \bf T } _ { f } ;   \nabla { \bf u }   -   \nabla   \cdot   \gamma { \bf q } _ { _ f }   +   Q _ { p \rightarrow _ { f } }\tag{2.13} $$

The porosity is defined as the relative volume occupied by the void spaces of the porous region. As a single-phase coupled simulation runs, Rocky estimates the porosity of each cell as:

$$ \gamma   =   1   -   \alpha _ { s }\tag{2.14} $$

where $\alpha _ { s }$ is the local volume fraction of the solid phase at the current time step.

#### 2.2.2.2. Porous coupled simulation

During a single-phase coupled simulation, Rocky performs the following actions in Fluent so equations Equation 2.11 (p. 18), Equation 2.12 (p. 18) and Equation 2.13 (p. 18) are affected by the particle phase:

• Updates the porosity profile in Fluent according to Equation 2.14 (p. 18);

• Applies $\mathbf { F } _ { p \rightarrow f }$ in Fluent as a momentum source term to account for the interaction between the fluid and particle phases (drag and non-drag fluid forces).

• Applies $Q _ { p \rightarrow _ { f } }$ in Fluent as an energy source term to account for the convective heat transfer between particles and fluid.

<!-- page: 19 -->

## Chapter 3: Particle-fluid interaction forces

The fluid interaction force, $\mathbf { F } _ { f \rightarrow p \prime }$ is commonly split into two terms: the drag force, $\mathbf { F } _ { D } ,$ and a second term composed by the remaining (non-drag) forces, $\mathbf { F } _ { N - D } ,$ in the following way:

$$ \mathbf { F } _ { f \rightarrow p } \mathbf { = } \mathbf { F } _ { D } \mathbf { + } \mathbf { F } _ { N - D }\tag{3.1} $$

Amongst the most common non-drag forces are the pressure gradient force, $\mathbf { F } _ { \nabla p } ,$ the added (virtual) mass force, $\mathbf { F } _ { V M }$ and the lift force, $\mathbf { F } _ { L } ,$ so we could write also:

$$ \mathbf { F } _ { f \rightarrow p }   =   \mathbf { F } _ { D }   +   \mathbf { F } _ { \nabla p }   +   \mathbf { F } _ { L }   +   \mathbf { F } _ { V M }   +   \mathbf { F } _ { o t h e r s }\tag{3.2} $$

Depending on the flow conditions, the majority of these forces can be ignored and only the drag and pressure gradient forces need to be considered, such as in cases where the specific mass difference between fluid and particles is high $( \rho _ { p } { \gg } \rho _ { f } )$

$$ \mathbf { F } _ { f \rightarrow p } \mathbf { = } \mathbf { F } _ { D } \mathbf { + } \mathbf { F } _ { \nabla p }\tag{3.3} $$

### 3.1. Pressure gradient force

The pressure gradient force, $\mathbf { F } _ { \nabla p } ,$ is calculated according to the expression:

$$ \mathbf { F } _ { \nabla p } \mathbf { = } \mathbf { - } V _ { p } \nabla \mathbf { p }\tag{3.4} $$

where $V _ { p }$ is the volume of the particle and $\nabla \mathbf { p }$ is the local pressure gradient.

### 3.2. Drag force

Unless specifically stated otherwise, the drag force, $\mathbf { F } _ { D } ,$ acting on the particles is calculated using the definition of the drag coefficient $C _ { D }$ [41] (p. 93):

$$ \mathbf { F } _ { D } { = } { \frac { 1 } { 2 } } C _ { D } \rho _ { f } A ^ { \prime } | \mathbf { u } { - } \mathbf { v } _ { p } | ( \mathbf { u } { - } \mathbf { v } _ { p } )\tag{3.5} $$

where $\mathbf { u } - \mathbf { v } _ { p }$ is the relative velocity between particle and fluid and $A ^ { \prime }$ is the projected particle area in the flow direction.

Various drag correlations based on particle shape (spherical and non-spherical) and particle concentration (dilute or dense flows) are available within the Rocky package for the calculation of the drag coefficient and are presented in sections Dilute flow drag laws (p. 20) and Dense flow drag laws (p. 29).

<!-- page: 20 -->

All correlations use the relative particle Reynolds number, $\mathbf { R e } _ { p } ,$ defined using the particle diameter and the relative particle-fluid velocity according to:

$$ \mathrm { R e } _ { p } = \frac { \rho _ { f } | \mathbf { v } _ { p } - \mathbf { u } |   d _ { p } } { \mu _ { f } }\tag{3.6} $$

#### 3.2.1. Dilute flow drag laws

A collection of correlations for the drag coefficient (drag laws) can be found in the extensive technical literature available on particle-fluid interactions. Some of the most common and validated drag correlations for single particle (dilute flow) are implemented in the Rocky DEM-CFD coupling modules and apply to spherical and non-spherical particles.

#### 3.2.1.1. Schiller & Naumann (1933)

The Schiller & Naumann drag correlation for spherical particles provides the drag coefficient $C _ { D }$ for with a maximum deviation of 5% in relation to experimental data [41] (p. 93). The standard version of the correlation is given by [42] (p. 93):

$$ C_{D}=\frac{24}{\mathrm{Re}_{p}}\left(1+0.15\mathrm{Re}_{p}^{0.687}\right)\tag{3.7} $$

A modification commonly used for inclusion of drag inertial range [42] (p. 93), [43] (p. 93), [44] (p. 93) is given by:

$$ C_{D}=\max\left[\frac{24}{ Re _{p}}\left(1+0.15 Re _{p}^{0.687}\right),0.44\right]\tag{3.8} $$

The modified version of this drag law is implemented in Rocky DEM-CFD coupling, being the recommended drag law to be used for simulations with spherical particles.

#### 3.2.1.2. DallaValle (1948)

The DallaValle drag law [45] (p. 93) also provides the drag coefficient for spherical particles. Its validity range is up to $\mathrm { R e } _ { p } \mathrm { < } 3 0 0 0$ and its main difference to the modified Schiller & Naumann correlation is that it is a continuous function. The DallaValle correlation is defined by:

$$ C_{D}=\left(0.63+\frac{4.8}{\sqrt{ Re _{p}}}\right)^{2}\tag{3.9} $$

#### 3.2.1.3. Morsi and Alexander (1972)

Morsi and Alexander [46] (p. 93) describe a theoretical investigation into the motion of a spherical particle subject to (i) a one-dimensional fluid flow, (ii) an uniform two-dimensional fluid flow about a circular cylinder, and (iii) the fluid flow caused by a lifting aerofoil section. In all three cases the drag of the particle is assumed to vary only with the Reynolds number, and the authors derived the following analytical approximation for the drag coefficient:

$$ C_{D}=\frac{K_{1}}{\mathrm{Re}_{p}}+\frac{K_{2}}{\mathrm{Re}_{p2}}+K_{3}\tag{3.10} $$

<!-- page: 21 -->

where $K _ { 1 } , K _ { 2 }$ and $K _ { 3 ^ { \prime } }$ are constants that the user can set. In Rocky, these correspond to parameters $K _ { 1 } , K _ { 2 }$ and $K _ { 3 }$ available in the Fluent Two-Way Coupling settings when Morsi & Alexander is selected as the Drag Law and Use Defined Constants checkbox is enabled under the Morsi & Alexander section.

Based on experimental data, Morsi & Alexander (1972) also suggest sets of values for the constants of equation Equation 3.10 (p. 20) according to several ranges of $\mathbf { R e } _ { p } ,$ as listed in Table 3.1: Values of constants according to ranges of the Reynolds number as implemented in Rocky. (p. 21) . When Use Defined Constants checkbox is not enabled under the Morsi and Alexander section, Rocky employs the values of Table 3.1: Values of constants according to ranges of the Reynolds number as implemented in Rocky. (p. 21) for the constants $K _ { 1 } , K _ { 2 }$ and $K _ { 3 }$ instead of the user-defined values.

**Note:**

In the original work from Morsi & Alexander (1972), the table of constants stops at Reynolds values up to 50000, remaining undefined at higher values. In the Rocky implementation of this drag law, however, the last line of constants is applied to Reynolds numbers greater than 50000 as well.

Figure 3.1: Comparison of single particle drag laws for dilute flows to experimental data. (p. 22) compares the drag coefficient obtained using equations (Equation 3.8 (p. 20)), (Equation 3.9 (p. 20)) and (Equation 3.10 (p. 20)) to experimental data for spherical particles. It can be seen that the modified version of Schiller & Naumann drag correlation, the DallaValle correlation and the Morsi & Alexander correlation all fit very well into the spherical experimental data.

|  |  |  |  |
|---|---|---|---|
|  | 24.0 | 0 | 0 |
|  | 22.73 | 0.0903 | 3.69 |
|  |  |  |  |
|  | 29.1667 | -3.8889 | 1.222 |
|  |  |  |  |
|  | 46.5 | -116.67 | 0.6167 |
|  |  |  |  |
|  | 98.33 | -2778 | 0.3644 |
|  |  |  |  |
|  | 148.62 | -4.75x10 4 | 0.357 |
|  |  |  |  |
|  | -490.546 | 57.87x10 4 | 0.46 |
|  |  |  |  |
|  | -1662.5 | 5.4167x10 6 | 0.5191 |
|  |  |  |  |

**Note:**

The curve for the Morsi & Alexander correlation was obtained using the coeficient values from Table 3.1: Values of constants according to ranges of the Reynolds number as implemented in Rocky. (p. 21)

<!-- page: 22 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图3.1%20Comparison%20of%20single%20particle%20drag%20laws%20for%20dilute%20flow.jpg)

Figure 3.1: Comparison of single particle drag laws for dilute flows to experimental data.

#### 3.2.1.4. Haider & Levenspiel (1989)

Haider & Levenspiel [47] (p. 93) compiled drag coefficient and terminal velocity experimental data for spherical and non-spherical particles. Then, they developed explicit expressions for both types of particles. For spherical particles, the correlation coefficients have fixed values, whereas for non-spherical values they are dependent on the sphericity, which is defined below.

The unified correlation for both types of particles is given by:

$$ C_{D}=\frac{24}{\mathrm{Re}_{p}}\left(1+A\mathrm{Re}_{p}^{B}\right)+\frac{C}{1+\frac{D}{\mathrm{Re}_{p}}}\tag{3.11} $$

For spherical particles, the values of the coefficients in this correlation are:

$$ \begin{cases}A{=}0.1806 \\B{=}0.6459 \\C{=}0.4251 \\D{=}6880.95\end{cases}\tag{3.12} $$

On the other hand, for non-spherical particles, they are given by the expressions:

<!-- page: 23 -->

$$ \begin{cases}A{=}\exp(2.3288{-}6.4581\phi{+}2.4486\phi^{2}) \\B{=}0.0964{+}0.5565\phi \\C{=}\exp(4.905{-}13.8944\phi{+}18.4222\phi^{2}{-}10.2599\phi^{3}) \\D{=}\exp(1.4681{+}12.2584\phi{-}20.7322\phi^{2}{+}15.8855\phi^{3})\end{cases}\tag{3.13} $$

where $\phi$ is the particles sphericity, defined as:

$$ \phi { = } \frac { A _ { s p h } } { A _ { p } }\tag{3.14} $$

where $A _ { s p h }$ is the surface area of a sphere having the same volume as the particle and $A _ { p }$ is the actual surface area of the particle.

As an illustration of the accuracy of this correlation, presents the comparison of Equation 3.11 (p. 22) with experimental data for spherical and distinct types of non-spherical particles, all with different values of sphericity.

The Haider & Levenspiel drag law the recommended drag law for isometric non-spherical particles and for non-isometric non-spherical particles tolerating some loss of accuracy. The particle sphericity is automatically calculated by Rocky based on the particles shape and size.

#### 3.2.1.5. Ganser (1993)

Ganser [48] (p. 93) showed that both Stokes shape factor and Newtons shape factor are important for the prediction of drag. Stokes shape factor $( K _ { 1 } )$ is defined as the ratio between the drag coefficient of a spherical particle and the drag coefficient for a particle with an arbitrary shape, both in Stokes flow $( \mathrm { R e } _ { p } \ll 1 )$ . Newtons shape factor $( K _ { 2 } )$ is defined as the ratio between the drag coefficient of a particle with an arbitrary shape and the drag coefficient of a spherical particle, both in $\mathrm{Re}_{p}=10000$

Thereby, Ganser developed a simplified drag equation that is a function only of the generalized Reynolds number $\mathrm { R e } _ { p } K _ { 1 } K _ { 2 }$ . This equation, applicable to all shapes and valid for $\mathrm { R e } _ { p } K _ { 1 } K _ { 2 } < 1 0 ^ { 5 }$ is the following:

$$ \frac{C_{D}}{K_{2}}=\frac{24}{\mathrm{Re}_{p}K_{1}K_{2}}\left[1+0.1118\left(\mathrm{Re}_{p}K_{1}K_{2}\right)^{0.6567}\right]+\frac{0.4305}{1+\frac{3305}{\mathrm{Re}_{p}K_{1}K_{2}}}\tag{3.15} $$

The suggested expressions of $K _ { 1 }$ and $K _ { 2 }$ for isometric and non-isometric particles are, respectively, the following:

$$ K _ { 1 } { = } \left( \frac { 1 d _ { p } } { 3 d _ { p } } { + } \frac { 2 } { 3 } \phi ^ { - \frac { 1 } { 2 } } \right) ^ { - 1 } { - } 2 . 2 5 \frac { d _ { p } } { D }\tag{3.16} $$

$$ K _ { 2 } { = } 1 0 ^ { 1 . 8 1 4 8 ( - \log _ { 1 0 } \phi ) ^ { 0 . 5 7 4 3 } }\tag{3.17} $$

<!-- page: 24 -->

where $d _ { n }$ is the diameter of a spherical particle with the same projected area of the actual particle in the direction of the flow, and $d _ { p }$ is the diameter of a spherical particle with the same volume of the actual particle, and is the diameter of the container.

This correlation calculates both the Stokes and Newton parameters, considering the effects of shape and alignment of the particle with the flow field to compute the drag coefficient. This is a more accurate (but also more computationally expensive) option.

#### 3.2.2. Fiber drag laws

#### 3.2.2.1. Marheineke & Wegener (2011)

The Marheineke and Wegener drag law [49] (p. 93) is applied exclusively to particles based on the sphero-cylinder shape, i.e., straight and custom fibers, both rigid and flexible. Unlike other drag laws available in Rocky, the drag law is not based on Equation 3.5 (p. 19) , because in its formulation it is necessary to consider separately the normal and tangential components of the drag in relation to the cylinder axis.

**Note:**

Regardless of the drag law selected in the Rocky UI, if a simulation contains particles based on the sphero-cylinder shape, the Marheineke & Wegener drag law always will be applied to them. Any other non-sphero-cylinder particle in the same simulation will still obey the drag law selected in the UI.

Let's consider the sphero-cylinder shown in Figure 3.2: Schematic depiction of some parameters considered in the drag law. (p. 25), which can be either a whole sphero-cylinder particle, a segment of a rigid custom fiber, or an element of a flexible fiber (straight or custom). The relevant geometric parameters are the diameter $d _ { p } ,$ the length , and the tangential unit vector , which is a unit vector parallel to the sphero-cylinder axis.

**Note:**

When considering the sphero-cylinder length, the hemispherical caps are disregarded, since the Marheineke & Wegener drag law takes into account only the cylindrical surface of slender fibers.

<!-- page: 25 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图3.2%20Schematic%20depiction%20of%20some%20parameters%20considered%20in%20th.jpg)

Figure 3.2: Schematic depiction of some parameters considered in the drag law.

For application in the formulation of the drag law, the relative velocity of the flow in relation to the sphero-cylinder is defined as:

$$ \mathbf { u } ^ { r e l } { = } \mathbf { u } { - } \mathbf { v } _ { p }\tag{3.18} $$

where is the unperturbed flow velocity, while $\mathbf { v } _ { p }$ is the velocity of the geometric center of the sphero-cylinder. The tangential and normal components of this velocity are given, respectively, by:

$$ u _ { \tau } ^ { r e l } { = } \mathbf { u } ^ { r e l } { \cdot } \mathbf { \hat { \tau } }\tag{3.19} $$

$$ u _ { \tau } ^ { r e l } { = } \left| \mathbf { u } ^ { r e l } { - } u _ { \tau } ^ { r e l } { \mathbf { \hat { \tau } } } \right|\tag{3.20} $$

The tangential component is parallel to the sphero-cylinder axis, while the normal component is parallel to a plane $\mathbb { N } ,$ orthogonal to that axis. The unit vector in the normal direction will be given by:

$$ \mathbf { \hat { n } } \mathbf { = } \frac { u ^ { r e l } \mathbf { - } u _ { \tau } ^ { r e l } \mathbf { \hat { \tau } } } { u _ { n } ^ { r e l } }\tag{3.21} $$

Marheineke and Wegener proved the so-called independence principle for the stationary flow around a circular cylinder [49] (p. 93), which states that the normal component of the drag force is independent of the tangential velocity, while the tangential component of the drag force varies linearly with the tangential velocity. This allowed them to formulate the drag force per unit length over an infinite circular cylinder as:

$$ { \bf F } _ { D } { = } \rho _ { f } d _ { p } u _ { n } ^ { r e l } \big ( \: C _ { D , n } u _ { n } ^ { r e l } { \bf \hat { n } } { + } C _ { D , \tau } u _ { \tau } ^ { r e l } { \bf \hat { \tau } } \big )\tag{3.22} $$

<!-- page: 26 -->

where $C _ { D , n }$ and $C _ { D , \tau }$ are the drag coefficients for the normal and tangential directions, respectively. Both coefficients are functions of the Reynolds number based on the normal component of the velocity, defined as:

**Note:**

For near-tangential flow, they depend also on the slenderness ratio, as described below.

$$ \mathrm { R e } _ { n } { = } \frac { \rho _ { f }   u _ { n } ^ { r e l }   d _ { p } } { \mu _ { f } }\tag{3.23} $$

Marheineke and Wegener arranged several correlations from other authors as continuously differentiable piecewise expressions for the drag coefficients, each one valid for a specific flow regime. Some of those correlations were obtained using analytical methods, while others are based on results from numerical simulations or on heuristic arguments. In order to write the piecewise expressions in a unified way, it is convenient to define the so-called resistance coefficients:

$$ r _ { D , Y } { = } \operatorname { R e } _ { n } C _ { D , Y } \quad { \mathrm { f o r ~ } } Y { = } n , \tau\tag{3.24} $$

Introducing them equation Equation 3.22 (p. 25), further reduces to:

$$ \mathbf { F } _ { D } ^ { ' } \mathbf { = } \mu _ { f } ^ { } ( r _ { D , n } ~ u _ { n } ^ { r e l } ~ \mathbf { \hat { n } + } r _ { D , \tau } ~ u _ { n } ^ { r e l } \mathbf { \hat { \tau } } )\tag{3.25} $$

The correlations provided by Marheineke and Wegener can be then written as:

$$ r _ { D , Y } { = } \left\{ \begin{aligned} & { { } { \sum } _ { k = 0 } ^ { 3 } S _ { Y , k } \mathrm { R e } _ { n } ^ { k } \quad } & { \mathrm { R e } _ { n } { \leq } a _ { 0 } } \\ & { { } \Psi _ { Y } ( \mathrm { R e } _ { n } ) \quad } & { a 0 { < } \mathrm { R e } _ { n } { \leq } 0 . 1 } \\ & { { } \mathrm { R e } _ { n } \mathrm { e x p } ( { \sum } _ { k = 0 } ^ { 3 } \alpha _ { r , k } I n ^ { k } \mathrm { R e } _ { n } ) \quad } & { 0 . 1 { < } \mathrm { R e } _ { n } { \leq } 1 0 0 } \\ & { { } \theta _ { r } ( \mathrm { R e } _ { n } ) \quad } & { \mathrm { R e } _ { n } { > } 1 0 0 } \end{aligned} \right.\tag{3.26} $$

The function $\theta _ { Y }$ valid for the is given by:

$$ \theta_{n}(\mathrm{Re}_{n}) = \mathrm{Re}_{n}(\frac{2}{\sqrt{\mathrm{Re}_{n}}} + 0.5)\tag{3.27} $$

while the one for $\gamma { = } \tau$ is defined as:

$$ \theta _ { \tau } ( \mathrm { R e } _ { n } ) { = } 2 \sqrt { \mathrm { R e } _ { n } }\tag{3.28} $$

Similarly, the function $\psi _ { \gamma }$ for the normal direction is defined by the expression:

$$ \Psi_{n}(\mathrm{Re}_{n}) = \frac{4\pi}{2S}\left(1 - \frac{S^{2} - \frac{1}{2}S + \frac{5}{16}}{32S}\mathrm{Re}_{n}^{2}\right)\tag{3.29} $$

while the equivalent expression for the tangential direction is:

<!-- page: 27 -->

$$ \Psi _ { \tau } ( \mathrm { R e } _ { n } ) = \frac { 4 \pi } { 2 S - 1 } \left( 1 - \frac { 2 S ^ { 2 } - 2 S + 1 } { 1 6 ( 2 S - 1 ) } \mathrm { R e } _ { n } ^ { 2 } \right)\tag{3.30} $$

where the parameter $S$ is defined as:

$$ S = 2.0022 - \ln( Re _n)\tag{3.31} $$

The values of the coefficients for the correlations valid for $0.1 < \mathrm{Re}_n \leq 100$ are listed on Table 3.2: Coefficient values for the correlations (valid on $0.1 < \mathrm{Re}_n \leq 100 (p.27)$ . On the other hand, the coefficients for the correlations valid for $\mathbf { R e } _ { n } { \leq } a _ { 0 }$ are defined in a way that the resistance coefficients converge asymptotically to the values predicted by the Stokes theory for slender bodies, as $\mathbf { R e } _ { n } { \rightarrow } 0$ Those values are given by:

**Note:**

This will happen, for instance, in cases in which the flow is parallel or near parallel to the sphero-cylinder axis.

$$ r _ { n , S } = \frac { 4 \pi } { \ln \left( \frac { 4 } { \delta } \right) } - \frac { \pi } { \ln ^ { 2 } \left( \frac { 4 } { \delta } \right) }\tag{3.32} $$

$$ r _ { \tau , S } = \frac { 2 \pi } { \ln \left( \frac { 4 } { \delta } \right) } - \frac { \frac { \pi } { 2 } } { \ln ^ { 2 } \left( \frac { 4 } { \delta } \right) }\tag{3.33} $$

Table 3.2: Coefficient values for the correlations (valid on 0.1 < \mathrm{Re}_n \leq 100

|  |  |  |
|---|---|---|
| 0 | 1.6911 | 1.1552 |
| 1 |  |  |
|  |  |  |
|  |  |  |
| 2 |  |  |
|  |  |  |
| 3 |  |  |
|  |  |  |

where $\delta$ is the slenderness ratio, defined as:

$$ \delta { = } \frac { d _ { p } } { \ell }\tag{3.34} $$

The coefficients $S _ { \gamma , k }$ that lead to a smooth transition between the portions valid on $a _ { 0 } < \mathrm { R e } _ { n } \le 0 . 1$ and the asymptotic values for $\mathbf { R e } _ { n } { \rightarrow } \mathbf { 0 }$ are the following:

$$ S _ { \gamma , k } { = } \left\{ \begin{aligned} & { { } r _ { \gamma , S } } & { k { = } 0 } \\ & { { } 0 } & { k { = } 1 } \\ & { { } \left( 3 \varPsi _ { \gamma } ( a _ { 0 } ) { - } a _ { 0 } \varPsi _ { \gamma } ^ { \prime } ( a _ { 0 } ) { - } 3 r _ { \gamma , S } \right) \bigr / a _ { 0 } ^ { 2 } } & { k { = } 2 } \\ & { { } \left( - 2 \varPsi _ { \gamma } ( a _ { 0 } ) { - } a _ { 0 } \varPsi _ { \gamma } ^ { \prime } ( a _ { 0 } ) { + } 2 r _ { \gamma , S } \right) \bigr / a _ { 0 } ^ { 3 } } & { k { = } 3 } \end{aligned} \right.\tag{3.35} $$

<!-- page: 28 -->

Finally, the position of the transition point depends also on the slenderness ratio through the value of $r _ { n , S } ;$

$$ a_{0}=2\exp\left(2.0022-\frac{4\pi}{r_{n,S}}\right)\tag{3.36} $$

Marheineke and Wegener point out that in order to locate the transition point in the low Reynolds number regime, the condition $a _ { 0 } { < } 0 . 1$ must be fulfilled. This implies that the previous equations are valid only for .

**Note:**

However, in Rocky if the actual slenderness ratio happens to be larger than 0.035, all calculations are performed setting .

As an illustration, Figure 3.3: Drag resistance in the normal direction, according to the drag law. (p. 28) and Figure 3.4: Drag resistance in the tangential direction, according to the drag law. (p. 29) show plots of for the normal and tangential directions, respectively. In those plots, 4 possible curves are shown in the low Reynolds number regime, for 4 different values of the slenderness ratio.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图3.3%20Drag%20resistance%20in%20the%20normal%20direction,%20according%20to%20t.jpg)

Figure 3.3: Drag resistance in the normal direction, according to the drag law.

<!-- page: 29 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图3.4%20Drag%20resistance%20in%20the%20tangential%20direction,%20according.jpg)

Figure 3.4: Drag resistance in the tangential direction, according to the drag law.

#### 3.2.3. Dense flow drag laws

The drag laws presented in section Dilute flow drag laws (p. 20) were developed (generally) for a single particle in an infinite medium and can be applied for collections of particles as long as the criteria for dilute flow is satisfied [44] (p. 93).

For a dense flow of particles, different drag laws must be used. Some of these dense flow drag laws are corrections over the single particle drag laws based on fluid volume fraction $( \alpha _ { f } )$ . Others are completely independent equations.

#### 3.2.3.1.Wen & Yu (1966)

For a relatively low particle concentration $( \alpha _ { s } < 0 . 2 )$ , Wen and Yu [50] (p. 93) developed a drag correlation based on a series of experiments on fluidized beds conducted by Gidaspow [51] (p. 93). This correlation is presented in terms of a correction (based on fluid volume fraction) of the Schiller & Naumann correlation, using a superficial velocity relative to the particles Reynolds number. The corresponding mathematical expression is [43] (p. 93):

$$ C_{D}=\alpha_{f}^{-1.65}\max\left\{\frac{24}{\alpha_{f}\mathrm{Re}_{p}}\left[1+0.15\left(\alpha_{f}\mathrm{Re}_{p}\right)^{0.687}\right]\right\}\tag{3.37} $$

<!-- page: 30 -->

#### 3.2.3.2. Ergun (1952)

Ergun [52] (p. 93) studied the pressure losses accompanying the flow of fluids through columns packed with granular material, and found that they are caused by simultaneous kinetic and viscous energy losses according to:

$$ \frac { \varDelta p } { L } { = } 1 5 0 \frac { \alpha _ { S } ^ { 2 } \mu _ { f } ^ { } \mu _ { s } ^ { } } { \alpha _ { f } ^ { 3 } \bar { d } _ { p } ^ { 2 } } { + } 1 . 7 5 \frac { \alpha _ { S } ^ { } p _ { f } ^ { } \mu _ { S } ^ { 2 } } { \alpha _ { f } ^ { 3 } \bar { d } _ { p } ^ { 2 } }\tag{3.38} $$

where $\varDelta p$ is the pressure loss suffered by a fluid that flows though a bed of granular material with height $L , u _ { s } ,$ is the superficial relative velocity of the fluid in the direction of the flow and $\bar { d } _ { p }$ is the effective diameter of the particles of the bed.

Equation 3.38 (p. 30) conforms well to relatively high particle concentrations $( \alpha _ { s } \geq 0 . 2 )$ up to the maximum packing limit (usually 60 to 70%). It also applies to many types of fluid flow through packed arrangements up to the minimum fluidization condition [52] (p. 93), particularly: gas flow through crushed porous solids, fluid flow through beds of nonporous solids, and fluid flow through solids having uniform geometric shapes.

**Note:**

In his work, Ergun (1952) confirmed experimentally only the flow of gas through porous solids.

Some authors [51] (p. 93) and [42] (p. 93) assume the effective diameter in Equation 3.38 (p. 30) as:

$$ \bar { d } _ { p } { = } d _ { p } \phi\tag{3.39} $$

Where $\phi$ is the particle sphericity according to Equation 3.14 (p. 23) . Assuming a uniform flow of a weightless gas through a fixed homogeneous bed of spherical particles and considering $\alpha _ { f } ( u - v )$ the Ergun drag coefficient is deduced from Equation 2.6 (p. 17), Equation 3.38 (p. 30) and Equation 3.39 (p. 30) as:

$$ C_{D}=\frac{200\alpha_{S}}{\alpha_{f}\phi^{2} Re }+\frac{7}{3\phi}\tag{3.40} $$

#### 3.2.3.3. Gidaspow, Bezburuah & Ding (1992)

Gidaspow, Bezburuah & Ding [53] (p. 93) have developed a simple connection between the Wen & Yu and Ergun correlations to represent the complete range of solids volume fraction in a single drag law, by simply applying each law over its valid range. The Gidaspow, Bezburuah & Ding correlation is then given by:

$$ C _ { D } { = } \left\{ \begin{aligned} & \frac { \frac { 2 4 } { \alpha _ { f } \mathsf { R e } _ { p } } \left[ 1 { + } 0 . 1 5 ( \alpha _ { f } \mathsf { R e } _ { p } ) ^ { 0 . 6 8 7 } \right] \alpha _ { f } ^ { - 1 . 6 5 } } & & { \alpha _ { f } { > } 0 . 8 ;   \alpha _ { f } \mathsf { R e } _ { p } { < } 1 0 0 0 } \\ & { 0 . 4 4 \alpha _ { f } ^ { - 1 . 6 5 } } & & { \alpha _ { f } { > } 0 . 8 ;   \alpha _ { f } \mathsf { R e } _ { p } { \geq } 1 0 0 0 } \\ & { 1 2 3 1 2 3 } \\ & { 2 0 0 \frac { \alpha _ { s } } { \alpha _ { f } \phi ^ { 2 } \mathsf { R e } } { + } \frac { 7 } { 3 \phi } } & & { \alpha _ { f } { \leq } 0 . 8 } \end{aligned} \right.\tag{3.41} $$

<!-- page: 31 -->

#### 3.2.3.4. Huilin & Gidaspow (2003)

The Gidaspow, Bezburuah & Ding drag correlation covers the entire range of solids (particle phase) volume fraction (from 0 up to the maximum packing limit) but presents a discontinuity at the point $\alpha _ { f } { = } 0 . 8$ . To make the transition between the Wen & Yu and Ergun correlations in a smoother way, Huilin & Gidazpow [37] (p. 93) have applied a blending function to promote the connection based on the fluid volume fraction. The final drag correlation is given by:

$$ C _ { D _ { H u i l l i n \& G i d a s p o w } } = \psi C _ { D _ { E r g u n } } + ( 1 - \psi ) C _ { D _ { W e n \& Y u } }\tag{3.42} $$

The blending parameter is defined as a function of the fluid volume fraction, $\alpha _ { f }$ , given by:

$$ \psi { = } \frac { 1 } { \pi } \arctan [ 1 5 0 { \cdot } 1 . 7 5 ( 0 . 8 { - } \alpha _ { f } ) ] + 0 . 5\tag{3.43} $$

#### 3.2.3.5. Di Felice (1994)

Using experimental data, correlations from previous works and analytical results, Di Felice [36] (p. 92) derived a correction function for the DallaValle (1948) single particle drag coefficient in order to consider the case of dense particle flows. The correlation is given by:

$$ C _ { D } { = } C _ { D _ { 0 } } \alpha _ { f } ^ { 2 { - } \varsigma }\tag{3.44} $$

where $C _ { D _ { 0 } }$ is the drag coefficient for a single particle, also calculated using the particles Reynolds number based on the superficial relative velocity.

The exponent in Equation 3.44 (p. 31) is calculated by means of:

$$ \varsigma = 3.7 - 0.65 \exp \left\{ - \frac{1}{2} \left[ 1.5 - \log_{10} \left( \alpha_f  Re _p \right) \right]^2 \right\}\tag{3.45} $$

#### 3.2.3.6. Parameterized Syamlal AMP O'Brien

Using previous studies on the relationship of the terminal velocity of isolated particles with the hindered terminal velocity of concentrated particles, Syamlal and O'Brien [35] (p. 92) [34] (p. 92) originally defined a drag coefficient formula for dense particle flows. The formula reduces to the DallaValle (1948) single-particle drag coefficient when the fluid volume fraction is equal to one.

The authors showed that terminal settling conditions estimated by the formula compares well with experimental data [35] (p. 92) for Reynolds numbers greater than 10. For smaller Reynolds numbers, however, Syamlal and O'Brien (1987) tends to over-predict the Reynolds number.

**Note:**

The data are for spherical particles or sand being fluidized by water, air or nitrogen covering a wide range of conditions usually encountered in fluidized beds.

The parameterized Syamlal and O'Brien model implemented in Rocky is an enhancement of Syamlal and O'Brien (1987) in which two constants of the model are replaced by user-defined parameters. When these parameters are adjusted based on the fluid properties and the expected minimum

<!-- page: 32 -->

fluidization velocity, the parameterized Syamlal and O'Brien model may overcome the tendency of Syamlal and O'Brien (1987) to over-predict bed expansion [44] (p. 93).

The Syamlal and O'Brien drag coefficient is defined as:

$$ C _ { D } { = } \frac { \alpha _ { f } } { \vartheta ^ { 2 } } C _ { D , s }\tag{3.46} $$

where $C _ { D , s }$ is the single particle drag coefficient, $\alpha _ { f }$ is the fluid volume fraction and $\vartheta ,$ the terminal velocity ratio.

In Equation 3.46 (p. 32), the single particle drag coefficient has the same formula as the one proposed by DallaValle in but, instead of using the particle Reynolds number directly on the correlation, the ratio of the particle Reynolds number over the terminal velocity ratio is applied:

$$ C_{D,s} = \left(0.63 + \frac{4.8}{\sqrt{\frac{ Re _p}{\vartheta}}}\right)^2\tag{3.47} $$

The terminal velocity ratio is the ratio of the settling fluid velocity of a dense system to that of a single particle and is computed as:

$$ \vartheta = 0.5\left[A - 0.06\mathrm{Re}_{p} + \sqrt{0.0036\mathrm{Re}_{p} + 0.12\mathrm{Re}_{p}(2B - A) + A^{2}}\right]\tag{3.48} $$

In Equation 3.48 (p. 32), A and B are functions of the fluid volume fraction:

$$ A { = } \alpha _ { f ^ { 4 . 1 4 } }\tag{3.49} $$

$$ B { = } \left\{ \begin{aligned} & c _ { 1 } \alpha _ { f ^ { 1 . 2 8 } } , \alpha _ { f } { \leq } 0 . 8 5 \\ & \alpha _ { f ^ { d _ { 1 } } } \quad , \alpha _ { f } { > } 0 . 8 5 \end{aligned} \right.\tag{3.50} $$

where $c _ { 1 }$ and $d _ { 1 }$ are parameters of the model that must be defined by the user. In Rocky, these are accessible through inputs $c _ { 1 }$ and $d _ { 1 }$ in the Fluent Two-Way Coupling settings when Syamlal and O'Brien is selected as the drag law.

**Note:**

If $c _ { 1 } { = } 0 . 8$ and $d _ { 1 } { = } 2 . 6 5$ , theparameterized Syamlal & O'Brien modelis equivalent to the original Syamlal & O'Brien (1987) model.

The parameters $c _ { 1 }$ and $d _ { 1 }$ are commonly used to adjust the minimum fluidization velocity at the minimum fluidization condition in simulations of fluidized beds. If the user desires B to be continuous at $\alpha _ { f } { = } 0 . 8 5$ in Equation 3.50 (p. 32), the following relationship between $c _ { 1 }$ and $d _ { 1 }$ must be respected:

$$ d_{1}=1.28+\frac{\log_{10}c_{1}}{\log_{10}0.85}\tag{3.51} $$

<!-- page: 33 -->

#### 3.2.3.7. Hill-Koch (2001)

The combination of the Ergun and Wen & Yu equations is a widely used drag model, where the latter law should be automatically selected when the local porosity exceeds 0.8, as recommended by Gera et al [33] (p. 92). and Kuipers et al. [32] (p. 92). However, Koch and Hill [31] (p. 92) described large discrepancies of this drag model combination after performing Lattice Boltzmann (LBM) simulations. This issue occurs especially for low porosities (below 0.8) and at higher Reynolds numbers. Therefore the Hill-Koch drag correlation is a discontinuous function that switches the correlation depending on the porosity field $( \alpha _ { f } )$ as written below:

$$ C _ { D } = \frac { 4 } { 3 } \left[ \frac { \alpha _ { f } ( 1 - \alpha _ { f } ) A ( \alpha _ { f } ) } { \mathrm { R e } } + \alpha _ { f } B ( \alpha _ { f } ) \right]\tag{3.52} $$

where $C _ { D }$ is the drag coefficient, and $A ( \alpha _ { f } )$ and $B ( \alpha _ { f } )$ are coefficients that depend on the porosity given by:

$$ A ( \alpha _ { f } )   =   \left\{   \begin{array} { l l } { \frac { 1 8 \alpha _ { f } ^ { 3 } } { \left( 1   -   \alpha _ { f } \right) } \left[ \frac { 1   +   \frac { 3 } { \sqrt { 2 } }   +   \frac { 1 3 5 } { 6 4 } \left( 1   -   \alpha _ { f } \right)   \ln \left( 1   -   \alpha _ { f } \right)   +   1 7 . 1 4 \left( 1   -   \alpha _ { f } \right) } { 1   +   0 . 6 8 1 \left( 1   -   \alpha _ { f } \right)   -   8 . 4 8 \left( 1   -   \alpha _ { f } \right) ^ { 2 }   +   8 . 1 6 \left( 1   -   \alpha _ { f } \right) ^ { 3 } } \right] , } & { \alpha _ { f }   \geq   0 . 6 } \\ & { \quad 1 8 0 . 0 , \quad \alpha _ { f }   <   0 . 6 } \end{array} \right.\tag{3.53} $$

$$ B ( \alpha _ { f } ) { = } 0 . 6 0 5 7 \left( 1 { - } \alpha _ { f } \right) ^ { 2 } { + } 1 . 9 0 8 \left( 1 { - } \alpha _ { f } \right) \alpha _ { f } ^ { 2 } { + } \frac { 0 . 2 0 9 } { \alpha _ { f } ^ { 3 } }\tag{3.54} $$

where the threshold porosity transition $\alpha _ { f }$ in the Hill-Koch 2001 model is chosen to be 0.6.

#### 3.2.3.8. Hill-Koch-Ladd (2006)

One of the problems with the Hill-Koch 2001 correlation is the discontinuity regarding the porosity field $\alpha _ { f } .$ . In 2006, Benyahia et al. [30] (p. 92) proposed an extension of the Hill-Koch model such that the drag coefficient is described by a continuous function of the porosity field $\alpha _ { f }$ and the relative Reynolds number . The numerical experiments conducted by Benyahia et al. makes the extended Hill-Koch-Ladd 2006 law valid for large ranges of and $\alpha _ { f } ,$ especially in fluid flow regimes found commonly in fixed-bed reactors. The model switches between optimal representation of drag correlation; however, due its construction, it does not present abrupt transitions in the drag coefficient calculation. For those cases, the original Koch and Hill [29] (p. 92) correlation is a more appropriate choice. The drag coefficient is calculated by the following expression:

$$ C_{D}=\frac{12\alpha_{f}^{2}F(\mathrm{Re},\alpha_{f})}{\alpha_{f}\mathrm{Re}}\tag{3.55} $$

where the function $F ( \mathbf { R e } , \alpha _ { f } )$ changes according to Reynolds and porosity $\alpha _ { f } ;$

$$ F { = } \left\{ \begin{aligned} & F _ { 2 } { + } F _ { 2 } \alpha _ { f } \mathrm { R e } \quad & \alpha _ { f } { < } 0 . 9 9 ;   \alpha _ { f } \mathrm { R e } { > } \mathrm { R e } _ { c r i t 1 } \big ( \alpha _ { f } \big ) \\ & F _ { 0 } { + } F _ { 1 } \big ( \alpha _ { f } \mathrm { R e } \big ) ^ { 2 } \quad & \alpha _ { f } { < } 0 . 9 9 ;   \alpha _ { f } \mathrm { R e } { \leq } \mathrm { R e } _ { c r i t 1 } \big ( \alpha _ { f } \big ) \\ & F _ { 2 } { + } F _ { 3 } \alpha _ { f } \mathrm { R e } \quad & \alpha _ { f } { \geq } 0 . 9 9 ;   \alpha _ { f } \mathrm { R e } { > } \mathrm { R e } _ { c r i t 2 } \big ( \alpha _ { f } \big ) \\ & 1 { + } \frac { 3 } { 8 } \alpha _ { f } \mathrm { R e } \quad & \alpha _ { f } { \geq } 0 . 9 9 ;   \alpha _ { f } \mathrm { R e } { \leq } \mathrm { R e } _ { c r i t 1 } \big ( \alpha _ { f } \big ) \end{aligned} \right.\tag{3.56} $$

<!-- page: 34 -->

where the coefficients $\boldsymbol { F } _ { 0 } \boldsymbol { , } \boldsymbol { F } _ { 1 } \boldsymbol { , } \boldsymbol { F } _ { 2 } \boldsymbol { , } \boldsymbol { F } _ { 3 } \boldsymbol { , }$ and the Reynolds criteria limits $\mathbf { R e } _ { c r i t 1 }$ and $\mathbf { R e } _ { c r i t 2 }$ are given by:

$$ F_{0}{=}\left\{\begin{matrix}\left(1{-}\omega\right)\left(\frac{1{+}3\sqrt{\alpha_{s}/2}{+}(135/64)\alpha_{s}{\ln}\alpha_{s}{+}17.89\alpha_{s}}{1{+}0.681\alpha_{s}{-}11.03\alpha_{s}^{2}{+}15.41\alpha_{s}^{3}}\right){+}\omega\left(10\frac{\alpha}{\alpha_{f}^{3}}\right)&0.01{\leq}\alpha_{s}{\leq}0.4\\10\frac{\alpha}{\alpha_{f}^{3}}&\alpha_{s}{>}0.4\end{matrix}\right.\tag{3.57} $$

$$ F _ { 1 } { = } \left\{ \begin{aligned} & \frac { \sqrt { 2 } } { { } ^ { 4 0 \sqrt { \alpha _ { s } } } } & 0 . 0 1 { \leq } & \alpha _ { s } { \leq } 0 . 1 \\ & 0 . 1 1 { + } 0 . 0 0 0 5 1 e ^ { 1 1 . 6 _ { \alpha _ { s } } } & \alpha _ { s } { \leq } & 0 . 1 \end{aligned} \right.\tag{3.58} $$

$$ F _ { 2 } { = } \left\{ \begin{aligned} & { { } ( 1 { - } \omega ) \left( \frac { 1 { + } 3 \sqrt { \alpha _ { s } / 2 } { * } ( 1 3 5 / 6 4 ) \alpha _ { s } { \ln } \alpha _ { s } { + } 1 7 . 8 9 \alpha _ { s } } { 1 { + } 0 . 6 8 1 \alpha _ { s } { - } 1 1 . 0 3 \alpha _ { s } ^ { 2 } { + } 1 5 . 4 1 \alpha _ { s } ^ { 3 } } \right) { + } \omega \Big ( 1 0 \frac { \alpha } { \alpha _ { f } ^ { 3 } } \Big ) \quad } & { \alpha _ { s } { \leq } 0 . 4 } \\ & { { } 1 0 \frac { \alpha } { \alpha _ { f } ^ { 3 } } \quad } & { \alpha _ { s } { > } 0 . 4 } \end{aligned} \right.\tag{3.59} $$

$$ F_{3}=\left\{\begin{aligned}&0.9351\alpha_{S}+0.03667 & \alpha_{S}<&0.0953 \\&0.0673+0.212\alpha_{S}+&\frac{0.0232}{\alpha_{f}^{5}} & \alpha_{S}\geq&0.0953\end{aligned}\right.\tag{3.60} $$

$$ \scriptstyle \omega = e ^ { - 1 0 ^ { \frac { ( 0 . 4 - \alpha _ { s } ) } { \alpha _ { s } } } } \atop \alpha _ { s } = 1 - \alpha _ { f }\tag{3.61} $$

$$ \mathrm{Re}_{c r i t 1}=\frac{F_{3}+\sqrt{F_{3}^{2}-4 F_{1}\left(F_{0}-F_{2}\right)}}{2 F_{1}}\tag{3.62} $$

$$ \mathrm { R e } _ { c r i t 2 } { = } \frac { F _ { 2 } { - } 1 } { \frac { 3 } { 8 } { - } F _ { 3 } }\tag{3.63} $$

where $\alpha _ { S }$ is the solid volume fraction and is a weight function required by $F _ { 0 }$ and $F _ { 2 } .$

#### 3.2.3.9. Comparison of dense flow drag laws

A comparison among all drag laws for dense flows is presented in Figure 3.5: Comparison of dense flow drag laws for $\alpha_{f}=0.4\ (p.35)$ for a constant fluid volume fraction of $\alpha _ { f } { = } 0 . 4$ . At this value of the volume fraction all correlations seem to match, but one must consider the differences when varying the fluid volume fraction as well.

<!-- page: 35 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图3.5%20Comparison%20of%20dense%20flow%20drag%20laws%20for%20·alpha%20_%20·%20f.jpg)

Figure 3.5: Comparison of dense flow drag laws for \alpha _ { f } { = } 0 . 4

<!-- page: 36 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图3.6%20Comparison%20of%20dense%20flow%20drag%20laws%20for%20·mathrm·Re·_·p·=.jpg)

Figure 3.6: Comparison of dense flow drag laws for \mathrm{Re}_{p}=1000\ (p.36) shows the variation of these same laws for a fixed \mathrm { R e } _ { p } { = } 1 0 0 0 and a varying fluid volume fraction. The variances are significant and may generate considerable differences in overall particle-fluid interactions during simulations.

### 3.3.Virtual mass force

The virtual mass force is caused by the fact that when the particle accelerates it drags some of the surrounding mass of the fluid. This mass portion is supposed to attain the particle velocity, resulting in a virtual increase in the particle mass. This force is significant when the density of the fluid phase is similar or higher than the density of the particles, such as in light particles flowing in water.

The virtual mass force is defined by the expression:

$$ \mathbf { F } _ { \mathrm { V M } }   =   C _ { \mathrm { V M } } \rho _ { f } V _ { P } \mathbf { a } _ { r }\tag{3.64} $$

where $C _ { \mathsf { V M } } \rho _ { f } V _ { p }$ represents the mass of fluid displaced by the particle, whereas $\mathbf { a } _ { r }$ is the relative acceleration. The virtual mass coefficient, $C _ { \mathrm { V M } } ,$ represents the particle volume of displaced fluid that contributes to the effective virtual mass of the particle, in terms of a fraction of the particle volume.

<!-- page: 37 -->

The theoretical value of $C _ { \mathrm { V M } }$ for a sphere in an infinite medium is 0.5. However, for higher particle volume fractions, particles interaction effects become important, increasing the fluid mass displaced. In general, it depends on particle shape and particle concentration.

#### 3.3.1.Virtual mass models

Three models are currently implemented in Rocky DEM-CFD coupling and are described in the following sections.

#### 3.3.1.1. Constant value

As already mentioned, the theoretical value for $C _ { \mathrm { V M } }$ for a sphere in an infinite medium is 0.5. So, when the constant value option is chosen the virtual mass coefficient is set with that value:

$$ C _ { \mathrm { V M } } { = } 0 . 5\tag{3.65} $$

#### 3.3.1.2. Ishii & Mishima (1984)

Ishii & Mishima [28] (p. 92) calculated the virtual mass coefficient as a function of the volume fraction of the fluid phase, according to the expression: $C _ { \mathrm { V M } } { = } \frac { 2 { - } \alpha _ { f } } { 2 \alpha _ { f } }$

#### 3.3.1.3. Paladino (2005)

Paladino [27] (p. 92) suggested a virtual mass coefficient as a function of the volume fraction of the fluid phase. This model showed results for the differential pressure in excellent agreement with experimental data published by Lewis and Davidson [26] (p. 92). The Paladino virtual mass coefficient is given by:

$$ C_{VM}=1.5-\alpha_{f}\tag{3.66} $$

Figure 3.7: Comparison of virtual mass models as the volume fraction of the solid phase varies. (p. 38) compares the behavior of each virtual mass model with the increase of the solid phase volume fraction.

<!-- page: 38 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图3.7%20Comparison%20of%20virtual%20mass%20models%20as%20the%20volume%20fractio.jpg)

Figure 3.7: Comparison of virtual mass models as the volume fraction of the solid phase varies.

### 3.4. Lift force

The lift force, $\mathbb { F } _ { L } ,$ is a force transversal to the direction of the relative velocity between particle and fluid velocities. This force is generated by a series of factors, the most common are fluid velocity gradients or a rotating particle that generates different pressure values at the sides of the particle. In most cases, the lift force is insignificant compared to the drag force, so there is no reason to include this extra term. If the lift force is significant (for example, if the phases separate quickly), it may be appropriate to include this term.

The lift force is usually calculated based on the lift coefficient $C _ { L } ,$ and uses a cross product between the relative velocity and the curl of the velocity, which naturally provides the force direction, as can be seen in the following equation:

$$ \mathbf { F } _ { L } \mathbf { = } C _ { L } \boldsymbol { \rho } _ { f } V _ { p } \mathbf { u } ^ { r e l } \mathbf { \times } \left( \nabla \mathbf { \times } \mathbf { u } \right)\tag{3.67} $$

where $\mathbf { F } _ { L }$ is the actual lift force, $V _ { p }$ is the particle volume, $\mathbf { u } ^ { r e l }$ is the relative velocity between fluid and particle and $\rho _ { f }$ is the density of the fluid.

<!-- page: 39 -->

The value of the lift coefficient, $C _ { L } ,$ is generally calculated from correlations derived from experimental data or analytical/numerical solutions. The available laws for the calculation of the lift force coefficient in Rocky are detailed in the following sections.

#### 3.4.1. Lift laws

In all lift force laws supported by Rocky DEM-CFD coupling, the common factors in the definition of the correlations are the usual Reynolds number based on the relative velocity between the particle and fluid $\mathbf { R e } _ { p } )$ as given by equation Equation 3.6 (p. 20) , and the vorticity Reynolds number $\mathbf { R e } _ { \Omega }$ given by:

$$ \mathrm { R e } _ { \Omega } { = } \frac { \rho _ { f } | \nabla { \times } \mathbf { u } | d _ { p } ^ { 2 } } { \mu _ { f } }\tag{3.68} $$

as well as the particle's rotational Reynolds number $\left( \mathbf { R e } _ { \omega } \right)$ defined as:

$$ \mathrm { R e } _ { \omega } = \frac { \rho _ { f } | \omega _ { p } | d _ { p } ^ { 2 } } { \mu _ { f } }\tag{3.69} $$

where $\mathbf { \omega } _ { p }$ is the particle angular velocity vector.

It is common to consider the ratio of $\mathrm { R e } _ { p }$ and $\mathbf { R e } _ { \omega } ,$ and it is usually expressed in terms of a variable , defined as:

$$ \chi { = } \frac { \mathrm { { 1 R e } _ { \Omega } } } { \mathrm { { 2 R e } _ { p } } }\tag{3.70} $$

#### 3.4.1.1. Saffman (1968)

The Saffman lift force [25] (p. 92), [24] (p. 92) is due to a pressure difference developed on a particle in a fluid velocity gradient. The higher velocity at one side of the particle develops a lower pressure and the lower velocity on the other side develops a higher pressure (according to the Bernoullis principle). Saffman analyzed the lift force for low (relative) Reynolds numbers and reached the following expression for the force in a one-dimensional configuration:

$$ F _ { L } { = } 6 . 4 6 \rho _ { f } \nu _ { f } ^ { \frac { 1 } { 2 } } \frac { d _ { p } ^ { 2 } } { 4 } \left( u _ { x } { - } \nu _ { x } \right) \frac { d u _ { x } } { d y } \left| \frac { d u _ { x } } { d y } \right| ^ { - \frac { 1 } { 2 } }\tag{3.71} $$

This expression can be generalized for three-dimensional flows as:

$$ \mathbf { F } _ { L } = 6 . 4 6 \big ( \rho _ { f } \mu _ { f } \big ) ^ { \frac { 1 } { 2 } } \frac { d _ { p } ^ { 2 } } { 4 } \mathbf { u } _ { r } \times ( \nabla \times \mathbf { u } ) | \nabla \times \mathbf { u } | ^ { - \frac { 1 } { 2 } }\tag{3.72} $$

Moreover, using the definition of the $C _ { L }$ and $\mathbf { R e } _ { \mathcal { Q } } ,$ the Saffman lift coefficient can be written as:

$$ C_{L}=6.46\frac{3}{2\pi\sqrt{\mathrm{Re}_{\Omega}}}\tag{3.73} $$

<!-- page: 40 -->

It can be noted that if the relative velocity is positive, there is a lift force toward the higher velocity of the continuous phase, whereas if the relative velocity is negative, the lift force is oriented toward the lower continuous phase velocity. The expression for the lift coefficient in Equation 3.73 (p. 39) is valid for $0 \leq \mathrm { R e } _ { p } \leq \sqrt { \mathrm { R e } _ { \Omega } } \leq 1$

#### 3.4.1.2. Mei (1992)

Mei [23] (p. 92) expanded the validity of the Saffman law to higher relative Reynolds number values, by defining a correction term acting over the Saffman lift coefficient in the following way:

$$ C_{L}=C_{L}^{*}6.46\frac{3}{2\pi\sqrt{\mathrm{Re}_{\Omega}}}\tag{3.74} $$

where the correction term is given by:

$$ C_{L}^{*}=\left\{\begin{aligned}&\left(1-0.3314\chi^{\frac{1}{2}}\right)\exp\left(-\frac{ Re _{p}}{10}\right)+0.3314\chi^{\frac{1}{2}},\  Re _{p}\leq40\\&0.0524\left(\chi Re _{p}\right)^{\frac{1}{2}},\  Re _{p}>40\end{aligned}\right.\tag{3.75} $$

With this correction, the correlation is still limited only to spherical particles, but is valid for wider rang $\mathsf { e s } { : } 0 . 1 { \leq } \mathrm { R e } _ { p } { \leq } 1 0 0 , 0 . 0 0 5 { \leq } \chi { \leq } 0 . 4$ .

Figure 3.8: Comparison of Saffman and Mei lift laws. (p. 41) compares the shear lift coefficients $C _ { L } ,$ given by equations Equation 3.73 (p. 39) and Equation 3.75 (p. 40), with the numerical results of Dandy and Dwyer [22] (p. 92) used by Mei [23] (p. 92) to evaluate the Saffman law for $\chi { = } 0 . 1$ and $\chi = 0.4.\mathrm{As}\ \mathrm{Re}_{p}$ increases, it was found experimentally that the lift coefficient decreases and it levels off around $\mathbf { R e } _ { p } \mathbf { = } 4 0$ . Satisfactory agreement can be observed in the Saffman law for both $\chi$ as long as $\mathrm { R e } _ { \boldsymbol { \mathcal { Q } } } \mathrm { < } 1$ . The Mei law is observed to agree with the experimental data over a wider range of $\mathbf { R e } _ { \Omega ^ { \prime } }$

<!-- page: 41 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图3.8%20Comparison%20of%20Saffman%20and%20Mei%20lift%20laws.jpg)

Figure 3.8: Comparison of Saffman and Mei lift laws.

### 3.5. Fluid-generated torque

The trajectory of a particle moving in a fluid can be significantly influenced by its rotation, specially for large and/or heavy particles with high moments of inertia. In order to account for particle rotation, an ordinary differential equation for the angular momentum of the particle, Equation 2.1 (p. 15) , is solved along with the equation for the particle translational motion, Equation 2.2 (p. 15) .

One additional form of interaction between particle and fluid is the generation of an angular moment, or a torque, over the particle when it moves in a fluid. In the Rocky DEM-CFD coupling, the fluid generated torque is computed based on the torque coefficient $( C _ { T } )$ according to:

$$ \mathbf { M } _ { f \rightarrow p } \mathbf { = } C _ { T } \frac { 1 } { 2 } \rho _ { f } \frac { d _ { p } ^ { 5 } } { 2 ^ { 5 } } \left| \omega _ { r } \right| \omega _ { r }\tag{3.76} $$

where $\mathbf { \omega } _ { r }$ is the relative fluid-particle angular velocity, given by: $\mathbf { \omega } _ { r } = \frac { 1 } { 2 } \nabla \times \mathbf { u } - \mathbf { \omega } _ { p }$

#### 3.5.1.Torque laws

The torque coefficient is usually given as a function of the Reynolds number based on the relative angular velocity $\mathrm { R e } _ { \omega _ { r } } ,$ calculated as

<!-- page: 42 -->

$$ \mathrm { R e } _ { \omega _ { r } } { = } \frac { \rho _ { f } d _ { p } ^ { 2 } | \omega _ { r } | } { \mu _ { f } }\tag{3.77} $$

#### 3.5.1.1. Dennis, Singh & Ingham (1980)

Dennis et al. [21] (p. 92) have investigated the torque necessary to keep a sphere rotating at an angular speed $\mathbf { \mathbf { \mathbf { \mathbf { \mathbf { \mathbf { \mathbf { \mathbf { o } } } } } } } } p$ in an otherwise stagnant fluid. The torque coefficient is given by:

$$ C_{T}=\frac{128}{\mathrm{Re}_{\omega_{r}}}\left(1+0.1005\sqrt{\mathrm{Re}_{\omega_{r}}}\right) $$

The range of validity for this expression is $20 < Re _{\omega_r} < 2000$

### 3.6.Turbulent dispersion force

When enabled by the user in Rocky under the CFD coupling settings, the turbulent dispersion acts as a diffusion mechanism in dispersed flows, resulting in a transference of particles from high volume fraction regions to low volume fraction regions due to turbulent fluctuations.

The model of turbulent dispersion detailed in this chapter assumes that the instantaneous velocity of the fluid phase is a combination of a mean and a fluctuating value:

$$ \mathbf { u } = \mathbf { \overline { { u } } } + \mathbf { u } ^ { \prime }\tag{3.78} $$

where is the mean velocity of the fluid phase and is the fluctuation caused by turbulent effects. The turbulent force then arises as a consequence of the presence of in Equation 3.78 (p. 42) , as it will generate an additional drag force when is substituted in Equation 3.5 (p. 19).

#### 3.6.1.Turbulent dispersion model

Rocky takes an approach similar to Gosman and Ioannides [20] (p. 92) in order to model $\mathbf { u } ^ { \prime } ,$ where the dispersion of particles due to turbulence in the fluid phase is predicted stochastically.

**Note:**

Unless mentioned otherwise, all equations of this section follow the model proposed by Gosman and Ioannides.

In this model, the turbulence is randomly sampled during each particles trajectory and allowed to influence its motion. The gross behavior of the turbulence in the simulated system emerges as a consequence of the averaging that naturally occurs when the random sampling is performed for a statistically significant number of particles.

Specifically, the influence of the turbulence over a particle is simulated by means of the interaction with a succession of discrete fluid phase turbulent eddies [44] (p. 93). Each eddy is characterized by a fluid velocity fluctuation and a time scale $\tau _ { e }$ (the eddy lifetime). When a particle is interacting with a turbulent eddy, influences the particle by means of an additional drag force during the particle-eddy interaction time $\tau _ { i n t }$

The following sections detail how Rocky estimates , $\tau _ { i n t }$ and $\tau _ { i n t }$

<!-- page: 43 -->

#### 3.6.1.1. Eddy fluctuating velocity

In order to estimate $\mathbf { u } ^ { \prime } ,$ it is assumed that the turbulence is isotropic. The fluid fluctuating velocity can be decomposed as a magnitude scalar and a direction unit vector:

$$ \mathbf { u } ^ { \prime }   =   u ^ { \prime } \hat { \mathbf { e } } _ { \mathbf { u } ^ { \prime } }\tag{3.79} $$

in which both the magnitude and the direction unit vector contain random components as described ahead. At the start of the lifetime of a turbulent eddy, and $\hat { \mathbf { e } } _ { \mathbf { u } }$ are sampled independently, and Equation 3.79 (p. 43) is used to estimate the eddys characteristic value .

The magnitude of the fluctuating velocity is estimated as:

$$ u   =   | \mathbf { U } |\tag{3.80} $$

where is a random variable distributed normally around zero:

$$ { \bf U } { \sim } N (   0 ,   \sigma _ { \mathrm { u } ^ { 2 } } )\tag{3.81} $$

The standard deviation $\sigma _ { \mathbf { u } }$ of is given by:

$$ \sigma _ { \mathrm { u } } { = } { \sqrt { \frac { 2 \kappa } { 3 } } }\tag{3.82} $$

where is the kinetic energy of the turbulence associated with the flow.

**Note:**

is automatically provided by Fluent when its k-epsilon viscous model is employed for two- and one-way coupled simulations. For constant one-way coupled simulations, must be directly set by the user under the Constant One-Way settings in Rocky.

The direction of the fluctuating velocity is assumed to be a random variable given by:

$$ \hat { \mathbf { e } } _ { \mathbf { u } }   \sim   \boldsymbol { S } ^ { 2 }\tag{3.83} $$

where $S ^ { 2 }$ is a uniform distribution of points over the surface of a unit sphere.

#### 3.6.1.2. Eddy lifetime

The lifetime $\tau _ { e }$ is another characteristic value of turbulent eddies. An estimate of $\tau _ { e }$ is made under the further assumption that the characteristic size of the eddy is equal to the dissipation length scale of the system, given by:

$$ I _ { e } { = } \frac { \sqrt { 0 . 0 9 \kappa ^ { 3 } } } { \varepsilon }\tag{3.84} $$

<!-- page: 44 -->

where is the dissipation rate of the turbulent kinetic energy associated with the flow.

**Note:**

is automatically provided by Fluent when its k-epsilon viscous model is employed for two- and one-way coupled simulations. For constant one-way coupled simulations, must be directly set by the user under the Constant One-Way settings in Rocky.

The eddy lifetime is then approximated as:

**Note:**

In Gosman and Ioannides's paper, equation Equation 3.85 (p. 44) has the denominator replaced by the magnitude of the fluid fluctuating velocity. This was found to cause unrealistically long eddy lifetimes however.

$$ \tau _ { e } { = } \frac { I _ { e } } { \sigma _ { \mathrm { u } } }\tag{3.85} $$

#### 3.6.1.3. Particle-eddy interaction time

A further assumption of this turbulent model is that each particle of the simulation has a one-to-one association with a turbulent eddy during an interaction time interval $\tau _ { i n t } .$ For estimating this particle-eddy interaction time, two possible outcomes are considered:

1. The particle moves sufficiently slowly relative to the fluid in order to remain within the influence of the eddy during its whole lifetime $\tau _ { e } ;$

2. The relative velocity between the particle and the fluid is high enough to allow the particle to transverse the eddy in a transit time $\tau _ { r }$ shorter than $\tau _ { e } .$

The particle-eddy interaction time is therefore defined as the minimum of the above, i.e.:

$$ \tau_{int} = \min(\tau_{e}, \tau_{r})\tag{3.86} $$

The transit time $\tau _ { r }$ is estimated from the following solution of a simplified form of the motion equation of a small particle in a fluid medium:

$$ \tau _ { r } { = } { - } \tau _ { p } { \ln } \left( 1 { - } \frac { l _ { e } } { \tau _ { p } | { \bf u } { - } { \bf v } _ { p } | } \right)\tag{3.87} $$

where $\tau _ { p }$ is the particle relaxation time defined as:

$$ \tau _ { p } { = } \frac { 4 \rho _ { f } d _ { p } } { 3 \rho _ { f } C _ { D } | \mathbf { u } { - } \mathbf { v } _ { p } | }\tag{3.88} $$

In cases where $l _ { e } \mathrm { > } \tau _ { p } [ \mathbf { u } \mathrm { - } \mathbf { v } _ { p } ]$ , Equation 3.87 (p. 44) has no solution. This can be interpreted as the particle being "captured" by the turbulent eddy, in which case $\tau _ { r } { \rightarrow } \infty$ in Equation 3.88 (p. 44) and consequently $\tau _ { i n t } { = } \tau _ { e }$

<!-- page: 45 -->

## Chapter 4: Heat transfer

There are different modes of heat transfer in a dense particulate system. According to Vargas and Mc-Carthy [19] (p. 92), the most common modes of heat transfer pertaining to the particulate phase occur by the following mechanisms:

• Thermal conduction through the solid

• Thermal conduction through the contact area between two particles

• Radiant heat transfer between the fluids within neighboring voids

• Radiant heat transfer between the surfaces of neighboring particles

• Thermal conduction through the fluid between the neighboring particles

• Heat transfer by inter-particle convection, if the fluid is flowing

• Frictional heating between the particles and particle-surface

According to Zabrodsky [18] (p. 92), radiation heat transfer can be neglected at low temperatures, typically $T { < } 7 0 0 K$ . The CFD coupling options in this version of Rocky do not take into account radiant heat transfer.

Disregarding the radiant heat transfer, Batchelor and O'Brien [17] (p. 91) have shown that the conduction through the solid phase (inside and between particles) dominates the conduction process when:

$$ \frac { k _ { S } \bar { d } _ { c } } { k _ { f } \bar { d } _ { p } }   \gg   1\tag{4.1} $$

where $k _ { S }$ is the conductivity of the solid phase, $k _ { f }$ is the conductivity of the interstitial media, $d _ { c }$ is the diameter of the contact spot and $\bar { d } _ { p }$ is the average diameter of the particles. This expression is satisfied, for instance, in cases with high conductivity ratios $( k _ { S } / k _ { f } )$ or cases with solid particles in a vacuum $( k _ { f } { \rightarrow } 0 )$ . Molerus [16] (p. 91) pointed out that under these conditions, the contact conductance between adjacent particles in the presence of a stagnant interstitial gas is the controlling process in both slowly moving and static beds of particles.

<!-- page: 46 -->

Besides the thermal conduction due to particle-particle and particle-surface contact that is already taken into account if the thermal model is activated, the available CFD coupling modes in this version of Rocky also consider the convective heat transfer between particles and the fluid.

**Note:**

Thermal conduction through the fluid between neighboring particles is ignored, as well as the frictional heating between particles and particle-surfaces.

**Note:**

For more information on the thermal model used in Rocky, refer to the Rocky DEM Technical Manual.

### 4.1. Heat transfer between fluid and particle

The heat transfer rate between a particle and fluid, $\dot { q } _ { f \rightarrow p ^ { \prime } }$ can be calculated using Newton's law of cooling, which states that the rate of heat loss of a body is directly proportional to the difference in the temperature between the surface of the body and its surroundings.

Assuming that the heat transfer coefficient is relatively independent of the temperature difference between the body and the surroundings, the heat transfer hate is given by:

$$ \dot { \boldsymbol { q } } _ { f \rightarrow p } = h A _ { p } ( T _ { f } - T _ { p } )\tag{4.2} $$

where $T _ { p }$ is the temperature of the particles surface, $T _ { f }$ is the local fluid temperature and $A _ { p }$ is the particle surface area.

The heat transfer coefficient depends upon fluid physical properties, as well as of the operating conditions. For instance, for the same fluid and particles, turbulent flows give higher heat transfer coefficients when compared to laminar flows. Therefore, a heat transfer coefficient needs to be provided for the analyzed system.

In Rocky, the average convective heat transfer coefficient, , is calculated based on the Nusselt number, $N u ,$ according to the expression:

$$ h { = } \frac { k _ { f } N u } { d _ { p } }\tag{4.3} $$

where $k _ { f }$ is the fluid thermal conductivity and $d _ { p }$ is the equivalent diameter of the particle.

Different correlations can be found in the literature for calculating the Nusselt number, usually in function of the Reynolds number, $R e _ { p }$ , and Prandtl number, $P r _ { l }$ , defined as:

$$ P r { = } \frac { c _ { f } \mu _ { f } } { k _ { f } }\tag{4.4} $$

where $\mu _ { f }$ is the dynamic viscosity, and $c _ { f }$ is its specific heat.

<!-- page: 47 -->

#### 4.1.1. Fluid-particle heat transfer correlations

#### 4.1.1.1. Ranz and Marshall (1952)

The Ranz and Marshall (1952) [15] (p. 91), [14] (p. 91) correlation is valid for estimating the heat transfer between a spherical particle and its surroundings. The correlation is given:

$$ N u { = } 2 { + } 0 . 6 R e _ { p } ^ { 1 / 2 } P r ^ { 1 / 3 }\tag{4.5} $$

where $R e _ { p }$ is the relative Reynolds number based on the diameter of the particle and the relative velocity and is the Prandtl number, computed according to equation Equation 4.4 (p. 46) . The Ranz and Marshall correlation is valid for $R e _ { p } { < } 5 { \cdot } 1 0 ^ { 4 }$

#### 4.1.1.2.Whitaker (1972)

The correlation Whitaker (1972) [15] (p. 91), [13] (p. 91) is defined as:

$$ N u { = } 2 { + } ( 0 . 4 R e _ { p } ^ { 1 / 2 } { + } 0 . 0 6 R e _ { p } ^ { 2 / 3 } P r ^ { 2 / 5 } ) \left( \frac { \mu _ { f \infty } } { \mu _ { f \omega } } \right) ^ { 1 / 4 }\tag{4.6} $$

where $\mu _ { f \infty }$ is the viscosity of the fluid at the free stream temperature whereas $\mu _ { f \omega }$ is the viscosity of the fluid at a temperature equal to the temperature of the spheres surface.

The Whitaker correlation is suitable for the estimation of the Nusselt number for a single spherical particle with Prandtl number within $0 . 7 < P r < 3 8 0 ,$ , Reynolds number in the range of $3 . 5 < R e _ { p } <$ 76000, and viscosity ratio within $1 < \mu _ { f \infty } ^ { } \big / \mu _ { f \omega } ^ { } < 3 . 2 .$

For a no-flow condition, this correlation returns = 2, which is the estimation for steady radial pure conduction between a spherical surface and the motionless, infinite, conducting medium that surrounds the particle.

#### 4.1.1.3. Gunn (1978)

Gunn [12] (p. 91) derived a correlation for the Nusselt number based on analytical (simplified) solutions and four asymptotic relations that delineate the bounds of the Nusselt number for heat transfer to particles at low and high Reynolds number. These known asymptotic relations are:

• The Nusselt number for a single particle at low Reynolds numbers.

• The experimentally-established dependence of the Nusselt number for single particles.

• The experimentally-established dependence of the Nusselt number for fixed beds at high Reynolds numbers.

• A limiting value derived in the paper for low Reynolds numbers in a packed bed.

Using these relations, the derived expression is:

<!-- page: 48 -->

$$ N u = \left( 7 - 1 0 \alpha _ { f } + 5 \alpha _ { f } ^ { 2 } \right) \left( 1 + 0 . 7 R e _ { S } ^ { 1 / 5 } P r ^ { 1 / 3 } \right) + \left( 1 . 3 3 - 2 . 4 \alpha _ { f } + 1 . 2 \alpha _ { f } ^ { 2 } \right) R e _ { S } ^ { 0 . 7 } P r ^ { 1 / 3 }\tag{4.7} $$

where $\alpha _ { f }$ is the fluid volume fraction and $R e _ { S }$ is the Reynolds number based on the fluid superficial velocity estimated by Rocky as:

$$ R e _ { S } { = } R e _ { P } \alpha _ { f }\tag{4.8} $$

The empirical correlation of Gunn (1978) is useful for calculating the heat transfer rate in a fixed or fluidized bed of particles within the fluid volume fraction range of $0 . 3 5 { \leq } \alpha _ { f } { \leq } 1$ , for gases and liquids, and for Reynolds numbers up to $R e _ { S } { \leq } 1 0 ^ { 5 }$

#### 4.1.2. Comparison of heat transfer correlations

Figure Figure 4.1: Comparison of the Gunn correlation with $\alpha _ { f } { = } 0 . 3 7$ and $\mathrm { P r } { = } 0 . 7$ to experimental data for fixed beds of spherical particles. (p. 48) shows a comparison of the Nusselt number prediction using the correlation of Gunn (1978) and experimental results obtained by different authors, for different Reynolds number values. [11] (p. 91), [10] (p. 91), [9] (p. 91),[8] (p. 91).

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图4.1%20Comparison%20of%20the%20Gunn%20correlation%20with%20·alpha%20_%20·%20f.jpg)

Figure 4.1: Comparison of the Gunn correlation with \alpha _ { f } { = } 0 . 3 7 and \mathrm{Pr}=0.7 to experimental data for fixed beds of spherical particles.

<!-- page: 49 -->

Figures Figure 4.2: Comparison of Nusselt number predictions of different correlations with to experimental data for a single spherical particle in water. (p. 49) and Figure 4.3: Comparison of Nusselt number predictions of different correlations with to experimental data for a single spherical particle in air. (p. 50) compare the predictions of the Nusselt number using the correlation of Ranz and Marshall (1952), Whitaker (1972) and Gunn (1978) to experimental [7] (p. 91) data for a single spherical particle in water and air under different Reynolds numbers.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图4.2%20Comparison%20of%20Nusselt%20number%20predictions%20of%20different%20c.jpg)

Figure 4.2: Comparison of Nusselt number predictions of different correlations with to experimental data for a single spherical particle in water.

<!-- page: 50 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图4.3%20Comparison%20of%20Nusselt%20number%20predictions%20of%20different%20c.jpg)

Figure 4.3: Comparison of Nusselt number predictions of different correlations with to experimental data for a single spherical particle in air.

<!-- page: 51 -->

## Chapter 5: Coarse Grain Model

The Coarse-Grain Model (CGM) described in the Rocky DEM Technical Manual can also be used on DEM-CFD coupled simulations. The idea of CGM is to reduce the particle count by using larger particles (also called parcels), with sizes defined by the size of the original particle multiplied by the $f _ { C G M ^ { \prime } }$ that represents the motion of groups of the original particles. With this scaling up, the time step that is used for the simulation also increases, leading to much faster computations.

As discussed in detail within the Rocky DEM Technical Manual, the usage of CGM imposed corrections on the particle-particle and particle-boundary interaction models. Similar changes are necessary to correctly model the fluid-particle interaction behavior when applying CGM to CFD coupled simulations.

The derivation of the corrections needed for the fluid-particle interaction models is done in a different fashion than what was used on the original Bierwisch et al. [6] (p. 91) reference work. The Rocky-DEM formulation follows the idea that some basic characteristics of the original fluid-particle systems should be conserved on scaled-up systems using CGM. Examples of these basic characteristics that will remain unchanged when CGM is applied include:

• Terminal velocity of a single particle (dilute flow) falling on stagnant fluid

• Terminal velocity of a group of particles (dense flow) falling on a stagnant fluid

• Total pressure drop on the flow through a fixed bed of particles (dense flow)

• Temperature variation of a single hot particle (dilute flow) falling on a stagnant cold fluid

• Temperature variation of a group of hot particles (dense flow) falling on a stagnant cold fluid

The corrections that have to be applied on each fluid force model and convective heat transfer, derived by dimensional analysis over the momentum and energy balance equation, are explained in the following sections.

### 5.1. Momentum transfer using CGM

For the momentum transfer using CGM, the focus is to respect the first three constraints listed in the previous section. The first two define that the terminal velocity of the particles must be kept the same on the scaled-up system. This is important in fluidized bed cases, for example, where the terminal velocity has an important role on the phenomena. Figure 5.1: Terminal velocity conservation when using CGM scale-up. (p. 52) shows the idea of the conservation of terminal velocity on the scaled-up system. It shows a collection of small (original) particles falling on a stagnant fluid that is replaced by a larger parcel (scaled-up particle), in which the CGM upscaling imposes that the terminal velocity of the larger parcel is equal to the terminal velocity of the original particles. In this example $f _ { _ { C G M } } { = } 2 .$

<!-- page: 52 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p52_13.jpg)

The third constraint is related to the pressure drop of the fluid flow when crossing a bed of static particles.

To satisfy this condition, the fluid forces over the parcel should be equal to the sum of the fluid forces on each one of the original particles, which is approximated by the force on a single particle times the number of particles the parcel represents, given by $f _ { { _ { C G M } } ^ { * } }$ Figure 5.2: Fluid force on a CGM parcel is equal to the sum of the forces over the original particles. (p. 52) shows the fluid force acting over the parcel given as the sum of the fluid forces acting over all the original particles it represents. In this example $f _ { _ { C G M } } { = } 2$

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图5.2%20Fluid%20force%20on%20a%20CGM%20parcel%20is%20equal%20to%20the%20sum%20of%20the.jpg)

Figure 5.2: Fluid force on a CGM parcel is equal to the sum of the forces over the original particles.

<!-- page: 53 -->

#### 5.1.1. Pressure gradient force for CGM

No correction is needed for the pressure-gradient force given by Equation 3.4 (p. 19) as the volume of the parcel is already equal to $f _ { c G M }$ times the volume of one of the original particles.

#### 5.1.2. Drag force for CGM

For the drag force, changes need to be applied to Equation 3.5 (p. 19) to satisfy the constraints. As the area of the parcel, $A _ { C G M } ^ { \prime }$ is equal to $f _ { C G M } ^ { \phantom { \dagger } } { } ^ { A ^ { \prime } , }$ just a single scale-factor needs to be multiplied on the equation to reach the total $f _ { c G M }$ factor needed. The drag force calculation when using the CGM model is given by Equation 5.1 (p. 53).

$$ F _ { D , C G M } { = } \frac { 1 } { 2 } f _ { C G M } ^ { \phantom { ' } } C _ { D } \rho _ { f } ^ { \phantom { ' } } A _ { C G M } ^ { ' } | \mathbf { u } { - } \mathbf { v } _ { p } | \left( \mathbf { u } { - } \mathbf { v } _ { p } \right)\tag{5.1} $$

The the drag coefficient, $C _ { D } ,$ used on Equation 5.1 (p. 53) also needs to be corrected as the drag coefficient calculated for the parcel has to have the same value as for a single original particle in order to scale the drag force correctly. Inasmuch as the drag coefficient is usually a function of the Reynolds number and the volume fraction of particles, these two numbers must be kept same as for the original system for the sake of obtaining the same drag coefficient.

The volume of the particles is kept the same on scaling-up, so there is no need to change the volume fraction calculation. As the scaled particle size is used for the parcel Reynolds number calculation, the fluid viscosity, $\mu _ { f ^ { \prime } }$ is also scaled with $f _ { c G M }$ with the aim of keeping the same Reynolds number for the scaled parcel and the original particle. The corrected Reynolds number equation is shown in Equation 5.2 (p. 53).

$$ \mathrm { R e } _ { p , C G M } { = } \frac { \rho _ { f } | \mathbf { v } _ { p } { - } \mathbf { u } | d _ { p , C G M } } { f _ { C G M } \mu _ { f } }\tag{5.2} $$

#### 5.1.3.Turbulence dispersion force for CGM

No correction is needed for the turbulent dispersion force, which is computed as described on section Turbulent dispersion force (p. 42).

#### 5.1.4.Virtual (added) mass force for CGM

The virtual mass force, calculated using Equation 3.64 (p. 36) also does not need any modifications. It scales with the particle volume and its coefficient depends only on the particles? volume fraction.

#### 5.1.5. Lift force for CGM

The current lift force model is not compatible with CGM.

#### 5.1.6. Fluid added torque for CGM

The current model for accounting for the added fluid torque is not compatible with CGM.

<!-- page: 54 -->

### 5.2. Heat transfer using CGM

In cases with heat transfer between particles and fluid, the constraint to the Coarse Grain Model is to keep keep the same temperature variations in the scaled system as in the original system. Figure 5.3: The heat exchange conserves the temperature variations of the original system when using CGM. (p. 55) shows a collection of particles, initially at a temperature $T _ { 0 }$ exchanging heat with the surrounding fluid. After a time interval of $\varDelta t ,$ the particles reach the temperature $T _ { 1 } .$ The scaled-up system should have this same temperature, therefore ensuring the same energy transfer between fluid and particle phase. The $f _ { c G M }$ used in this example is 2.

<!-- page: 55 -->

scaled-up system

Figure 5.3: The heat exchange conserves the temperature variations of the original system when using CGM.

original system

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p55_15.jpg)

As can be seen in Figure 5.3: The heat exchange conserves the temperature variations of the original system when using CGM. (p. 55), in a similar fashion to the fluid forces, the total heat transfer rate due to convection on the parcel should be equal to the heat transfer rate due to convection on a single original particle times the number of particles the parcel represents, $f _ { { \cal C G M } ^ { * } }$

Corrections are needed for convection heat transfer rate given by Equation 4.2 (p. 46) for performing the correct scaling on the convective heat transfer rate for CGM. As the $A _ { p , C G M } ,$ is equal to $f _ { c G M }$ times

<!-- page: 56 -->

the area of the original particle, $A _ { p } ,$ a single $f _ { c G M }$ is sufficient to reach the desired $f _ { c G M }$ scaling. Equation 5.3 (p. 56) shows the final form of the convective heat transfer rate for parcels when CGM is used.

$$ \dot { \boldsymbol { q } } _ { f \rightarrow p , C G M } { = } \boldsymbol { f } _ { C G M } h _ { C G M } A _ { p , C G M } ( \boldsymbol { T } _ { f - } \boldsymbol { T } _ { p } )\tag{5.3} $$

A single scale-factor is necessary because the area of the parcel, $A _ { p , C G M }$ , is equal to $f _ { c G M }$ times the area of the original particle, ${ , } A _ { p } ,$ so this final addition is sufficient to reach the desired $f _ { c G M }$ scaling.

Finally, the convective heat transfer coefficient calculated for the scaled-up system must be the same as for the original system, computed as Equation 4.3 (p. 46). For this purpose, as the particle size is scaled up by $f _ { C G M ^ { \prime } }$ the fluid thermal conductivity must also be scaled by $f _ { C G M ^ { \prime } }$ as shown in Equation 5.4 (p. 56).

$$ h _ { C G M } { = } \frac { N u _ { C G M } f _ { C G M } k _ { f } } { d _ { p , C G M } }\tag{5.4} $$

The Nusselt number, $N u _ { C G M } ,$ is obtained from correlations. These correlations are functions of the Reynolds and Prandtl numbers and of the local volume fraction of particles. Since the Reynolds number was already modified due to the drag calculation, as shown in Equation Equation 5.2 (p. 53), the additional parameters are not changed when using the CGM model.

<!-- page: 57 -->

### 6.1. Fluid phase calculation

In the Ansys Fluent [44] (p. 93) Eulerian multiphase model, the fluid phase conservation equations are identical to the fluid equations of the DEM-CFD coupling presented in section Governing equations (p. 15). This enabled the usage of Fluent solver in this coupling implementation with Rocky for one-way and two-way coupling modes.

**Note:**

Constant one-way does not require the Fluent solver.

The choice of using Ansys Fluent to solve the fluid phase was mainly due to its user-defined functions support (UDFs) for the customization of some parts of the code. This feature has allowed the definition of the source terms in the fluid phase conservation equations that carried out the integration of DEM model for modeling the solid phase.

Ansys Fluent [5] (p. 91) solver is based on the standard finite volume method which is cell centered and adopts an implicit scheme for time stepping. A block algebraic multigrid solver is used for the solution of the linearized equations [4] (p. 91).

The momentum and energy equations of the phase that represents the discrete phase are not solved by Fluent, the dispersed phase velocity and temperature fields are solved by Rocky. A source term is included on the disperse phase continuity equation to impose the disperse volume fraction calculated at the DEM side. The momentum exchange term is not calculated in the CFD solver, but on the DEM side, as explained in section Governing equations (p. 15), and included through a source term in the continuous phase momentum equation. The PC-SIMPLE algorithm, which is the SIMPLE algorithm extended to multiphase flows, is used for the pressure-velocity coupling. More detailed information about this coupling segregated pressure-based method can be found in the paper by Vasquez and Ivanov [3] (p. 91).

### 6.2. Source terms linearization

In order to improve convergence, a semi-implicit treatment is adopted for the momentum and heat source terms on the CFD side of the coupling. In this procedure, rather than simply using the value of the drag force and convective heat transfer computed in the DEM solver, these terms are divided into an explicit and an implicit part.

#### 6.2.1. Momentum terms

To apply this procedure, is rewritten using Equation 2.8 (p. 17) and Equation 3.5 (p. 19):

<!-- page: 58 -->

$$ \mathbf { F } _ { p \rightarrow f } \mathbf { = } \mathbf { - } \frac { \Sigma _ { p = 1 } ^ { N } \mathbf { F } _ { D } \mathbf { + } \mathbf { F } _ { N - D } } { V _ { c } }\tag{6.1} $$

$$ \mathbf { F } _ { p \rightarrow f }   =   -   \frac { \Sigma _ { p = 1 } ^ { N }   \boldsymbol { \beta } _ { p f }   \left( \mathbf { v } _ { p }   -   \mathbf { u } \right) } { V _ { c } }   -   \frac { \Sigma _ { p = 1 } ^ { N }   \mathbf { F } _ { N - D } } { V _ { c } }\tag{6.2} $$

In this last equation, $\beta _ { p f }$ is the momentum exchange coefficient between solid and fluid phase, defined as:

$$ \beta _ { p f } = \frac { 1 } { 2 } C _ { D } \rho _ { f } A ^ { \prime } | \mathbf { u } - \mathbf { v } _ { p } |\tag{6.3} $$

where $C _ { D }$ is the drag coefficient, calculated using the correlations presented in section Drag force (p. 19) and is the area of the particle projected in the force direction.

Since in the classic finite volume method the fluid velocity is considered constant within a cell, the first term on the right hand side of the Equation 6.2 (p. 58) can be subdivided into two terms and written as:

$$ \mathrm{F}_{p \rightarrow f}=-\frac{\Sigma_{p=1}^{N} \beta_{p f} \mathrm{v}_{p}}{V_{c}}-\frac{\Sigma_{p=1}^{N} \beta_{p f}}{V_{c}} \mathrm{u}-\frac{\Sigma_{p=1}^{N} \mathrm{F}_{N-D}}{V_{c}}\tag{6.4} $$

This expression can be further rewritten, splitting the interaction forces into an explicit term, A, and an implicit term, B, that is function of the fluid velocity on the current time step:

$$ \scriptstyle \mathrm { F } _ { p \rightarrow f } = - { \frac { \sum _ { p = 1 } ^ { N } \beta _ { p f } \mathbf { v } _ { p } + \mathrm { F } _ { N - D } } { V _ { c } } } - { \frac { \sum _ { p = 1 } ^ { N } \beta _ { p f } } { V _ { c } } } \mathbf { u } = A + B \mathbf { u }\tag{6.5} $$

#### 6.2.2. Heat transfer terms

The heat exchange between particles and fluid is calculated in Rocky and sent to Fluent via a source term. This source term is linearized to enhance stability on the CFD side of the simulation.

The expression for the heat transfer rate between particle and fluid is:

$$ q { = } h A _ { p } ( T _ { p } { - } T _ { f } )\tag{6.6} $$

Equation 6.7 (p. 58) can be split into two terms following the general linearized source term on fluent [44] (p. 93) at section Linearized Source Terms:

$$ S _ { \phi } { = } A { + } B \phi\tag{6.7} $$

Then, the following equivalences arise from the source term linearization:

$$ \begin{array} { l } { { \phi { = }   T _ { f } } } \\ { { \begin{array} { l } { { A { = } h A _ { p } T _ { p } } } \\ { { B { = } { - } h A _ { p } } } \end{array} } } \end{array}\tag{6.8} $$

<!-- page: 59 -->

### 6.3. Lagrangian to Eulerian mapping

The DEM-CFD coupling method was developed for the ideal case in which the particles are smaller than the CFD cells (Figure 6.1: Schematic representation of many particles with volumes smaller than CFD cells, with volume fraction values calculated by represented as cell colors. In this situation the volume fraction distribution is realistic. (p. 59)), so that the particulate phase volume fraction of a cell can be calculated as:

$$ \alpha _ { p } { = } \frac { \Sigma _ { p { = } 1 } ^ { N } V _ { p } } { V _ { c } }\tag{6.9} $$

where $V _ { c }$ is the computational cell volume, $V _ { p }$ is the particle volume and N is the number of particles whose centroids lie inside the cell.

Figure 6.1: Schematic representation of many particles with volumes smaller than CFD cells, with volume fraction values calculated by represented as cell colors. In this situation the volume fraction distribution is realistic.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p59_16.jpg)

Equation 6.9 (p. 59) is accurate as long as $V _ { p } { \ll } V _ { c } .$ . As the relative sizes of the particles increase compared to the sizes of the cells, however, the discrete representation of particles in the DEM domain cause Equation 6.9 (p. 59) to lose accuracy when mapping solid volume to the CFD domain, as represented by:

Figure 6.2: Schematic representation of 3 particles with volumes greater than CFD cells, with volume fraction values calculated by represented as cell colors. In this situation the volume

<!-- page: 60 -->

fraction distribution is unrealistic - there are cells with more than 100% of solid volume while neighboring cells are empty of solid volume.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p60_17.jpg)

In order to refrain from sending unrealistic values of solid volume fraction to the CFD domain, in which the flow is described following an Eulerian approach, a subsequent step that redistributes the solid phase is performed. Rocky provides two options to perform this Lagrangian-to-Eulerian (L-E) mapping: uniform distribution and volumetric diffusion.

**Note:**

The mapped information covers the solid fraction, interaction forces and exchanged heat amounts.

#### 6.3.1. Uniform distribution L-E mapping

The uniform distribution is used when the is set to Uniform Distribution in the in Rocky. This method works by considering an averaging radius value that defines a new cell, herein called "super-cell", as shown in Figure 6.3: Schematic depiction of a super-cell and its averaging radius. (p. 60). This supercell is formed by the original cell and all the neighboring cells having their centroids located inside a sphere with radius equal to .

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图6.3%20Schematic%20depiction%20of%20a%20super-cell%20and%20its%20averaging%20r.jpg)

Figure 6.3: Schematic depiction of a super-cell and its averaging radius.

<!-- page: 61 -->

In this mapping, the averaging is performed considering a uniform distribution over the cells contained inside the super-cell. The idea of the mapping is to distribute the volume fraction and interaction forces of the central cell equally to all cells composing the super-cell.

In the uniform distribution, L-E mapping, the averaging radius, $r \varDelta ,$ is a user input and may be given either as an absolute value or as a fraction of the maximum particle diameter according to the parameter Averaging Radius Type in the Fluent Two-Way Coupling settings in Rocky.

In order to obtain the contribution to the volumetric fraction for all cells forming a super-cell, the volume of all particles located at the center of the super-cell are summed and divided by the total volume of the super-cell:

$$ \alpha _ { p , i } { = } \frac { \Sigma _ { p { = } 1 } ^ { N } V _ { p } } { V _ { S C } }\tag{6.10} $$

where $\alpha _ { p , i }$ is the volume fraction contribution for all cells inside the super-cell, $V _ { p }$ is the volume of each particle, $N _ { p }$ is the number of particles that have their centroids located inside the center cell of the super-cell and, finally, $V _ { S C }$ is the volume of the super-cell, computed according to:

$$ V _ { S C } { = } \sum _ { c = 1 } ^ { N _ { c } } V _ { c }\tag{6.11} $$

where $N _ { c }$ and $V _ { c }$ are, respectively, the number and the volume of the cells composing a super-cell.

Figure 6.4: Addition of contributions of two overlapped super-cells when uniform averaging scheme is used: (a) contribution for the super-cell delimited by the red circle, (b) contribution for the super-cell delimited by the orange circle, (c) added contributions from the two previous super-cells.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p61_19.jpg)

(e)

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p61_20.jpg)

(b)

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p61_21.jpg)

[c)]

This procedure is repeated for all $N _ { T }$ cells in the fluid domain, i.e., $N _ { T }$ super-cells are generated and the contribution of each one of them is added to obtain the final volume fraction of particles at each one of the $N _ { T }$ cells in the fluid domain. shows an example of the addition of contributions of two overlapped super-cells.

In order to obtain the quantities that have to be sent to the CFD solver, this same averaging process is also performed for the total interaction force as well as the heat transfer rate with the fluid.

<!-- page: 62 -->

#### 6.3.1.1. Known issues

The uniform distribution tends to perform sub-optimally under the following circumstances:

Heterogeneous meshes. By default the super-cell is 3.5 times larger than the largest cell of the mesh. If the mesh contains regions that are heavily refined compared to its largest cells, the computational cost of searching cells inside the perimeter of the super-cell increases at these regions due to the increased amount of cells that may fit inside the perimeter.

Internal boundaries. To determine which cells are part of the super-cell, the search algorithm considers only the spatial location of the cells and disregards its topological information, as the latter is too computationally complex for the algorithm to handle. In corner cases of cells separated by a thin internal boundary, this may lead to volume fraction being "leaked" across the boundary by the mapping process if the cells are small enough (and positioned close enough) to eventually fit inside the super-cell at the same time.

**Note:**

Using smaller values for the supercell perimeter may impact the mapping quality at the largest cells of the mesh.

To overcome these issues, the (section Volumetric diffusion L-E mapping (p. 62)) has been implemented.

#### 6.3.2.Volumetric diffusion L-E mapping

The volumetric diffusion L-E mapping is enabled when the Mapping Method is set to Volumetric Diffusion in the in Rocky. This method works by solving iteratively a discretized diffusion equation on the CFD mesh. With each iteration, calculated amounts of exceeding solid volume (and other physical quantities related to the particle phase as well) are exchanged between each cell and its immediate neighbors. These amounts are proportional to the difference of values between the cell and its immediate neighbors, and are tuned by automatic detection of individual optimal diffusion coefficients for each cell. Iterations are repeated until a target maximum volume fraction is achieved over the mesh, or a maximum number of iterations is reached.

The next sections explain the method in detail.

#### 6.3.2.1. Formulation

The volumetric diffusion L-E mapping handles the problem of smoothing the distribution of solid volume as a process of molecular diffusion in a fluid medium. Fick's second law of diffusion predicts how diffusion causes the concentration of a given substance to change as time passes in an isotropic homogeneous medium:

$$ \scriptstyle { \frac { \partial \alpha } { \partial t } } = D \nabla ^ { 2 } \alpha\tag{6.12} $$

where D is the diffusion coefficient for in the medium.

In a discrete homogeneous mesh, the continuous Laplacian can be expressed as a graph Laplacian. Then for any given cell of the mesh, can be expressed as:

<!-- page: 63 -->

$$ \frac { \partial \alpha _ { c } } { \partial t } { = } D _ { n \in N _ { c } } ( \alpha _ { n } { - } \alpha _ { c } )\tag{6.13} $$

where $\alpha _ { i }$ is the substance concentration at cell $i ,$ and $N _ { c }$ is the set of all cells that are immediate neighbors of .

Equation 6.13 (p. 63) can be solved numerically by an explicit iterative method. For this numerical solution a unit time step can be assumed, since an accurate transient solution is not of interest - but only the final state in which the concentration has been diffused after enough iterations. The explicit iterative form of equation is:

$$ \alpha _ { c , n e \omega } { = } \alpha _ { c } { + } D _ { n { \in } N _ { c } } ( \alpha _ { n } { - } \alpha _ { c } )\tag{6.14} $$

Equation 6.14 (p. 63) offers an iterative approach to smooth an initial distribution of volumetric fraction values in homogeneous meshes. For heterogeneous meshes, in order to conserve the total amount of solid in the solution domain as the iterative process evolves, the diffusion coefficient D can be expressed as being inversely proportional to the volume of the cell. can then be adapted to:

$$ \alpha _ { c , n e \omega } { = } \alpha _ { c } { + } \frac { K } { V _ { c } } \underset { n { \in } N _ { c } } { \varSigma } ( \alpha _ { n } { - } \alpha _ { c } )\tag{6.15} $$

where is a constant.

Equation 6.15 (p. 63) shows that the smaller the value, the longer it takes to smooth the solid volume field iteratively. Therefore is desired to be as large as possible; however a maximum limit must be defined for to guarantee the stability of the iterative process.

It was determined heuristically that the following value of provides a satisfactory compromise between the speed and the stability of the method in homogeneous meshes:

**Note:**

This criteria was deduced by considering a regular unbounded mesh – the shape of the cells is irrelevant – containing a regular distribution of volume, where half of its cells are filled with the same amount of solid volume and half are empty. After one iteration, this value of causes all cells of the mesh to contain the same amount of solid volume.

$$ K_{\max }=\frac{V_{\min }}{2N_{\max }}\tag{6.16} $$

<!-- page: 64 -->

where $V _ { \mathrm { m i n } }$ is the minimum cell volume found among all cells of the mesh and $N _ { m a x }$ is the maximum number of immediate neighbors found among all cells of the mesh.

**Note:**

In fact, forcing a unique value of tuned to the smaller cell of a heterogeneous mesh would impose an unnecessary burden to larger cells whose L-E mapping could be performed faster with their own larger values of .

For heterogeneous meshes, Rocky takes advantage of the fact that does not need to be the same for all cells of the mesh. Instead, the only requirement is that each pair of cells that undergo a transfer of solid volume must agree on the same . Rocky uses this fact to automatically determine optimum diffusion constants for each cell as:

$$ K _ { c } { = } \frac { V _ { c } } { 2 N _ { c } }\tag{6.17} $$

where $N _ { c }$ is the number of immediate neighbors of cell .

Then in Equation 6.15 (p. 63) , the same value of must be used whenever the same pair of cells undergo a solid transfer. Since each cell has its own $K _ { c }$ - which happens to be the maximum allowable value for the cell to undergo stable solid exchanges - the smaller value of the pair must be chosen. Considering this requirement, Equation 6.15 (p. 63) can be rewritten to:

$$ \alpha _ { c , n e \omega } { = } \alpha _ { c } { + } \frac { 1 } { V _ { c } } D _ { n { \in } N _ { c } } [ \operatorname* { m i n } ( K _ { n } { - } K _ { c } ) ( \alpha _ { n } { - } \alpha _ { c } ) ]\tag{6.18} $$

where $K _ { n }$ is the value of for an immediate neighbor of the cell .

Equation 6.18 (p. 64) is the basis of the iterative algorithm implemented by Rocky. With each iteration, Rocky applies this algorithm to all cells of the CFD domain to calculate new volume fraction values. Iterations are repeated until the stop criteria described in section Operation (p. 64) are met.

#### 6.3.2.2. Operation

Prior to starting a simulation in which the method has been chosen, Rocky calculates and stores the following information:

• Sets of immediate neighbors of all cells of the mesh.

• Diffusion constants ( ) of all cells of the mesh according to Equation 6.17 (p. 64) .

Every time the L-E mapping must be performed during the simulation, Equation 6.18 (p. 64) is applied to all cells of the mesh to achieve a smoothed state of the solid volume distribution. This action comprises one iteration of the method. Rocky then decides if more iterations are required based on the following parameters that are set by the user under the Fluent Two-Way Coupling settings:

Maximum Volume Fraction Target - Desired maximum volume fraction over the mesh (default 65%). After each iteration the maximum volume fraction is queried over the mesh and, if no greater than the Maximum Volume Fraction Target , the mapping is declared finished.

<!-- page: 65 -->

Maximum Iterations - Maximum number of iterations that must be performed (default 500). If the number of performed iterations exceeds this value, the iterative process terminates in order for the solid volume distribution to be sent to Fluent.

Figure 6.5: Representation of 2 iterations of the volumetric diffusion L-E mapping over a regular two-dimensional Cartesian mesh containing in its center cell a particle whose volume is two times greater than the cell's volume. (p. 65) illustrates the application of the with a default Maximum Volume Fraction Target of 65% to a regular two-dimensional Cartesian mesh containing in its center cell a particle whose volume is two times greater than the cell's volume. After two iterations the mapping is complete with a maximum solid volume fraction of 56% over the whole mesh.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图6.5%20Representation%20of%202%20iterations%20of%20the%20volumetric%20diffus.jpg)

Figure 6.5: Representation of 2 iterations of the volumetric diffusion L-E mapping over a regular two-dimensional Cartesian mesh containing in its center cell a particle whose volume is two times greater than the cell's volume.

#### 6.3.2.3. Mapping other physical quantities

Section Formulation (p. 62) describes how the smooths a field of solid volume fraction values. A similar approach is considered for mapping force- and thermal-related quantities, with the following considerations over the exchange of values between a cell and its neighbors.

Forces are weighted by the specific mass of the fluid contained in the cells at the moment the mapping is performed. The iterative equation for mapping forces is:

**Note:**

A similar equation applies to mapping time derivatives of forces.

$$ F_{c,ne\omega}=F_{c}+\frac{1}{V_{c}}\sum_{n\in N_{c}}\left[\min(K_{n}\rho_{n}K_{c}\rho_{c})\left(\frac{F_{n}}{\rho_{n}}-\frac{F_{c}}{\rho_{c}}\right)\right]\tag{6.19} $$

where $F _ { i }$ is a force component at cell i.

**Note:**

The L-E mapping is performed for each force component independently

<!-- page: 66 -->

Heat amounts are weighted by the volumetric heat capacity of the fluid contained in the cells at the moment the mapping is performed. The iterative equation for mapping heat amounts is:

**Note:**

A similar equation applies to mapping time derivatives of heat amounts.

$$ Q_{c,ne\omega}=Q_{c}+\frac{1}{V_{c}}\sum_{n\in N_{c}}[\min(K_{n}c_{n}\rho_{n}K_{c}c_{c}\rho_{c})(\frac{Q_{n}}{c_{n}\rho_{n}}-\frac{Q_{c}}{c_{c}\rho_{c}})]\tag{6.20} $$

Lastly, the iterations of force- and thermal-related quantities are coupled with the iterations of the solid volume mapping. Consequently there are no maximum target values for these quantities.

#### 6.3.2.4. Selection of fluid cell zones

The volumetric diffusion L-E mapping can be further tuned in two-way coupled setups that contain more than one fluid zone by selecting what fluid zones are part of the mapping.

**Note:**

The selection of the fluid zones is performed in Rocky via the Fluent Two- Way settings, Zones and Interfaces tab, Coupling Fluid Cell Zones section.

The L-E mapping does not happen in fluid zones that are not selected, increasing the computational efficiency of simulations where particles are known to never reach such zones.

#### 6.3.2.5. Mapping across sliding interfaces

Setups that contain moving meshes connected through sliding interfaces are supported by the L-E mapping algorithm.

**Note:**

When setting up the simulation, the user must select which interfaces the volumetric diffusion L-E mapping is allowed to map across. The selection of the interfaces is performed in Rocky via the Fluent Two-Way settings, Zones and Interfaces tab, Mapping Cell Zone Interfaces section.

In order to correctly apply the L-E mapping across sliding interfaces, Rocky keeps a further list of neighbors that are in contact through the interfaces, as well as updated diffusion constants for nearby cells. The volumetric diffusion L-E mapping then honors the user selection of interfaces by adding this temporary set of neighbors to the static set of neighbors that was queried initially for all meshes individually.

**Note:**

This information is constantly updated during the simulation as meshes move relative to each other.

<!-- page: 67 -->

Consequently the volumetric diffusion L-E mapping distributes solid volume (and other physical quantities as well as per section Mapping other physical quantities (p. 65)) across the sliding interfaces that were selected by the user, while interfaces that were not selected behave as barriers to the mapping. For illustrating this concept, consider , which represents a particle near to the sliding interface between two meshes that rotate relative to each other.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p67_23.jpg)

If the sliding interface is selected under Mapping Cell Zone Interfaces in the UI, the volumetric diffusion L-E mapping expands solid volume towards the mesh at the other side of the interface as well Figure 6.7: Resulting volume fraction distribution when the situation represented by Figure 6.6 is mapped with the sliding interface selected under Mapping Cell Zone Interfaces. (p. 68). This is the indicated setting when particles are intended to move freely through the sliding interface in the simulation, as the fluids at both sides of the interface are supposed to be equally disturbed by the solid volume.

<!-- page: 68 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/整页图-p68_24.jpg)

If the sliding interface is not selected under Mapping Cell Zone Interfaces in the UI, the mapping does not expand solid volume across the interface Figure 6.8: Resulting volume fraction distribution when the situation represented by Figure 6.6 is mapped with the sliding interface not selected under Mapping Cell Zone Interfaces (p. 68). This is the indicated setting when the interface is intended to act as a free gateway for fluids in the CFD domain while blocking particles in the DEM domain.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图6.8%20Resulting%20volume%20fraction%20distribution%20when%20the%20situati.jpg)

Figure 6.8: Resulting volume fraction distribution when the situation represented by Figure 6.6 is mapped with the sliding interface not selected under Mapping Cell Zone Interfaces

**Note:**

Typical examples are DEM-CFD coupled simulations containing geometries that act as sieves.

<!-- page: 69 -->

### 6.4.Two-way coupling algorithm

The way in which coupling is implemented allows both solvers, the DEM solver and the CFD solver, to work in parallel, using N processors for the fluid phase solution and M processors for the particulate phase solution (or using GPU processing to solve the DEM part).

Figure 6.9: Coupling algorithm. (p. 70) shows schematically the two-way coupling algorithm. The following operation sequence is performed during the particulate system solution:

1. DEM solver time step calculation.

2. Initial fluid flow field calculation (velocity, pressure and physical properties) on the CFD solver and transfer to the DEM solver.

3. Particulate phase volume fraction and initial interaction terms calculation (interaction forces and heat transfer rates) on the DEM solver and transfer to the CFD solver.

4. CFD solver time step correction in order to have an integer multiple of the DEM solver time step.

5. Initial solid phase field update on CFD solver.

6. Parallel execution of one CFD solver time step and n DEM solver time steps.

7. Semi-implicit transfer of the interaction forces and explicit transfer of the heat transfer rate from the DEM solver to the CFD solver.

8. Velocity, pressure and physical properties in each cell transfer from CFD solver to the DEM solver.

9. Repetition of the process until reaching the total simulation time.

<!-- page: 70 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图6.9%20Coupling%20algorithm.jpg)

Figure 6.9: Coupling algorithm.

<!-- page: 71 -->

### 6.5. Sub-stepping algorithm

The two-way coupling algorithm performs data exchanges between Rocky and Ansys Fluent at the begining of each Fluent time step. This means that both solvers continuously work with the previous results of the other; i.e., Rocky uses the Fluent solution from the previous time step to calculate both momentum and energy exchange with the fluid, while Fluent uses Rocky's solution from the previous time step to integrate the governing equations up to the next time step.

This coupling approach is numerically and computationally efficient as it reduces both the number of exchanges and possible stalls, which can happen when one of the solvers stops to wait for the other to complete its task. However, this approach may produce some instabilities when an inappropriate time step is chosen.

The Fluent solution uses a static particle map and source terms, which can be very limiting when modeling fast-paced processes, such as heat exchange at a high heat transfer rate or chemical reactions. The constant particle-related values Fluent uses during the time step solution in these cases can lead to very stiff problems, making the solution very difficult or even impossible to converge.

The Sub-stepping method implements a tighter interaction between Rocky and Fluent, by allowing multiple data exchanges between both solvers during a single Fluent time step. Figure 6.10: Sub-stepping algorithm. (p. 71) shows schematically the multiple data exchanges between the two solvers.

Figure 6.10: Sub-stepping algorithm.

| Fluent ∆t |  |  |  |  |  |
|---|---|---|---|---|---|
|  |  |  |  |  |  |
| Rocky ∆t | Rocky ∆t | Rocky ∆t | Rocky ∆t | Rocky ∆t | Rocky ∆t |

By making use of the Sub-stepping algorithm it is possible to increase the Fluent time step size resulting in a faster simulation with a very small impact on the coupling accuracy. This is possible because the multiple data exchanges within a single time step reduces the difference between the true time varying quantities, namely momentum and energy, and its static representation on both solvers during the asynchronous execution. On the other hand, keeping the Fluent time step size as originally set while making use of Sub-stepping can enhance the coupling stability. As a side effect, however, the simulation may take longer.

Due to the different integration schemes in both solvers, explicit for Rocky and implicit for Fluent, it is challenging to exchange data within a single Fluent time step, because Fluent is still performing non-linear iterations and it may not yet have achieved convergence. Therefore, Sub-stepping addresses the question of how and when to exchange data by determining:

1. Which fluid properties values are sent to Rocky when Fluent is still performing non-linear iterations.

2. How the Rocky source terms are imposed in Fluent within a Fluent time step.

3. What criterion is used to decided when to perform the data exchange.

As an example, let us define a generic fluid property, $\phi _ { n + 1 ^ { \prime } } ^ { i }$ , where i represents the i-th sub-step index, and represents the current Fluent time step index. The Sub-stepping algorithm performs a linear

<!-- page: 72 -->

interpolation between the current non-converged property, $\phi _ { n + 1 } ^ { i }$ , and the converged property, $\phi _ { n } .$ Mathematically, this is given by:

$$ \phi _ { n } ^ { i } { = } \phi _ { n } { + } \frac { \phi _ { n + 1 } ^ { i } { - } \phi _ { n } } { n _ { s u b s t e p s } { - } i { + } 1 }\tag{6.21} $$

Where $n _ { s u b s t e p s }$ is the number of sub-steps defined by the user. Figure 6.11: Sub-stepping linear interpolation. (p. 72) shows the linear Sub-stepping interpolation.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图6.11%20Sub-stepping%20linear%20interpolation.jpg)

Figure 6.11: Sub-stepping linear interpolation.

Since $\phi _ { n + 1 } ^ { i }$ is a non-converged fluid property, such as velocity, pressure, density, etc., a new data exchange criterion based on the partial convergence of the CFD solution is used for the Sub-stepping method. It is based on a modified convergence criterion of the enabled Fluent equations, such as momentum, turbulence and energy to avoid additional non-linear iterations that are not sensitive to the sub-stepping estimation. Therefore, the standard convergence criteria on Fluent is relaxed by propagating the Fluent residuals $R _ { F l u e n t }$ linearly into the i-th virtual time-point, which is a time-point within the full time step size. The Sub-stepping exchange criteria is given by:

$$ \scriptstyle \frac { R _ { F l u e n t } ( \boldsymbol { \phi } _ { n + 1 } , \boldsymbol { \phi } _ { n } , \boldsymbol { S } _ { n } ^ { i } ) } { n _ { s u b t e p s } - i + 1 } \leq R _ { T o l l } ^ { s u b }\tag{6.22} $$

Where $R _ { F l u e n t } ( \boldsymbol { \phi } _ { n + 1 } \boldsymbol { \phi } _ { n } S _ { n } ^ { i } )$ is the maximum current computed residual value of all enabled equations in Fluent, $S _ { n } ^ { i }$ is the i-th sub-step source term, and $R _ { T o l } ^ { s u b }$ is the Sub-stepping residual tolerance given by the user. It is important to point out that for the last sub-step, namely $i { = } n _ { s u b t e p s } ,$ the standard Fluent criterion is equivalent to the Sub-stepping criterion, $R _ { T o l } ^ { s u b } { = } R _ { T o l } ^ { F l u e n t }$ , meaning that all the equations have converged in case the maximum number of iterations was not reached. The data exchange will also occur when

<!-- page: 73 -->

the current Fluent iteration number is equal to the maximum number of iterations set in Fluent divided by the number of sub-steps.

Note that the fluid property $\phi _ { n + 1 }$ depends on the source term provided by Rocky, $S _ { n } ^ { i } ,$ which will vary along the non-linear iterations for the current time step. The Sub-stepping method uses a weighted average to update the particle source terms in Fluent given by:

$$ S _ { n } ^ { i } { = } \frac { 1 } { n _ { s u b s t e p s } } ( \mathop { \textstyle \sum } _ { j { - } 1 } ^ { i { - } 1 } s _ { j } { + } \left( n _ { s u b s t e p s } { - } i { + } 1 \right) S _ { i } )\tag{6.23} $$

Where $S _ { i }$ is the source sent by Rocky in the i-th sub-step, and $S _ { n } ^ { i }$ is the Sub-stepping weighted average used as the source term in Fluent.

<!-- page: 74 -->

<!-- page: 75 -->

### 7.1. Mesh generation

Standard CFD recommendations for mesh generation are also applied to DEM-CFD coupling cases using the one-way coupling approach. For example, to avoid poor-quality cells and large variations in adjacent cell volumes, apply denser meshes in zones with strong quantity gradients, and so on.

In the one-way coupling approach, it is assumed that the particles do not affect the flow field, as there is no information transfer from Rocky into the CFD solution. Because of this, there are no additional recommendations nor limitations imposed in the CFD simulation by the coupling scheme itself. Therefore, it is important that the user focus on providing the best CFD simulation possible.

It is important to highlight that the mesh size has an impact on the simulation cost, since the finer the mesh, the bigger the number of cells Rocky will search in order to find particles on which to perform calculations. This search process is done in order to obtain local pressure, fluid velocity, and temperature for forces and heat exchanges with the particle.

### 7.2. Simulation setup

#### 7.2.1. Pressure contributions

The current Rocky formulation calculates buoyancy and additional pressure gradient forces based on pressure derivatives extracted from the CFD solutions, which are exported from Ansys Fluent. It is recommended, even in single-phase cases with constant properties, that gravity is turned on, and the reference density and pressure location are defined manually (assuming there are no boundary conditions defining pressure references). In the momentum equation solved by Ansys Fluent:

$$ \frac { \partial } { \partial t } ( \rho \mathbf { v } ) + \nabla \cdot ( \rho \mathbf { v } \mathbf { v } ) = - \nabla p ^ { \prime } + \nabla \cdot \mathbf { T } _ { f } + \rho \mathbf { g }\tag{7.1} $$

the solution of the modified pressure field represents the static pressure variation due to the flow and the hydrostatic pressure at the reference density, as given by:

$$ p ^ { \prime } { = } p { - } \rho _ { _ 0 } \mathbf { g } { \cdot } \mathbf { x }\tag{7.2} $$

By setting the reference density to $0 \; k g / m ^ { 3 } ,$ all the hydrostatic contributions will be explicitly accounted within the pressure solution and will be transferred to Rocky when you export the data. If the simulation is stable, you may also set the reference pressure to 0 Pa. Although it is not necessary, it allows you to have the absolute pressure including hydrostatic pressure to post-process within Ansys Fluent and then later, within Rocky after the Fluent results are imported.

Gravity, reference (operating) pressure, pressure reference location (if needed), and the specified operating density (reference density) can all be set up in the Operating Conditions dialog from the Cell

<!-- page: 76 -->

Zone Conditions panel inside Ansys Fluent, as shown in Figure 7.1: Operating Conditions panel in Ansys Fluent. (p. 76). Please check the Ansys Fluent documentation to find further information on the modified pressure and reference (operating) values. Some additional care should be taken when defining pressure boundary conditions (such as pressure outlets); in this way, specification of the correct pressure distribution (instead of a constant value) may be needed.

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图7.1%20Operating%20Conditions%20panel%20in%20Ansys%20Fluent.jpg)

Figure 7.1: Operating Conditions panel in Ansys Fluent.

It is worth noting that Fluent does not save pressure gradient information in case or data files. This is important to be aware of because if a Fluent case is read from a simulation that was previously run and the solution is immediately exported to Rocky without performing an additional iteration, no pressure and velocity gradients will be available in the exported solution. To work around this, make sure that at least one CFD iteration is performed prior to exporting the solution to Rocky. Or export the CFD solution to Rocky right after the Fluent simulation is done, when the gradients are still available.

#### 7.2.2.Thermal contributions

The heat transfer rate between a particle and fluid is calculated using the average convective heat transfer coefficient, the particle area, and the temperature difference between the particle and the fluid. The average convective heat transfer coefficient, by its turn, is computed based upon the Nusselt number that is calculated using the selected correlation within Rocky (more details can be found in Heat transfer (p. 45)). These correlations are a function of the particle Reynolds number and the Prandtl number. In order to compute these numbers, Rocky needs fluid properties, including fluidspecific heat and thermal conductivity.

### 7.3. 1-way coupling limitations

By definition, in a 1-way coupling simulation, data is transferred from one solution to another in only one direction. In this case the CFD solution provides information to the DEM solution, i.e., the fluid flow affects the particle trajectory but the particles do not affect the fluid flow. This is limited to situations where the particle loading is low and the coupling parameters are almost null. Please refer to the multiphase flow literature [2] (p. 91), [1] (p. 91) to evaluate these coupling parameters.

In most situations, the setup of a one-way coupling simulation requires Fluent to export a solution of the CFD domain. This information is then employed by Rocky during the simulation.

Finally, the following conditions are verified by Fluent when exporting the solution to Rocky:

<!-- page: 77 -->

• Fluid cell zones with enabled porous media will not be exported.

• Meshes with polyhedral cells around shadow boundaries are not supported.

• For transient simulations, although the flow field changes with time and the fluid forces are considered when tracking particles, the fluid-particle interaction will not affect the fluid flow field.

<!-- page: 78 -->

<!-- page: 79 -->

## Chapter 8: 2-way Fluent coupling

### 8.1. General information

In a DEM-CFD two-way coupling simulation, the particles are part of the fluid flow and will affect it in a two-way interaction, i.e., the particle movement is affected by the interaction with other particles and the fluid around it while the flow is also affected by the particle presence.

On the Rocky side, the fluid flow will exert forces upon the particle, including pressure gradient (including buoyancy) force, drag force, and virtual mass force (optional). On the CFD side, the reaction of the forces upon the particles will be applied over the fluid phases.

If geometries are shared between the two programs and movement of these geometries are also desired, Moving Meshes can be enabled for the geometry on the Fluent side and those settings will be automatically converted into a Rocky Motion Frame upon importing the CAS file (Figure 8.1: Motion settings in Fluent (top) are automatically converted into a new Motion Frame in Rocky (bottom). (p. 80)). In this way, a consistent motion for the shared geometry can be achieved between the two programs.

<!-- page: 80 -->

![](Rocky%20CFD%20Coupling%20Technical%20Manual_Ansys_2024%20R2_2024---图片/图8.1%20Motion%20settings%20in%20Fluent%20·top·%20are%20automatically%20conve.jpg)

Figure 8.1: Motion settings in Fluent (top) are automatically converted into a new Motion Frame in Rocky (bottom).

The scheme used in the Rocky DEM-CFD two-way coupling allows both solvers to run in parallel, which can considerably decrease simulation time if the solvers do not compete for resources. During setup within the Rocky coupling interface, you can control the number of processors required by each solver to avoid resource competition. Also, since Rocky can make use of GPU and Multi-GPU processing, an alternative to increasing the coupling performance is to set the CFD solver to run on CPU cores and set Rocky to run on the GPU cards.

<!-- page: 81 -->

### 8.2. Mesh generation

The Rocky DEM-CFD two-way coupling uses a neighbor-cell averaging procedure (section Lagrangian to Eulerian mapping (p. 59)) to avoid high volume fractions in cells of the CFD domain, distributing the exceeding particle volume among nearby cells of the mesh. Thus this methodology is suitable for dealing with dense particle flows where the volume of particles inside the cell is comparable to the cell volume, but performs less well when particles are larger than the cells.

Therefore, it is recommended that the mesh size be larger than the largest particle size throughout the simulation domain. Some regions with detailed geometry and strong gradients can have smaller cells but the coupling results in these regions tend to be less accurate.

Traditional CFD recommendations of mesh size for accurate boundary-layer capturing can usually be ignored in this case. The two-way coupling will generally be applied to cases with dense particle flows where the particle-fluid interaction will usually be more significant than the boundary-layer effects.

### 8.3. CFD simulation setup

The CFD case file to be provided to Rocky for a two-way coupling simulation can be either:

• An Eulerian Multiphase simulation setup, where one of the phases should be defined as the particulate phase;

• A setup comprising a single fluid phase, where the Multiphase model is turned off.

Some specific configurations for the model definitions and solver numerics are presented below.

#### 8.3.1. Multiphase model

As described above, the Eulerian approach can be used within the CFD model to perform the coupling between the two solvers when more than one fluid phase is needed. To do so, the Eulerian Multiphase model should be selected in order to set the coupled simulation. The number of Eulerian phases should be equal to the number of fluid phases +1, where the additional phase is the particle phase.

**Note:**

If the simulation comprises only one fluid phase, the single-phase coupling approach offers a more efficient coupling model than the multiphase coupling. The single-phase coupling does not use the Eulerian Multiphase model; See section Single fluid phase (p. 82) for details.

The particle phase should be set as a secondary phase and the momentum exchange terms between the fluids and particles are calculated by Rocky. Therefore, the user does not need to set momentum transfer coefficients between the particle and fluid phases. However, in the case of more than one fluid phase, the phase interaction between fluid phases should be properly defined during this step. The material used in the particle phase must be used only for this phase. Additional setup operations related to the particle phase will be performed by Rocky.

<!-- page: 82 -->

Since Rocky is responsible for the particulate phase solution, the solid volume fraction and velocities information should come from the DEM solver. Thereby, the particulate phase velocities and volume fractions should be set equal to 0 in all boundaries.

Also, the particle volume fraction and velocities should be set to 0 during the case initialization when the Multiphase coupling approach is being used. Particle volume fractions will be updated during the coupling initialization process. The user also has the option of providing the initial flow field of the fluid to Rocky no matter whether the multi-phase or the single-phase approach is used.

**Note:**

When setting up the multiphase solution, the secondary phase created to model the particles should have volume fraction equal to 0 for the entire domain. Rocky will initialize the secondary phase according to the initial particle state in Rocky. There is no need to care about the secondary phase velocity as it is not used in the coupling simulation.

It is also possible to initialize the coupling using a Fluent data file with an initial flow field. In this case also the volume fractions of the particle phase must be 0 throughout the domain.

#### 8.3.2. Single fluid phase

If a simulation comprises only one fluid phase, the single-phase coupling detailed in section Singlephase coupling (p. 18) is the indicated coupling approach instead of the more general multiphase coupling. As the single-phase approach makes it unnecessary for conservation equations (section Multiphase coupling (p. 16)) to be solved for the solid phase, this reduces the computational load thereby speeding up the simulation. In addition to being faster, the single-phase approach tends also to be more robust when compared to the multiphase approach.

#### 8.3.3. Numerics

Phase Coupled SIMPLE method should be used as pressure-velocity coupling method in the multiphase coupling approach. First Order should be used as the transient scheme. Be careful to choose a reasonable time step. Time step size will be updated after coupling starts, in order to be an integer multiple of the Rocky time step.

**Note:**

For the single-phase coupling approach, any pressure-velocity coupling method can be chosen.

#### 8.3.4. Solution data export

By default, Rocky does not export simulation data without specific input from the user. In order to enable transient solution files, you must specify that Rocky export the simulation data as usually done in Fluent. When enabled, the transient solution files are saved in the simulation sub-folder of the Rocky project.

<!-- page: 83 -->

The only way to quantify the amount of particle volume inside a cell in Fluent is by post-processing the Rocky User-Defined Memory for particle volume fraction. Section Particle phase User-Defined Memories (UDMs) (p. 83) describes the particle phase UDMs that are available for post-processing.

**Note:**

This is true even for the single phase coupling approach, as Fluent does not provide information about the porosity profile for post-processing.

#### 8.3.5.Third-party User-Defined Functions (UDFs)

In order to perform two-way coupled simulations with Fluent, Rocky automatically employs its own set of User-Defined Functions (UDFs) and reserves an amount of User-Defined Memory (UDM) for the coupling according to the procedures described by the Fluent Customization Manual. In order to not conflict with Rocky UDFs, third-party UDFs that are part of the simulation must comply with the following:

• The third-party UDFs must be loaded automatically by the Fluent case.

• If third-party UDMs are employed, they must be reserved and accessed by the third-party UDF according to the section Reserving UDM Variables of the Fluent Customization Manual.

• If third-party UDMs are employed, the third-party UDFs must support unloading and reloading.

#### 8.3.6. Particle phase User-Defined Memories (UDMs)

Table Particle phase User-Defined Memories (UDMs) (p. 83) details the physical quantities related to the particle phase that are available as User-Defined Memories (UDMs) in Fluent resulting from twoway coupled simulations.

Table 8.1: Rocky user-defined memories about the particle phase for post-processing in Fluent. UDMs 11 though 13 are available only in thermal simulations. The numeration of the UDMs may contain an offset if the case employs third-party UDMs according to section Third-party User-Defined Functions (UDFs) (p. 83).

| UDM | Particle Phase Property | Unit |
|---|---|---|
| 0 | Volume fraction | - |
| 1 | Volume fraction source |  |
| 2 | Average velocity X |  |
| 3 | Average velocity Y |  |
| 4 | Average velocity Z |  |
| 5 | Explicit momentum source X |  |
| 6 | Explicit momentum source Y |  |
| 7 | Explicit momentum source Z |  |

<!-- page: 84 -->

| UDM | Particle Phase Property | Unit |
|---|---|---|
| 8 | Implicit momentum source X |  |
| 9 | Implicit momentum source Y |  |
| 10 | Implicit momentum source Z |  |
| 11 | Average temperature |  |
| 12 | Explicit energy source |  |
| 13 | Implicit energy source |  |

### 8.4. 2-way coupling limitations

By employing Fluent as described in section Two-way coupling algorithm (p. 69) to simulate the transient state of the CFD domain as it is affected by the solid phase, the two-way coupling overcomes the limitations of the one-way coupling mentioned in section 1-way coupling limitations (p. 76) at the expense of being more computationally demanding.

The following limitations apply to the current version of the two-way DEM-CFD coupling module between Ansys Fluent and Rocky:

**Note:**

Unless otherwise specified, these limitations apply to both multiphase and single phase coupling approaches.

• Only 3D, unsteady and double precision Fluent cases are supported.

• Fixed-time steps must be used (no time step adaptation).

• Meshes with polyhedral cells around shadow boundaries are not supported.

• Fluent is not allowed to use GPUs.

• Eulerian Wall Film model is not supported.

• Dense Discrete Phase Model (DDPM) is not supported.

• Boiling model is not supported.

• Evaporation/Condensation model is not supported.

• Multi-Fluid VOF model is not supported.

• (Single phase only) Porous zones as participating domains are not supported.

• (Multiphase only) Both the Volume Fraction and Backflow Volume Fraction of the dispersed phase handling the particulate phase must be set to 0 at all boundaries.

<!-- page: 85 -->

• (Multiphase only) Pressure-Velocity Coupling Scheme must be set to Phase Coupled SIMPLE.

• Fixed values in variables for cell zones are not supported.

• All Rocky particle sets are be combined to form a single equivalent Eulerian phase in Fluent.

• Turbulence dispersion model is only valid for k-epsilon, k-omega and RSM viscous models.

• Remeshing is not compatible with sub-stepping method.

• Fluent beta features are not allowed.

<!-- page: 86 -->

<!-- page: 87 -->

## Chapter 9: 2-way Fluent semi-resolved coupling

The semi-resolved method is an approach to numerically solve the conservation equations of fluid flows over solid boundaries based on the Immersed Boundary Method (IBM) [39] (p. 93). The IBM is an alternative to the more widely used Body-Fitted Methods (BFM), which are predominant in the use of computational tools to solve fluid flows. Although both are eulerian grid-based methods and can solve the same set of equations, there are two main differences between them: the grids used and the approach to solve boundary conditions of immersed bodies. This leads to a specific set of problems that are best suited to each method. Very complex problems that would be unsolvable (or very expensive to solve) using the BFM approach have a relatively simple solution using IBM. The IBM approach is particularly useful to solve problems where a body is immersed in fluid and fits into the following conditions:

• The immersed body has a dimension of at least one order of magnitude bigger than the cells used to solve the fluid flow field.

• The body needs to move across the fluid domain.

• The body has flexible or moving surfaces.

In this section, a basic technical overview of the semi-resolved method is presented, as well as guidelines to facilitate the choice of when and how to use the semi-resolved approach to solve DEM-CFD coupling problems.

### 9.1.Technical aspects of the semi-resolved method

#### 9.1.1. Grid

Traditional BFM methods rely on the use of body-fitted grids. When the mesh is constructed, gridgenerating algorithms build it around the immersed body, conforming the grid to its geometry. This method has several advantages, but the main one is that the boundary conditions on the interface between the immersed body and the fluid are very easy to implement.

However, this approach severely limits the ability to model moving objects or moving boundaries, because every time that a boundary moves, the mesh has to be reconstructed to fit the body in its new position. This can result in very expensive solutions, where mesh generating algorithms need to be used at every timestep.

On the other hand, the semi-resolved approach is based on the use of fixed grids, that do not conform to the immersed body shape, resulting in a decoupling of the positioning of the body related to grid elements, allowing it to be freely moved across the fluid domain without the need of remeshing at every timestep.

<!-- page: 88 -->

#### 9.1.2. Boundary Conditions

For the BFM, applying boundary conditions is quite straightforward, due to the fact that there are grid elements at the walls of the body. Thus, a non-slip condition, for example, is very easily implemented in the momentum equations. However, in the semi-resolved the process to calculate the boundary conditions is not so simple, requiring the use of a forcing function.

In the semi-resolved method, particles are treated as immersed solids that can be moved freely across the domain without the use of body-fitted meshes. A discrete forcing function is applied: the conservation equations are discretized without accounting for the presence of the body; then, the boundary conditions are implemented using the information available at the cells located near the immersed boundary. Their values are interpolated, allowing for the determination of the property at the surface of the body.

### 9.2. Usage guidelines: Unresolved vs. Semi-Resolved

Due to its characteristics, the semi-resolved approach requires a mesh that has cell sizes several times smaller than the characteristic length of the body that is immersed in the fluid. This is crucial for the correct characterization of flow using this method, since viscous (shear) and pressure (normal) forces need to be accurately obtained in the surface, in order to be able to predict the influence of the fluid on the particle and its velocity.

The method is called semi-resolved due to the fact that the flow field is evaluated at the surface, allowing for more precise prediction of the forces that the fluid exerts on the particle. The semi-resolved method should be used over the unresolved method when the following conditions are met:

• The particles are at least an order of magnitude bigger than the cell sizes.

• There is a need to accurately predict the forces acting on the particles.

• The effects of the particles on the fluid flow are not negligible.

• The shape of the particle is relevant for the interaction with the fluid flow.

• The particles are flexible or have moving parts.

On the other hand, the unresolved method does not require a mesh so refined as the semi-resolved, since the fluid forces that act on the particles are obtained through the use of correlations and are implemented as source terms in the conservation equations. In the unresolved method, the mesh should have cells larger than the particles.

However, the accuracy of the solution obtained through the unresolved method depends heavily on the models utilized. If, for example, the shape of the particle has not been taken into account during the development of the selected fluid-particle interaction model, such as the drag correlation, this error is going to be propagated to the solution obtained. Also, the fluid forces influencing the particle are implemented as acting on its centroid, impossibilitating gradient of forces across the particles to be evaluated. Therefore, situations where the unresolved method is more appropriate involve the following conditions:

• The mesh is relatively coarse when compared to the size of the particle (cells should ideally be an order of magnitude bigger).

<!-- page: 89 -->

• Particles have more general shapes (such as spheres), which are usually covered under the most common interfacial force models.

• The gradient of forces acting across the particle surface can be neglected.

Finally, a factor that should be considered when selecting the methodology to be used is the computational power available. Usually the requirement of high resolution meshes on the semi-resolved method is going to lead to a higher computational cost. However, the use of remeshing technique can be considered as an alternative to allow for more affordable solutions. With it, the mesh can be refined only at the surface of the particle. Then, for every timestep, the mesh can be recalculated, allowing for a coarser mesh on the domain in general, which can reduce heavily the time required to complete a simulation.

<!-- page: 90 -->

<!-- page: 91 -->

**Bibliography**

[1] Michaelides, E., Crowe, C., and Schwarzkopf, J.. Multiphase Flow Handbook.. Mechanical and aerospace engineering. CRC Press LLC. 2016.

[2] Crowe, C., Schwarzkopf, J., Sommerfeld, M., and Tsuji, Y.. Multiphase Flows with Droplets and Particles, Second Edition.. Taylor & Francis. 2011.

[3] Vasquez, S. A. and Ivanov, V.. A phase coupled method for solving multiphase problems on unstructured meshes.. Fluids Engineering Division Summer Meeting, Boston, Massachusetts. ASME. 2000.

[4] Hutchinson, B. and Raithby, G.. A multigrid method based on the additive correction strategy. Numererical Heat Transfer, 9:511–537. 1986.

[5] Patankar, S.. Numerical Heat Transfer and Fluid Flow.. Series in computational methods in mechanics and thermal sciences. Taylor & Francis. 1980.

[6] Bierwisch, C., Kraft, T., Riedel, H., and Moseler, M.. Three-dimensional discrete element models for the granular statics and dynamics of powders in cavity filling.. Journal of the Mechanics and Physics of Solids, 6257:10–31. 2009.

[7] Rowe, P. N., Claxton, K. T., and Lewis, J. B.. Heat and mass transfer from a single sphere in an extensive flowing fluid.. Transactions of the Institution of Chemical Engineers, 43:14–31. 1965.

[8] Miyauchi, T., Kikuchi, T., and Hsu, K.-H.. Limiting sherwood number of sphere packed beds by electrical method.. Chemical Engineering Science, 31:493 – 498. 1976.

[9] Turner, G. A. and Otten, L.. Values of thermal (and other) parameters in packed beds.. Ind. Eng. Chem. Proc. Des. Dev., 12(4):417–424. 1973.

[10] Gunn, D. and De Souza, J. F. C.. Heat transfer and axial dispersion in packed beds.. Chemical Engineering Science, 29:1363–1371. 1974.

[11] Littman, H. and Silva, D. E.. Gas-particle heat transfer coefficient in packed beds at low Reynolds number. Proceeding of 4th International Heat Transfer Conference, Versilles, France. 1970.

[12] Gunn, D.. Transfer of heat or mass to particles in fixed and fluidised beds.. Int. J. Heat Mass Transfer, 21:467–476. 1978.

[13] Bejan, A.. Convection Heat Transfer.. Wiley. 2013.

[14] E, M.. Particles, Bubbles And Drops: Their Motion, Heat And Mass Transfer.. World Scientific Publishing Company. 2006.

[15] Bergman, T., Incropera, F., DeWitt, D., and Lavine, A.. Fundamentals of Heat and Mass Transfer.. Wiley. 2011.

[16] Molerus, O.. Heat transfer in moving beds with a stagnant interstitial gas.. International Journal of Heat and Mass Transfer, 40:4151–4159. 1997.

[17] Batchelor, G. K. and O’Brien, R. W.. Thermal or electrical conduction through a granular material.. Proceedings of the Royal Society of London, 355:313–333. 1977.

<!-- page: 92 -->

[18] Zabrodsky, S. S.. Hydrodynamics and Heat Transfer in Fluidized Beds.. MIT Press, Cambridge, MA. 1966.

[19] Vargas, W. L. and McCarthy, J. J.. Stress effects on the conductivity of particulate beds.. Chemical Engineering Science, 57:3119–3131. 2002.

[20] Gosman, A. D. and Ioannides, E.. Aspects of computer simulation of liquid-fueled combustors.. Energy Journal, 7:482–490. 1983.

[21] Dennis, S., Singh, S., and Ingham, D.. The steady flow due to a rotating sphere at low and moderate Reynolds numbers.. Journal of Fluid Mechanics, 101:257–279. 1980.

[22] Dandy, D. S. and Dwyer, H. A.. A sphere in shear flow at finite Reynolds number: effect of shear on particle lift, drag, and heat transfer.. J. Fluid Mech, 216:381–410. 1990.

[23] Mei, R.. An approximate expression for the shear lift force on a spherical particle at finite Reynolds number.. International Journal of Multiphase Flow, 18:145–147. 1992.

[24] Saffman, P. G.. Corrigendum to: The lift on a small sphere in a slow shear flow.. J.Fluid Mech, 31:624. 1968.

[25] Saffman, P. G.. The lift on a small sphere in a slow shear flow.. J.Fluid Mech, 22:385–400. 1965.

[26] Lewis, D. A. and Davidson, J. F.. Pressure drop for bubbly gas-liquid flow through orifice plates and nozzles.. Chem.Eng. Res. Des., 63:149–156. 1985.

[27] Paladino, E. E. . Estudo do escoamento multifásico em medidores de vazão do tipo pressão diferencial.. PhD thesis, Universidade Federal de Santa Catarina, SC. 2005.

[28] Ishii, M.; Mishima, K. . Two fluid model and hydrodynamic constitutive relations.. Nuclear Engineering and Design, 82:107–126. 1984.

[29] Koch, D. L. and Hill, R. J. . Inertial effects in suspension and porousmedia flows.. Annual Review of Fluid Mechanics, 33(1):619–647. 2001.

[30] Benyahia, S., Syamlal, M., and O’Brien, T. J. . Extension of hill–koch–ladd drag correlation over all ranges of reynolds number and solids volume fraction.. Powder Technology, 162(2):166–174. 2006.

[31] Koch, D. L. and Hill, R. J.. Inertial effects in suspension and porousmedia flows.. Annual Review of Fluid Mechanics, 33(1):619–647. 2001.

[32] Kuipers, J., Van Duin, K., Van Beckum, F., and Van Swaaij, W. P. M.. A numerical model of gas-fluidized beds.. Chemical engineering science, 47(8):1913–1924. 1992.

[33] Gera, D., Gautam, M., Tsuji, Y., Kawaguchi, T., and Tanaka, T.. Computer simulation of bubbles in largeparticle fluidized beds.. Powder Technology, 98(1):38–47. 1998.

[34] Syamlal, M. and O’Brien, T.. Computer simulation of bubbles in a fluidized bed.. AlChE Symposium Series, 85:22–31. 1989.

[35] Syamlal, M. and O’Brien, T.. The derivation of a drag coefficient formula from velocity-voidage correlations. The derivation of a drag coefficient formula from velocity-voidage correlations. 1987.

[36] Di Felice, R.. The voidage function for fluid-particle interaction systems.. International Journal of Multiphase Flow, 20:153–159. 1994.

<!-- page: 93 -->

[37] Huilin, L. and Gidaspow, D. . Hydrodynamics of binary fluidization in a riser: Cfd simulation using two granular temperatures.. Chemical Engineering Science, 58:3777–3792. 2003.

[38] Gidaspow, D.. Multiphase Flow and Fluidization. Academic Press}. 1994.

[39] Peskin, C.. Flow patterns around heart valves: a numerical method.. Journal of Computational Physics,10:252–271. 1972.

[40] Drew, D.. Mathematical modeling of two-phase flow.. Annual Review of Fluid Mechanics, 15:261–291. 1993.

[41] Pritchard, P. J.. McDonald’s Introduction to Fluid Mechanics.. John Wiley & Sons, 8th edition edition. 2011.

[42] Crowe, C., Schwarzkopf, J., Sommerfeld, M., and Tsuji, Y.. Multiphase Flows with Droplets and Particles, Second Edition.. Taylor & Francis. 2011.

[43] Ansys® CFX, Release 2019 R3. Help System, Theory Guide. Ansys, Inc. 2019.

[44] Ansys® Fluent, Release 2019 R3. Help System, Theory Guide. Ansys, Inc. 2019.

[45] DallaValle, J. M.. Micromeritics: the technology of fine particles.. Pitman Pub. Corp. 1948.

[46] Morsi, S. A. and Alexander, A. J.. An investigation of particle trajectories in two-phase flow systems.. Journal of Fluid Mechanics, 55(2):193–208. 1972.

[47] Haider, A. and Levenspiel, O.. Drag coefficient and terminal velocity of spherical and nonspherical particles.. Powder Technology, 58:63–70. 1989.

[48] Ganser, G. H.. A rational approach to drag prediction of spherical and nonspherical particles.. Powder Technology, 77:143–152. 1993.

[49] Marheineke, N. and Wegener, R.. Modeling and application of a stochastic drag for fibers in turbulent flow. International Journal of Multiphase Flow, 37:136–148. 2011.

[50] Wen, C. and Yu, Y.. Mechanics of fluidization.. The Chemical Engineering Progress Symposium Series, 162:100–111. 1966.

[51] Gidaspow, D.. Multiphase Flow and Fluidization: Continuum and Kinetic Theory Descriptions.. Elsevier Science. 2012.

[52] Ergun, S.. Fluid flow through packed columns.. Chem. Eng. Prog., 48:89–94. 1952.

[53] Gidaspow, D., Bezburuah, R., and Ding, J.. Hydrodynamics of circulating fluidized beds: Kinetic theory approach.. Engineering foundation conference on fluidization, volume 7, pages 75–82, Brisbane, Australia. 1993.

[54] Xu, B.H. and Yu, A.B.. Numerical simulation of the gas-solid flow in a fluidized bed by combining discrete particle method with computational fluid dynamics. Chemical Engineering Science. 52. 2785–2809. 1997.

[55] Cundall, P. A. and Strack, D. L.. A discrete numerical model for granular assemblies. Geotechnique. 29 (1). 47–65. 1979.

<!-- page: 94 -->

[56] Tsuji, Y. and Kawaguchi, T. and Tanaka, T.. Discrete particle simulation of two-dimensional fluidized bed. Powder Technology. 77. 79–87. 1993.

[57] Hoomans, B.P.B. and Kuipers, J.A.M. and Briels, W.J. and Van Swaaij, W.P.M.. Discrete particle simulation of bubble and slug formation in a two-dimensional gas fluidised bed: a hard-sphere approach. Chemical Engineering Science. 51. 99–118. 1996.

[58] Hoomans, B.P.B. and Kuipers, J.A.M. and Van Swaaij, W.P.M.. Granular dynamics simulation of segregation phenomena in bubbling gas-fluidised beds. Powder Technology. 109. 41–48. 2000.

[59] Xu, B.H. and Yu, A.B. and Chew, S.J. and Zulli, P.. Numerical simulation of the gas-solid flow in a bed with lateral gas blasting. Powder Technology. 109. 13–26. 2000.

[60] Feng, Y.Q. and Yu, A.B.. Assessment of model formulations in the discrete particle simulation of gas-solid flow. Industrial & Engineering Chemistry Research. 43. 1713–1728. 2004.

[61] Ye, M., Van der Hoef, M., and Kuipers, J.. A numerical study of fluidization behavior of geldart a particles using a discrete particle model.. Powder Technology. 139. 129–139. 2004.

[62] Ye, M. and Van der Hoef, M.A. and Kuipers, J.A.M.. From discrete particle model to a continuous model of Geldart A particles. Chemical Engineering Research and Design. 83. 833–843. 2005.

[63] Goldschmidt, M.J.V. and Beetstra, R. and Kuipers, J.A.M.. Hydrodynamic modelling of dense gasfluidised beds: comparison of the kinetic theory of granular flow with 3D hard-sphere discrete particle simulations. Chemical Engineering Science. 57. 2059–2075. 2002.

[64] Lutz Vogel and Wolfgang Peukert. From single particle impact behaviour to modelling of impact mills. Chemical Engineering Science. 60 (18). 5164–5176. 2005.

[65] Fengnian Shi and Toni Kojovic. Validation of a model for impact breakage incorporating particle size effect. International Journal of Mineral Processing. 82 (3). 156–163. 2007.

[66] Alexander Potapov and Timothy Donahue. Technical Report Rocky DEM, Inc.: Computer simulation of coal breakage in conveyor transfer chutes with Rocky discrete element method package. 2012.

[67] Tavares, Luis and King, R.P. Single-particle fracture under impact loading. International Journal of Mineral Processing. 54. 1–28. 1998.

[68] Carvalho, Rodrigo M. and Tavares, L. M.. Predicting the effect of operating and design variables on breakage rates using the mechanistic ball mill model. Minerals and Engineering. 43. 91–101. 2013.

[69] Tavares, L. M. and Carvalho, R. M.. Modeling breakage rates of coarse particles in ball mills. Mineral Engineering. 22. 650–659. 2009.

[70] Tavares, L. M.. Analysis of particle fracture by repeated stressing as damage accumulation. Powder Technology. 90 (3). 327–339. 2009.

[71] Tavares, L. M. and King, R. P.. Modeling of particle fracture by repeated impacts using continuum damage mechanics. Powder Technology. 123 (2). 138–146. 2002.

[72] Malone, K. F. and Xu, B. H.. Determination of contact parameters for discrete element method simulations of granular systems. Particuology. 6. 521–528. 2008.

<!-- page: 95 -->

[73] Pasha, M. and Dogbe, S. and Hare, C. and Hassanpour, A. and Ghadiri, M.. A linear model of elastoplastic and adhesive contact deformation. Granular Matter. 16. 151–162. 2014.

[74] Massih Pasha. "Modelling of flowability measurement of cohesive powders using small quantities". PhD Thesis. University of Leeds. 2013.

[75] Johnson, K. L. and Kendal, K. and Roberts, A. D.. Surface energy and the contact of elastic solids. Proceedings of the Royal Society A: Mathematical, Physical and Engineering Sciences. 324. 301–313. 1971.

[76] Johnson, K. L.. Contact mechanics. Cambridge University Press. 1985.

[77] Ai, J. and Chen, J. F. and Rotter, J. M. and Ooi, J. Y.. Assessment of rolling resistance models in discrete element simulations. Powder Technology. 206. 269–282. 2010.

[78] Wensrich, C. M. and Katterfeld, A.. Rolling friction as a technique for modelling particle shape in {DEM}. Powder Technology. 217. 409–417. 2012.

[79] Schwager, T. and P\"{o}schel, T.. Coefficient of restitution and linear-dashpot model revisited. Granular Matter. 60 (18). 465–469. 2007.

[80] Tsuji, Y. and Tanaka, T. and Ishida, T.. Lagrangian numerical simulation of plug flow of cohesionless particles in a horizontal pipe. Powder Technology. 71. 239–250. 1992.

[81] Walton, O. R. and Braun, R. L.. Viscosity, granular-temperature, and stress calculations for shearing assemblies of inelastic, frictional disks. Journal of Rheology. 30. 948–980. 1896.

[82] Barrios, G. K. P. and Carvalho, R. M. and Tavares, L. M.. Modeling breakage of monodispersed particles in unconfined beds. Minerals Engineering. 24. 308–318. 2011.

[83] Guo, Y. and Wassgreen C. and Curtis, J. S. and Xu, D.. A bonded sphero-cylinder model for the discrete element simulation of elastic-plastic fibers. Chemical Engineering Science. 175. 118–129. 2018.

[84] Potapov, A. V. and Campbell, C. S.. A three-dimensional simulation of brittle solid fracture. International Journal of Modern Physics. 7 (5). 717–729. 1996.

[85] Antypov, D. and Elliott, J. A.. On an analytical solution for the damped Hertzian spring. Europhysics Letters. 94 (5). 2011.

[86] Hertz, H.. {\"Uber} die ber\"uhrung fester elastischer k\"orper ({On} the contact of elastic solids). English translation, Macmillan, London, 1896.. 92. 156–171. 1896.

[87] Qiu, X. and Potapov, A. and Song, M. and Nordell, L.. Prediction of wear of mill lifters using discrete element method. "2001 SAG Conference Proceedings". 2001.

[88] Archard, J. F.. Wear theory and mechanisms. "Wear control handbook". American Society of Mechanical Engineers. 1980.

[89] Qiu, X., Potapov, A., Song, M., and Nordell, L.. Prediction of wear of mill lifters using discrete elementmethod.. SAG Conference Proceedings. 2001.

[90] Lommen, S. and Schott, D. and Lodewijks, G.. {DEM} speedup: stiffness effects on behaviour of bulk material. Particuology. 12. 107–112. 2014.

<!-- page: 96 -->

[91] Brown, S.. Measures of shape: skewness and kurtosis. https://brownmath.com/stat/shape.htm.2008–2017.

[92] Vargas, W. L. and McCarthy, J. J.. Heat conduction in granular materials. AIChE Journal. 47 (5). 1052–1059. 2001.

[93] Batchelor, G. K. and O'Brien, R. W.. Thermal or electrical conduction through a granular material. Proc. R. Soc. Lond. A.. 355. 313–333. 1977.

[94] Morris, A. B. and Pannala, S. and Ma, Z. and Hrenya, C. M.. Development of soft-sphere contact models for thermal heat conduction in granular flows. AIChE Journal. 62 (12). 4526–4535. 2016.

[95] Bierwisch, C. and Kraft, T. and Riedel, H. and Moseler, M.. Three-dimensional discrete element models for the granular statics and dynamics of powders in cavity filling. Journal of the Mechanics and Physics of Solids. 6257. 10–31. 2009.

[96] Radl, S. and Radeke, C. and Khinast, J. G. and Sundaresan, S.. Parcel-Based Approach for the Simulation of Gas-Particle Flows.. Proceedings of the 8th international Conference on CFD in the Oil and Gas, Metallurgical and Process Industries.. 124–134. 2011.

[97] Ottosen, N. S. and Ristimaa, M.. The mechanics of constitutive modeling. Elsevier. 2005.

[98] Potapov, A. V. and Campbell, C. S.. Computer simulation of impact-induced particle breakage. Powder Technology. 81. 207–216. 1994.

[99] Potapov, A. V. and Campbell, C. S. and Hopkins, M. A.. A two-dimensional dynamic simulation of solid fracture. {Part I}: description of the model. International Journal of Modern Physics. 6 (3). 371–398. 1995.

[100] Jeffrey, A. and Dai, H. H.. Handbook of mathematical formulas and integrals. Academic Press. 2008.

[101] Schmidt, M.. Modellierung der Zerkleinerung in Profilwalzenbrechern. Technischen Universit  t Bergakademie Freiberg. 2011.

[102] Mikami, T. and Kamiya, H. and Horio, M.. Numerical simulation of cohesive powder behavior in a fluidized bed. Chemical Engineering Science. 53 (10). 1927–1940. 1997.

[103] Nase, S. T. and Vargas, W. L. and Abatan, A. A. and McCarthy, J. J.. Discrete characterization tools for cohesive granular material. Powder Technology. 116. 214–223. 2001.
