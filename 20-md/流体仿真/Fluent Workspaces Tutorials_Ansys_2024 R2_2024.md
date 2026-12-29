---
id: "2aa394a659aa"
title: "Fluent-Workspaces-Tutorials"
authors: "Ansys"
edition: "2024-R2"
year: "2024"
kind: "book"
topic: "NA"
pages: ""
ocr: "auto"
quality: "ok"
sha256: "2aa394a659aa82a532ac4d9801e25d808dbda33860e4ca10b06b1857e73ada9a"
src: "10-source/Fluent Workspaces Tutorials_Ansys_2024 R2_2024"
files: "1"
added: "2026-12-16"
missing: ""
---

<!-- page: 1 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p1_1.jpg)

\nsys 2024/R2

POWERING INNOVATION THAT DRIVES HUMAN ADVANCEMENT

®2024 ANSYS, Inc. or its affiliated companies Nn ized use 1C r duplication is prohibite

**Fluent Workspaces Tutorials**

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

- 1. Fluent Icing Tutorials
- 1.1. In-Flight Icing Tutorial Using Fluent Icing .
- 1.1.1. Fluent Airflow on a Rough NACA0012 Airfoil
- 1.1.1.1. Introduction .....
- 1.1.1.2. Problem Description .
- 1.1.1.3. Setup and Solution
- 1.1.1.3.1. Preparation .
- 1.1.1.3.2. Setup .
- 1.1.1.3.3. Solution . 9
- 1.1.1.3.4. Post-processing 22
- 1.1.1.4. Summary . . . . . . . 23
- 1.1.2. Droplet Impingement on the NACA0012 23
- 1.1.2.1. Monodispersed Calculation 24
- 1.1.2.2. Langmuir-D Distribution .... 28
- 1.1.2.3. Post-Processing Using Viewmerical 33
- 1.1.3. Fluent Icing Ice Accretion on the NACA0012 43
- 1.1.4. Postprocessing an Ice Accretion Solution Using CFD-Post Macros 50
- 1.1.5. Multi-Shot Ice Accretion with Automatic Remeshing .. 56
- 1.1.6. Multi-Shot Ice Accretion With Automatic Remeshing – Postprocessing Using CFD-Post 63
- 1.1.7. FENSAP Airflow on the Clean NACA0012 Airfoil . 69
- 1.1.7.1. FENSAP Airflow Solution on a Clean NACA0012 Airfoi 69
- 1.1.8. FENSAP Airflow Solution on the Rough NACA0012 Airfoil 73
- 1.1.9. Scheduling a Sequence of Runs With Fluent Icing 78
- 1.1.9.1. Introduction . . . . . . . . . 78
- 1.1.9.2. Problem Description . 78
- 1.1.9.3. Setup and Solution . 78
- 1.1.9.3.1. Preparation . 78
- 1.1.9.3.2. Setup . 79
- 1.1.9.3.3. Post-processing 112
- 1.1.9.4. Summary .... 117
- 1.2. Droplet Impingement Using Fluent Icing 117
- 1.2.1. Droplet Impingement on a Complete Aircraft 117
- 1.2.1.1. Introduction . 118
- 1.2.1.2. Problem Description 118
- 1.2.1.3. Setup and Solution 118
- 1.2.1.3.1. Preparation . 119
- 1.2.1.3.2. Setup . . . . . . . . 119
- 1.2.1.3.3. Solution .. 129
- 1.2.1.4. Summary .. 131
- 1.2.2. Splashing and Bouncing by Post-processing on a NACA23012 Airfoil 131
- 1.2.2.1. Introduction . 131
- 1.2.2.2. Problem Description 131
- 1.2.2.3. Setup and Solution 132
- 1.2.2.3.1. Preparation . 132
- 1.2.2.3.2. Setup . . . . 133
- 1.2.2.3.3. Solution .. 141
- 1.2.2.4. Summary . . . . . . 144
- 1.2.3. Splashing and Bouncing with Reinjection on a Three-Element Airfoil 144
- 1.2.3.1. Introduction . 144

<!-- page: 4 -->

- 1.2.3.2. Problem Description . 144
- 1.2.3.3. Setup and Solution . 144
- 1.2.3.3.1. Preparation . 145
- 1.2.3.3.2. Setup . . 145
- 1.2.3.3.3. Solution . 160
- 1.2.3.4. Summary . 165
- 1.3. Ice Accretion Using Fluent Icing . 165
- 1.3.1. Ice Accretion at High Speed 165
- 1.3.1.1. Introduction . 165
- 1.3.1.2. Problem Description 166
- 1.3.1.3. Setup and Solution 166
- 1.3.1.3.1. Preparation 166
- 1.3.1.3.2. Setup . 167
- 1.3.1.3.3. Solution . 182
- 1.3.1.4. Summary .. 184
- 1.3.2. Ice Shedding on an Engine Fan Blade 184
- 1.3.2.1. Introduction . 184
- 1.3.2.2. Limitations ... 184
- 1.3.2.3. Problem Description . 185
- 1.3.2.4. Setup and Solution 185
- 1.3.2.4.1. Preparation 185
- 1.3.2.4.2. Setup . 186
- 1.3.2.4.3. Solution . 217
- 1.3.2.5. Summary . 223
- 1.4. Multishot Icing with Automatic Remeshing Tutorial 223
- 1.4.1. Limitations . . . . 223
- 1.4.2. Multishot Glaze Ice with Automatic Remeshing Using Fluent Meshing . 223
- 1.4.2.1. Introduction . 224
- 1.4.2.2. Problem Description 224
- 1.4.2.3. Setup and Solution 226
- 1.4.2.3.1. Preparation 226
- 1.4.2.3.2. Setup . . 227
- 1.4.2.3.3. Solution 247
- 1.4.2.3.4. Post-processing . . 249
- 1.4.2.4. Summary ... 251
- 1.4.3. Multishot Icing with Automatic Remeshing - Run in Batch Mode . 251
- 1.4.4. Multishot Glaze Ice with Automatic Remeshing - Postprocessing Using CFD-Post 255
- 1.5. Anti-Icing CHT Using Fluent Icing Tutorial . 263
- 1.5.1. Introduction 264
- 1.5.2. Problem Description 264
- 1.5.3. Setup and Solution . . 265
- 1.5.3.1. Preparation . 265
- 1.5.3.2. Setup . . . . . . . . . . 265
- 1.5.3.3. Solution .. 291
- 1.5.4. Summary . 294
- Fluent Aero Tutorials . 295
- 2.1. Computing Aerodynamic Coefficients on an ONERA M6 Wing at a Range of Angles of Attack . 295
- 2.1.1. Part 1: Using the Fluent Aero GUI and Post Processing . 295
- 2.1.1.1. Introduction . 295
- 2.1.1.2. Launching Fluent Aero and setting up the simulation . 296
- 2.1.1.3. Post Processing . 307

<!-- page: 5 -->

- 2.1.2. Part 2: Using Python Scripting and Project Archiving 344
- 2.1.2.1. Introduction . 344
- 2.1.2.2. Recording a python journal while setting up a simulation 344
- 2.1.2.3. Manually editing the python journal 348
- 2.1.2.4. Executing the python journal (including using Fluent Aero in batch mode on cluster) .... 350
- 2.1.2.5. Archiving the Fluent Aero project and deleting files to save disk space 351
- 2.2. Computing Aerodynamic Coefficients and Wall Heat Flux on a Re- Entry Capsule at Different Altitudes
- in Earth and Mars Atmospheres Using Mixtures .. 352
- 2.3. Introduction to Aircraft Component Groups and Computing Aerodynamic Coefficients on an Aircraft
- at Different Flight Altitudes and Engine Regimes . 404
- 2.4. Computing Aerodynamic Coefficients on an Aircraft Horizontal Tail Wing in a Wind Tunnel Domain
- at Different Mass Flow Rates . 436
- 2.5. Fluent Aero AET – Creating a VBM Input File for Blade Sections 465
- 2.5.1. Introduction . 466
- 2.5.2. Prerequisites 466
- 2.5.3. Problem Description .. . 466
- 2.5.4. Setup and Solution . . 467
- 2.5.4.1. Preparation . 467
- 2.5.4.2. Setup, Solution and Post-processing 468
- 2.5.5. Appendix ... 495
- 2.5.5.1. Using the Results of the AET Workflow in the Fluent Virtual Blade Model 495
- 2.5.5.2. Using the Virtual Blade Model With Fluent Aero 497
- 2.5.6. Summary 502
- 2.5.7. Limitations 502
- Fluent Material Processing Tutorials 503
- 3.1. 3D Polymer Extrusion . . 503
- 3.1.1. Introduction .. . 503
- 3.1.2. Problem Description . 504
- 3.1.3. Setup and Solution . 505
- 3.1.3.1. Preparation . 505
- 3.1.3.2. Launching Ansys Fluent 506
- 3.1.3.3. Setup Your Simulation 506
- 3.1.3.4. General Properties . 509
- 3.1.3.5. Material Properties ... 509
- 3.1.3.6. Cell Zone Properties . . 511
- 3.1.3.7. Boundary Condition Properties . . 511
- 3.1.3.8. Mesh Deformation Properties . 513
- 3.1.3.9. Solution . 514
- 3.1.4. Results . 515
- 3.1.5. Summary 520
- 3.2. Multiple Material Coextruded Tubing 520
- 3.2.1. Introduction . 520
- 3.2.2. Problem Description . . 521
- 3.2.3. Setup and Solution . . 522
- 3.2.3.1. Preparation . 522
- 3.2.3.2. Launching Ansys Fluent 522
- 3.2.3.3. Setup Your Simulation 523
- 3.2.3.4. General Properties . 525
- 3.2.3.5. Material Properties 526
- 3.2.3.6. Cell Zone Properties 528
- 3.2.3.7. Boundary Condition Properties 529

<!-- page: 6 -->

- 3.2.3.8. Mesh Deformation Properties .. 533
- 3.2.3.9. Solution . . . . . . 534
- 3.2.4. Results .. . 536
- 3.2.5. Summary 539
- 3.3. 3D Polymer Blow Molding & Thermoforming . 539
- 3.3.1. Introduction . 539
- 3.3.2. Problem Description .. . 539
- 3.3.3. Setup and Solution .. . 542
- 3.3.3.1. Preparation ... 542
- 3.3.3.2. Launching Ansys Fluent 542
- 3.3.3.3. Setup Your Simulation 543
- 3.3.3.4. General Properties . 545
- 3.3.3.5. Material Properties 546
- 3.3.3.6. Cell Zone Properties . 549
- 3.3.3.7. Layer Properties .. 552
- 3.3.3.8. Fluid Boundary Condition Properties .. . 554
- 3.3.3.9. Contact Boundary Conditions .. . 555
- 3.3.3.10. Mesh Deformation Properties . . 555
- 3.3.3.11. Adaptive Mesh Settings .. 556
- 3.3.3.12. Solution . . . . . . . . . . . . . . . . . 556
- 3.3.4. Results .. . 557
- 3.3.5. Summary 564
- 3.4. Injection Stretch Blow Molding (ISBM) . 564
- 3.4.1. Introduction . 564
- 3.4.2. Problem Description . . 565
- 3.4.3. Setup and Solution .. . 566
- 3.4.3.1. Preparation .. 567
- 3.4.3.2. Launching Ansys Fluent 567
- 3.4.3.3. Setup Your Simulation 567
- 3.4.3.4. General Properties . 570
- 3.4.3.5. Material Properties 571
- 3.4.3.6. Cell Zone Properties . 571
- 3.4.3.7. Layer Properties .. 576
- 3.4.3.8. Boundary Condition Properties . . 576
- 3.4.3.9. Contact Boundary Conditions .. . 577
- 3.4.3.10. Mesh Deformation Properties . 578
- 3.4.3.11. Adaptive Mesh Settings .. 579
- 3.4.3.12. Solution . . . . . . . . . . . . . 580
- 3.4.4. Results ... 584
- 3.4.5. Summary 590
- 3.5. Glass Pressing . . 590
- 3.5.1. Introduction 590
- 3.5.2. Problem Description ......... . 590
- 3.5.3. Setup and Solution ... 591
- 3.5.3.1. Preparation . 592
- 3.5.3.2. Launching Ansys Fluent 592
- 3.5.3.3. Setup Your Simulation 592
- 3.5.3.4. General Properties 595
- 3.5.3.5. Material Properties 596
- 3.5.3.6. Cell Zone Properties 596
- 3.5.3.7. Boundary Condition Properties 598

<!-- page: 7 -->

- 3.5.3.8. Contact Boundary Conditions 600
- 3.5.3.9. Mesh Deformation Properties 601
- 3.5.3.10. Adaptive Mesh Settings . 602
- 3.5.3.11. Solution . 603
- 3.5.4. Results .. 606
- 3.5.5. Summary 612
- 3.6. 3D Inverse Extrusion ..... 612
- 3.6.1. Introduction .. . 612
- 3.6.2. Problem Description ... . 612
- 3.6.3. Setup and Solution ... . 616
- 3.6.3.1. Preparation ....... 616
- 3.6.3.2. Launching Ansys Fluent . 616
- 3.6.3.3. Setup Your Simulation . 617
- 3.6.3.4. General Properties .. . 619
- 3.6.3.5. Boundary Condition Properties . 620
- 3.6.3.6. Solution . . . . . . . . . . . . . 622
- 3.6.4. Results . . . . 624
- 3.6.5. Summary ... 635
- 3.7. Mesh Superposition Technique 635
- 3.7.1. Introduction ... 635
- 3.7.2. Problem Description 636
- 3.7.3. Setup and Solution 639
- 3.7.3.1. Preparation . 639
- 3.7.3.2. Launching Ansys Fluent 640
- 3.7.3.3. Setup Your Simulation ...... 640
- 3.7.3.4. General Properties ... . 643
- 3.7.3.5. Material Properties .. 643
- 3.7.3.6. Cell Zone Properties . 645
- 3.7.3.7. Boundary Condition Properties 647
- 3.7.3.8. Solution 651
- 3.7.4. Results . 655
- 3.7.5. Summary ... . 666
- . Fluent Material Processing Examples . 667
- 4.1. Spinning Simulation of a Non-Symmetric Trilobal Viscoelastic Fiber ...... 667
- 4.1.1. Problem Description .. . 667
- 4.1.2. Setup and Solution . 669
- 4.1.2.1. Preparation . 669
- 4.1.2.2. Mesh .. 670
- 4.1.2.3. Simulation Settings . 670
- 4.1.2.4. Materials . 670
- 4.1.2.5. Cell Zones .. . 670
- 4.1.2.6. Boundary Conditions . 671
- 4.1.2.7. Mesh Deformations ...... 672
- 4.1.2.8. Solution Settings . 672
- 4.1.2.9. Postprocessing . 672
- 4.2. Reinforcements and Pantographing in Rubber Tire Molding 674
- 4.2.1. Problem Description 674
- 4.2.1.1. Concepts Covered in this Example . 676
- 4.2.1.1.1. Orthotropic Fluid Model 676
- 4.2.1.1.2. Orientation of Reinforcements for Flat and Cylindrical Domains 677
- 4.2.1.1.3. Contact With a Solid Mold .. 677

<!-- page: 8 -->

- 4.2.1.1.4. Adaptive Meshing 677
- 4.2.1.1.5. Expressions Utilized 677
- 4.2.2. Setup and Solution ........ . 678
- 4.2.2.1. Preparation . 679
- 4.2.2.2. Mesh . . . . 679
- 4.2.2.3. Simulation Settings . 679
- 4.2.2.4. Materials . . . . . . . . 680
- 4.2.2.5. Cell Zones .. . 681
- 4.2.2.6. Fluid Boundary Conditions . 683
- 4.2.2.7. Interface Boundary Conditions . 686
- 4.2.2.8. Contact Boundary Conditions . 687
- 4.2.2.9. Mesh Deformations ... 688
- 4.2.2.10. Adaptive Meshing 689
- 4.2.2.11. Solution Settings .. 690
- 4.2.2.12. Postprocessing 690
- 4.3. 3D Non-isothermal Flow with a Non-conformal Mesh . . 692
- 4.3.1. Problem Description .. . 693
- 4.3.2. Setup and Solution . . 695
- 4.3.2.1. Preparation ... 696
- 4.3.2.2. Mesh .. 696
- 4.3.2.3. Simulation Settings 696
- 4.3.2.4. Materials . 696
- 4.3.2.5. Cell Zones . . 697
- 4.3.2.6. Boundary Conditions 697
- 4.3.2.7. Solution Settings .... . 698
- 4.3.2.8. Postprocessing . 699
- 4.4. Extrusion of a Foamed Profile . 703
- 4.4.1. Problem Description .. . 703
- 4.4.2. Setup and Solution . . 706
- 4.4.2.1. Preparation ... 707
- 4.4.2.2. Mesh . . 707
- 4.4.2.3. Simulation Settings . 707
- 4.4.2.4. Materials .. . 707
- 4.4.2.5. Cell Zones .. . 708
- 4.4.2.6. Boundary Conditions 708
- 4.4.2.7. Mesh Deformations . . 709
- 4.4.2.8. Solution Settings . 710
- 4.4.2.9. Postprocessing . . 710
- 4.5. Filling of a Sample . . . . . . 713
- 4.5.1. Problem Description . 713
- 4.5.2. Setup and Solution .. . 714
- 4.5.2.1. Preparation 715
- 4.5.2.2. Mesh . . . . 715
- 4.5.2.3. Simulation Settings 715
- 4.5.2.4. Materials . . . . . 715
- 4.5.2.5. Cell Zones . . 716
- 4.5.2.6. Boundary Conditions . . 716
- 4.5.2.7. Solution Settings . 716
- 4.5.2.8. Postprocessing . . 717
- 4.6. 3D Structure Interaction for Die . 719
- 4.6.1. Problem Description .. 719

<!-- page: 9 -->

- 4.6.2. Setup and Solution . . 722
- 4.6.2.1. Preparation 722
- 4.6.2.2. Mesh . . . . 722
- 4.6.2.3. Simulation Settings . 722
- 4.6.2.4. Materials .. . 723
- 4.6.2.5. Cell Zones . 723
- 4.6.2.6. Boundary Conditions . . 724
- 4.6.2.7. Mesh Deformations . . 725
- 4.6.2.8. Solution Settings . 726
- 4.6.2.9. Postprocessing . 726
- 4.7. Thermal Simulation of the Internal Flow of a Fluid in a Channel with One Entry and Four Exits ........ 730
- 4.7.1. Problem Description . 731
- 4.7.2. Setup and Solution . 732
- 4.7.2.1. Preparation .. 732
- 4.7.2.2. Mesh . . 733
- 4.7.2.3. Simulation Settings ... 733
- 4.7.2.4. Materials ... . 733
- 4.7.2.5. Cell Zones . . 734
- 4.7.2.6. Boundary Conditions . 734
- 4.7.2.7. Solution Settings . . 736
- 4.7.2.8. Postprocessing 736
- 4.8. Multilayer Film Casting . . 738
- 4.8.1. Problem Description . 738
- 4.8.2. Setup and Solution .. . 741
- 4.8.2.1. Preparation .... 742
- 4.8.2.2. Mesh . . . . 742
- 4.8.2.3. Simulation Settings . 742
- 4.8.2.4. General . . 743
- 4.8.2.5. Materials .. . 743
- 4.8.2.6. Cell Zones . . 745
- 4.8.2.7. Layers . . 745
- 4.8.2.8. Boundary Conditions . 746
- 4.8.2.9. Mesh Deformations . 747
- 4.8.2.10. Solution Settings ... 747
- 4.8.2.11. Postprocessing . 749
- 4.9. Extrusion of a Rubber Profile With a Metal Insert . 754
- 4.9.1. Problem Description .. . 754
- 4.9.2. Setup and Solution . . 757
- 4.9.2.1. Preparation . 757
- 4.9.2.2. Mesh . . 758
- 4.9.2.3. Simulation Settings . 758
- 4.9.2.4. Materials ... . 758
- 4.9.2.5. Cell Zones . . . . 759
- 4.9.2.6. Boundary Conditions . 759
- 4.9.2.7. Mesh Deformations . . 761
- 4.9.2.8. Solution Settings 761
- 4.9.2.9. Postprocessing . 762
- 4.10. Extrusion of a D-Fender 765
- 4.10.1. Problem Description . 765
- 4.10.2. Setup and Solution . 768
- 4.10.2.1. Preparation . . 768

<!-- page: 10 -->

- 4.10.2.2. Mesh . 768
- 4.10.2.3. Simulation Settings 768
- 4.10.2.4. Materials . 769
- 4.10.2.5. Cell Zones .. 769
- 4.10.2.6. Boundary Conditions 769
- 4.10.2.7. Mesh Deformations . . . . . . . . . . . . . . . . . . 772
- 4.10.2.8. Solution Settings 772
- 4.10.2.9. Postprocessing 773

<!-- page: 11 -->

**List of Figures**

- 1.1. NACA0012 Structured C-Mesh Overview and Close-Up 2
- 1.2. Fluent Icing Workspace 5
- 1.3. NACA0012 Mesh Display 7
- 1.4. Scaled Residuals .... 20
- 1.5. Convergence of Lift and Drag Coefficients of the Clean Airfoil 21
- 1.6.The Residual Values ... 22
- 1.7. Convective Heat Flux Over the Rough NACA0012 Airfoil 22
- 1.8. Convergence of Residuals: Momentum, LWC and Average Residuals 25
- 1.9. Convergence of Total Beta and Change in Total Beta Curves 26
- 1.10. Collection Efficiency of Monodispersed Droplets over a NACA0012 27
- 1.11. LWC of Monodispersed Droplets Around a NACA0012 ...... 28
- 1.12. Collection Efficiency of Droplets with Langmuir-D Distribution over a NACA0012 31
- 1.13. LWC of Droplets with Langmuir-D Distribution Around a NACA0012 32
- 1.14. LWC of a Langmuir D Droplet Cloud over a NACA0012 at an AoA of 4 Degrees, Showing the Shadow
- Zone (Blue Region) 35
- 1.15. Collection Efficiency of a Langmuir D Droplet Cloud on the Surface of the Airfoil at an AoA of 4 De-
- grees 35
- 1.16. Collection Efficiency of a Langmuir D Droplet Cloud on the Surface of the Airfoil at an AoA of 4 De-
- grees 37
- 1.17. Collection Efficiency on the Surface of the Airfoil at an AoA of 4 Degrees, Langmuir D Droplet Solu-
- tions . . . . 40
- 1.18. Collection Efficiency on the Surface, Langmuir D vs. Monodisperse . 42
- 1.19. LWC Distribution and Shadow Zones for 44.4 Micron Droplets (Left) and 6.2 Micron Droplets (Right) 43
- 1.20. Mass Conservation Table Printed in the Log File of Fluent Icing 45
- 1.21. Ice View in Viewmerical Showing Shaded + Wireframe, -25 °C 46
- 1.22. Ice View in Viewmerical Showing Metallic + Smooth, -7.5 °C 47
- 1.23. Ice Shapes at -25, -10, and -7.5 C 48
- 1.24. Film Height Variation Over the Ice at -25, -10, and -7.5 C 49
- 1.25. Ice View with CFD-Post, Ice Cover 52
- 1.26. Ice View in CFD-Post, Ice Cover with Display Mesh 53
- 1.27. Ice View in CFD-Post, Instantaneous Ice Growth over Ice Cover Surface 54
- 1.28. 2D-Plot in CFD-Post, Clean Wall Surface and Ice Cover Surface 55
- 1.29. 2D-Plot in CFD-Post, Ice Thickness Distribution 56
- 1.30. 3-Shots Ice Shape at -7.5 C . 61
- 1.31. Ice Shapes at -7.5 C, Obtained Using One Shot and Three Shots Computations 63
- 1.32. Ice View in CFD-Post, Final Ice Shape 65
- 1.33. Ice View in CFD-Post, Instantaneous Ice Growth over Ice Cover Surface, Final Ice Shape 66
- 1.34. 2D-Plot in CFD-Post, Ice Shapes of the Multishot Simulation 68
- 1.35. NACA0012 Structured C-Mesh Overview and Close-Up 69
- 1.36. Scaled Residuals 71
- 1.37. Convergence of Lift and Drag Coefficients of the Rough Airfoil 72
- 1.38.The Residual Values . 73
- 1.39. Convective Heat Flux Over the Clean NACA0012 Airfoil 73
- 1.40. Scaled Residuals 75
- 1.41. Convergence of Lift and Drag Coefficients of the Rough Airfoil 76
- 1.42.The Residual Values 77
- 1.43. Convective Heat Flux Over the NACA0012 77
- 1.44. Fluent Icing Workspace 81
- 1.45. Grid Mesh Display 84

<!-- page: 12 -->

- 1.46. Ice Shape at 258K and 20 Microns 99
- 1.47. DLR-F6 Mesh .. 118
- 1.48. Fluent Icing Workspace 121
- 1.49. DLR Mesh Display . 123
- 1.50. DLR-F6 Collection Efficiency Contours 130
- 1.51. Collection Efficiency Plots on the Wing Using Viewmerical: Root(Z=4m), Middle(Z=15m),Tip(
- Z=22.5m) . . . . . . 131
- 1.52. Fluent Icing Workspace . 134
- 1.53. NACA23012 Mesh Display 136
- 1.54. NACA23012 Collection Efficiency Contours 142
- 1.55. SLD Clipping Effect of Splashing (Red) And Bouncing (Blue) On the Collection Efficiency 143
- 1.56. Fluent Icing Workspace 147
- 1.57. Three-Element Airfoil Mesh Display 149
- 1.58. NACA0012 Mesh . 166
- 1.59. Fluent Icing Workspace 168
- 1.60. NACA0012 Mesh Display 170
- 1.61. NACA0012 LWC Contours 182
- 1.62. Beak Ice on the NACA0012 Airfoil 183
- 1.63. 10-Degree Rotationally Periodic Section for a Simple Engine Fan Blade 185
- 1.64. Fluent Icing Workspace 187
- 1.65. NACA0012 Mesh Display 190
- 1.66. Air Residuals . 217
- 1.67. Particles Residuals 218
- 1.68. Collection Efficiency on the Blade and Splitter 219
- 1.69. Ice Residuals . . . . . 220
- 1.70. ONERA M6 Swept Wing Geometry and Mesh 225
- 1.71. Fluent Icing Workspace 228
- 1.72. NACA0012 Clean Mesh Display 230
- 1.73. Multishot Automatic Remeshing Ice Shape . 250
- 1.74. Residuals of 1st Shot’s Air Flow Simulation (Left: Script Run; Right: Simulation from the Multishot Icing
- with Automatic Remeshing on the Onera M6 Wing Tutorial) 253
- 1.75. Instant. Ice Growth of 1st Shot Surface Icing Solution (Red: Script Run; Black: Simulation from the
- Multishot Icing with Automatic Remeshing on the Onera M6 Wing Tutorial) . 254
- 1.76.Water Film of 1st Shot Surface Icing Solution (Red: Script Run; Black: Simulation from the Multishot Icing
- with Automatic Remeshing on the Onera M6 Wing Tutorial) 254
- 1.77.Wall Temperature of 1st Shot Surface Icing Solution (Red: Script Run; Black: Simulation from the Multishot
- Icing with Automatic Remeshing on the Onera M6 Wing Tutorial) 255
- 1.78. Computed Ice Shape at the End of the 6th Shot (Left: Script Run; Right: Simulation from the Multishot
- Icing with Automatic Remeshing on the Onera M6 Wing Tutorial) 255
- 1.79. Ice View in CFD-Post,Transparent Ice Cover of the Final Ice Shape 257
- 1.80. Ice View in CFD-Post, Instantaneous Ice Growth over the Final Ice 258
- 1.81. 2D-Plot in CFD-Post, 3rd Shot Ice Shape at Z=0.5 260
- 1.82. 2D-Plot in CFD-Post, Multishot Ice Shapes at a User-Defined Cutting Plane . 262
- 1.83. Fluent Icing Workspace . 278
- 1.84. Piccolo CHT Mesh Display 280
- 1.85. Liquid Water Content and Vapor Pressure 291
- 1.86. CH 292
- 1.87. CHT Convergence and Monitor Plots 293
- 1.88. Final ice Solution . 293
- 2.1.View of the Surface Mesh around the ONERA M6 Wing 296
- 2.2. Boundary Surface Mesh of the ONERA M6 Domain . 296

<!-- page: 13 -->

- 2.3. Initial Input:Design Points Table 303
- 2.4. Convergence of Residuals for Design Point 1 . 305
- 2.5. Convergence History of the Drag Coefficient for Design Point 1 306
- 2.6. Input:Design Points Table after Calculation 306
- 2.7. Summary Table of the Flight Conditions and Convergence Information . 308
- 2.8. Results Table of Aerodynamic Coefficients . 308
- 2.9. Results Table of Aerodynamic Forces . . 309
- 2.10. Results Table of Final Residuals . . 309
- 2.11. Convergence History of the Lift Coefficient for Design Point 7 . 310
- 2.12. Convergence History of the Drag Coefficient for Design Point 7 310
- 2.13. Lift Coefficient vs. Design Point ..... . 311
- 2.14. Drag Coefficient vs. Design Point . 312
- 2.15. Pitching Moment Coefficient vs. Design Point . 312
- 2.16. Lift Coefficient vs. Drag Coefficient . 313
- 2.17. Option to Modify Plot Settings . 313
- 2.18. Lift Coefficient vs Angle of Attack . 314
- 2.19. Comparing a Reference Dataset to the Lift Coefficient Curve . 315
- 2.20. Distribution of the Wall Pressure Coefficient at Z=0.25m for DP-4 . 336
- 2.21. Load a Reference Data to the Pressure Coefficient Plot of DP-4 at Z=0.25m 336
- 2.22. Data Folder in the Project View After Creating a Cut Plot and Plotting Reference Results . 337
- 2.23. Solution of Design Point 4 in CFD-Post . . 343
- 2.24. Re-entry Capsule Problem Specification 353
- 2.25.View of the Mesh around the Capsule 354
- 2.26. Input:Design Points Table of a Custom Exploration With 3 Design Points . 361
- 2.27. Select Custom Outputs . 362
- 2.28. Convergence of the Residuals for Design Point 1 . 364
- 2.29. Convergence History of the Drag Coefficient for Design Point 1 . 364
- 2.30. Convergence of Species Mass Fractions for Design Point 1 365
- 2.31. Input:Design Points Table after Calculation . . 365
- 2.32. Summary Table of the Flight Conditions and Convergence Information 367
- 2.33. Results Table of the Aerodynamic Coefficients When Default Is Selected 367
- 2.34. Results Table of the Aero Coefficients When Body-Fixed Axes Is Selected . 368
- 2.35. Results Table of the Aero Coefficients when Wind-Fixed Axes Is Selected . 368
- 2.36. Results Table of the Aero Coefficients when Body-Fixed+Wind-Fixed Axes Is Selected . 368
- 2.37. Results Table of the Aerodynamic Forces when Default Is Selected . . 368
- 2.38. Results Table of Final Residuals ... . 369
- 2.39. Results Table of Custom Outputs 369
- 2.40. Lift Coefficient vs. Design Point .. . 369
- 2.41.Wall Heat Flux Contour of DP-03 . 372
- 2.42. Wall Static Pressure Contour of DP-03 374
- 2.43. Mach Number Cutting Plane Contour Plot . 375
- 2.44. Distribution of the Wall Pressure Coefficient at Z = 0.1 m for DP-3 . 376
- 2.45. Convergence of Residuals for Design Point 1 Using Continue to Update . 379
- 2.46. Input:Design Points Table of a Custom Exploration With 2 Design Points 386
- 2.47. Convergence of the Residuals for Design Point 1 . 388
- 2.48. Convergence History of the Drag Coefficient for Design Point 1 and 2 391
- 2.49. Contour Plot of Mach Number . 394
- 2.50. Contour Plot of Molar Concentration of Electron 395
- 2.51. Convergence of the Residuals for Design Point 1 401
- 2.52. Convergence History of the Drag Coefficient for Design Point 1 402
- 2.53. Contour Plot of CO2 Mass Fraction . 404

<!-- page: 14 -->

- 2.54. View of the Mesh Around the Aircraft 405
- 2.55. Input:Design Points Table With 2 Design Points . 418
- 2.56. Convergence of Residuals for Design Point 1 (DP-1) 421
- 2.57. Convergence History of the Lift Force from the Wing_01 for Design Point 1 421
- 2.58. Summary Table of the Flight Conditions and Convergence Information 423
- 2.59. Results Table of Final Residuals . 423
- 2.60. Results Table of the Aerodynamic Coefficients 423
- 2.61. Results Table of the Aerodynamic Forces . 424
- 2.62. Lift Coefficient vs. Design Point .... 425
- 2.63. Lift to Drag Ratio vs. Design Point . 425
- 2.64. Lift Coefficient vs. Drag Coefficient . 426
- 2.65.Wall Static Pressure Contour of the Wing_01 and Engine_01 Components of Design Point 2 430
- 2.66. Mach Number Cutting Plane Contour of Design Point 1 432
- 2.67. Distribution of the Wall Pressure Coefficient at Z=4m for DP-1 434
- 2.68.View of the Surface Mesh Around the Horizontal Stabilizer . 437
- 2.69. Setup of the Boundary Surface Mesh .... 437
- 2.70. Initial Input:Design Points Table .. 443
- 2.71. Convergence of Residuals for Design Point 1 447
- 2.72. Convergence History of the Drag Coefficient for Design Point 1 448
- 2.73. Input:Design Points Table After Calculation 448
- 2.74. Summary Table of the Flight Conditions and Convergence Information 450
- 2.75. Results Table of Aerodynamic Coefficients 450
- 2.76. Results Table of Aerodynamic Forces 450
- 2.77. Results Table of Component Outputs . 451
- 2.78. Results Table of Final Residuals .... 451
- 2.79. Drag Coefficient vs. Design Point . 452
- 2.80.Wing Drag vs Wind Tunnel Inlet Mass Flow Rate 453
- 2.81. Wall Static Pressure Contour of Design Point 1 455
- 2.82. Mach Number Cutting Plane Contour of Design Point 457
- 2.83. Distribution of the Wall Pressure Coefficient at Z=-0.6m for DP- 459
- 2.84. Load a Reference Data to the Pressure Coefficient Plot of DP-1 at Z=-0.6m 460
- 2.85. Project View Panel After Calculation and Post-Processing 461
- 2.86. Table Summary of Airfoil-01 482
- 2.87. Table Coefficients of Airfoil-01 482
- 2.88. Convergence of Airfoil-01's DP-1 484
- 2.89. Convergence of Airfoil-01’s DP-2 . 486
- 2.90. Convergence of Airfoil-01’s DP-15 . 487
- 2.91. Updated Convergence of Airfoil-01’s DP-15 489
- 2.92. Lift Curves of Airfoil-01 Profile 492
- 2.93. AET Output Data File as VBM Input – Airfoil-01 Profile 494
- 3.1. Problem Description ... 504
- 3.2. Boundary Sets for the Problem 505
- 3.3. Contour Properties ...... . 516
- 3.4. Selecting Boundaries in the Surfaces Dialog . 517
- 3.5. Contours of Velocity Magnitude . 518
- 3.6. Velocity Profiles at Cross-Sections . 520
- 3.7. Problem Description Inlet . . 521
- 3.8. Problem Description Exit . 522
- 3.9. Contour Properties . 537
- 3.10. Selecting Boundaries in the Surfaces Dialog 538
- 3.11. Contours of FLUIDFRACTION1 538

<!-- page: 15 -->

- 3.12.Thermoforming of a Blister, Sheet (blue) and Mold (red) 540
- 3.13. Finite Element Mesh, Subdomains and Boundary Sets . 541
- 3.14. Thickness Contour Properties . 558
- 3.15. Selecting Boundaries in the Surfaces Dialog . 559
- 3.16. Contours of Thickness (THICKNESS_1) . 560
- 3.17. Contours of Thickness (THICKNESS_1): Timestep =1 561
- 3.18. Contours of Thickness (THICKNESS_1): Timestep =25 . 561
- 3.19. Contours of Thickness (THICKNESS_1): Timestep=50 . 562
- 3.20. Contours of Thickness (THICKNESS_2) .... . 562
- 3.21. Contours of Thickness (THICKNESS_TOT) 563
- 3.22. Contours of Area Stretch (AREA_STRETCH) . 564
- 3.23. Problem Description ... . 565
- 3.24. Thickness Contour Properties 584
- 3.25. Selecting Boundaries in the Surfaces Dialog . 585
- 3.26. Contours of Thickness (THICKNESS) 585
- 3.27. Contours of Thickness (THICKNESS):Timestep =0 . . . 586
- 3.28. Contours of Thickness (THICKNESS): Timestep =208 . 587
- 3.29. Contours of Thickness (THICKNESS):Timestep=417 . 587
- 3.30. Contours of Thickness (THICKNESS):Timestep=625 588
- 3.31. Contours of Area Stretch (AREA_STRETCH) . 589
- 3.32. Contours of Self-contact (SELF_CONTACT) . 589
- 3.33. Problem Description .. 591
- 3.34. Contact Time Contour Properties . . 606
- 3.35. Selecting Boundaries in the Surfaces Dialog . 607
- 3.36. Contours of Contact Time (CONTACT_TIME_2) . 608
- 3.37. Contours of Contact Time (CONTACT_TIME_2):Timestep =1 . 609
- 3.38. Contours of Contact Time (CONTACT_TIME_2): Timestep =42 . 609
- 3.39. Contours of Contact Time (CONTACT_TIME_2):Timestep=84 . . 610
- 3.40. Contours of Contact Time (CONTACT_TIME_2): Timestep=126 . 610
- 3.41. Contours of Initial Coordinate Y (COORDINI[Y]) . 611
- 3.42. Contours of Initial Coordinate X (COORDINI[X]) . 611
- 3.43. Problem Description . . 613
- 3.44. Boundaries . 614
- 3.45. Constant, Adaptive, and Fixed Walls . 615
- 3.46. Extrudate Guide ... . 615
- 3.47. Symmetries .. . 616
- 3.48. Contours of Normal Component of Velocity . 624
- 3.49. Contours of Pressure .. 625
- 3.50. Contours of Temperature .... . 626
- 3.51. Contours of Temperature From +Y Direction . 627
- 3.52. Contours of Temperature From +Z Direction . 627
- 3.53. Contour Properties . 628
- 3.54. Selecting Boundaries in the Surfaces Dialog . 629
- 3.55. Die Lip Contours of Velocity Magnitude . . 629
- 3.56. Contours of Velocity Magnitude . 630
- 3.57. Contour Properties ... 631
- 3.58. Contours of Velocity-Z From +X Direction 632
- 3.59. Contour Properties ... . 632
- 3.60. Contours of Velocity-Z From +X Direction 633
- 3.61. Line Properties . . 633
- 3.62. XY Plot Properties 634

<!-- page: 16 -->

- 3.63. XY Plot . 635
- 3.64. Problem Description .. 636
- 3.65. Flow Domain Components 636
- 3.66. Extruder Boundaries . 638
- 3.67. Mesh of the Flow Domain . 639
- 3.68. Screw Mesh . 639
- 3.69. Temperature Contour Properties . 655
- 3.70. Selecting Boundaries in the Surfaces Dialog 656
- 3.71. Contours of Temperature .. . 656
- 3.72. Iso-Surface Properties 657
- 3.73. Iso-Clip x<0 Properties 658
- 3.74. Iso-Clip x>0 Properties . 659
- 3.75. Temperature Contour Properties 660
- 3.76. Contours of Temperature for Second Half of Flow Domain . 661
- 3.77. Contours of Temperature for the First Half of the Extruder Wall . . 661
- 3.78. Screw Mesh Properties ..... . 662
- 3.79. Scene Properties .. . 663
- 3.80. Contours of Temperature:Timestep = 1 . 664
- 3.81. Contours of Temperature:Timestep = 20 665
- 3.82. Contours of Temperature:Timestep= 40 . . 665
- 3.83. Contours of Temperature:Timestep = 60 . 666
- 4.1. Non-symmetric Die Cross-section for a Tri-lobal Fiber 668
- 4.2. Non-symmetric Tri-lobal Fiber Spinning: Calculation Domain and Boundaries . 669
- 4.3. Spinning of a Tri-lobal Viscoelastic Fiber - Velocity Distribution . 673
- 4.4. Spinning of a Tri-lobal Viscoelastic Fiber - Distribution of the Axial Extra-stress Component . 674
- 4.5. Problem Description:The Open Mold (a) and the Initial Assembly (b) . 675
- 4.6. Problem Description - One Quarter Geometry . 675
- 4.7. Progression of the Assembly Shape 691
- 4.8. Cross Section of the Final Tire Assembly 691
- 4.9. Inspecting the Carcass and Belts ... 692
- 4.10. Sub-domains for the 3D Non-conformal Mesh 693
- 4.11. Boundaries for the 3D Non-conformal Mesh . . 694
- 4.12. Non-conformal Mesh on the Exit of the Predie and on the Entry of the Die 695
- 4.13. Velocity Contours in the X=0 Plane . 699
- 4.14.Temperature Contours in the X=0 Plane . 700
- 4.15. Velocity Vectors in the X=0 Plane .. . 700
- 4.16. ROOT_PRESSURE Contours in the X=0 Plane . . 701
- 4.17. CONTACT_V Contours on the predieexit Boundary 702
- 4.18. Velocity Contours on the predieexit Boundary 703
- 4.19. Required Extrudate Profile 705
- 4.20. Calculation Domain and Boundaries . 706
- 4.21. Die Lip Shape Determination for the Foamed Material 711
- 4.22. Die Lip Shape Determination for the Foamed Material (Velocity Distribution)
- 4.23. Die Lip Shape Determination for the Foamed Material (Bubble Radius Distribution) 712
- 4.24. Die Lip Shape Determination for the Foamed Material (Density Distribution) 713
- 4.25. Geometry of the Test Sample 714
- 4.26. Fluid Fraction Contour (for Time = 0.1, 0.5, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, and 7.0 seconds) . 718
- 4.27. Fluid Fraction Contour (for Time = 8.0, 9.0, 10.0, 11.0, 12.0, 13.0, 14.0, 15.0, and 15.84 seconds) . 718
- 4.28. Zones . 720
- 4.29. Boundaries . 721
- 4.30. Displacement Contours on the Die Surface 727

<!-- page: 17 -->

- 4.31. Displacement Vectors on the Die Channel Wall 728
- 4.32. Die Lip . . . . . 728
- 4.33. Pressure Contours on the Fluid Domain 729
- 4.34. Free Surface . 730
- 4.35. Extrudate Exit 730
- 4.36. Example of a Internal Flow 731
- 4.37.Temperature Field on the Wall of the Flow Channel With One Inlet and Four Outlets 737
- 4.38.Temperature Field at all Four Outlets of the Flow Channel 737
- 4.39. Example of a Multi-layer Film Casting 739
- 4.40. Film Casting: Finite Element Mesh 740
- 4.41. Contours of Velocities 749
- 4.42. Contours of Temperature 750
- 4.43. Contours of Thickness (1) 751
- 4.44. Contours of Thickness (2) 752
- 4.45. Contours of Extra Stresses (Layer 1) 753
- 4.46. Contours of Extra Stresses (Layer 2) 754
- 4.47. 3D Non-isothermal Extrusion of a Rubber Profile Reinforced With a Metal Insert. Left: Calculation Domain
- With Die Region (Blue), Extrudate (Light Blue), Metal Insert (Grey). Right Above: Open View of the Domain.
- Right Below: Boundaries With, From Left to Right, Inlet (Orange), Die Wall (Blue), Interface With Metal Insert
- (Grey), Extrudate Wall (Light Blue), Outlet (Light Orange) 755
- 4.48. Finite Element Discretization 756
- 4.49.Velocity Magnitude on Outer Boundaries (Left) and on Some Cutting Planes and on the Metal Insert
- (Right) 763
- 4.50. Contours of Local Shear-Rate on Outer Boundaries (Left) and on Some Cutting Planes and on the Metal
- Insert (Right) 763
- 4.51. Contours of Viscosity on Outer Boundaries (Left) and on Some Cutting Planes and on the Metal Insert
- (Right) 764
- 4.52. Contours of Temperature on Outer Boundaries (Left) and on Some Cutting Planes and on the Metal Insert
- (Right) 764
- 4.53. Contours of Temperature in Planes Cutting the Metal Insert 765
- 4.54. Simulation of the Extrusion of a Heavy Profile Assisted by Conveyor Rollers.The Fluid Flows From Right
- to Left. Important Components Are the Die Wall (Green), the Extrudate (Grey) and the Conveyor Rollers
- (Brown) 766
- 4.55. Cross Section of the Die Channel and Location of the Conveyor Rollers 767
- 4.56. Finite Element Mesh . 767
- 4.57. Display of the Roller Conveyor with respect to initial position of the extrudate 772
- 4.58.Velocity Magnitude on Extrudate and on Some Cutting Planes in the Die 774
- 4.59. Velocity Distribution on All Cross-Sections . 775
- 4.60. Velocity Vectors on All Cross Sections on All Cross-Sections 776
- 4.61. Final Shape and Position of the Extrudate With Respect to the Rollers 777
- 4.62. Final Shape and Position of the Extrudate With Respect to the Rollers Displayed in CFD-Post 778

<!-- page: 18 -->

<!-- page: 19 -->

**List of Tables**

- 1.1. Simulation In-Flight Icing Conditions .... . 225
- 4.1. Relative Outlet Flow Rates at all Four Outlets . . . . . . . . . . . . . . . . . . . . . . . . . . 738
- 4.2. Properties of Both Fluids: Material Parameters for the Multi-mode DCPP Model . 739
- 4.3. Properties of Both Fluids: Parameters for Momentum and Energy Equation .. . . 740

<!-- page: 20 -->

<!-- page: 21 -->

## Chapter 1: Fluent Icing Tutorials

The following sections of this chapter are:

1.1. In-Flight Icing Tutorial Using Fluent Icing

1.2. Droplet Impingement Using Fluent Icing

1.3. Ice Accretion Using Fluent Icing

1.4. Multishot Icing with Automatic Remeshing Tutorial

1.5. Anti-Icing CHT Using Fluent Icing Tutorial

### 1.1. In-Flight Icing Tutorial Using Fluent Icing

The following sections of this tutorial are:

1.1.1. Fluent Airflow on a Rough NACA0012 Airfoil

1.1.2. Droplet Impingement on the NACA0012

1.1.3. Fluent Icing Ice Accretion on the NACA0012

1.1.4. Postprocessing an Ice Accretion Solution Using CFD-Post Macros

1.1.5. Multi-Shot Ice Accretion with Automatic Remeshing

1.1.6. Multi-Shot Ice Accretion With Automatic Remeshing – Postprocessing Using CFD-Post

1.1.7. FENSAP Airflow on the Clean NACA0012 Airfoil

1.1.8. FENSAP Airflow Solution on the Rough NACA0012 Airfoil

1.1.9. Scheduling a Sequence of Runs With Fluent Icing

#### 1.1.1. Fluent Airflow on a Rough NACA0012 Airfoil

This tutorial is divided into the following sections:

1.1.1.1. Introduction

1.1.1.2. Problem Description

1.1.1.3. Setup and Solution

1.1.1.4. Summary

#### 1.1.1.1. Introduction

The objective of this tutorial is to obtain an airflow solution around a rough NACA0012 airfoil, using Fluent Icing, that is suitable for icing calculations.

This tutorial demonstrates how to do the following:

• Setup a rough Fluent airflow on an airfoil.

<!-- page: 22 -->

• Compute the solution.

• Examine the results.

#### 1.1.1.2. Problem Description

The problem considers the rough flow of air around a NACA0012 airfoil. Since the flow is viscous and turbulent, grid points have been clustered around the airfoil to better capture the boundary layer and wake.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.1%20NACA0012%20Structured%20C-Mesh%20Overview%20and%20Close-Up.jpg)

Figure 1.1: NACA0012 Structured C-Mesh Overview and Close-Up

#### 1.1.1.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

1.1.1.3.1. Preparation

1.1.1.3.2. Setup

1.1.1.3.3. Solution

1.1.1.3.4. Post-processing

#### 1.1.1.3.1. Preparation

To prepare for running this tutorial:

1. Download the fluent_icing.zip file .

2. Unzip fluent_icing.zip to your working directory.

3. The file, naca0012.cas.h5, can be found in the folder.

4. Use the Fluent Launcher to start Ansys Fluent.

5. In the Fluent Launcher, set the Capability Level to Enterprise, then select Icing.

<!-- page: 23 -->

6. Set Solver Processes between 2 and 4.

**7. Click Start.**

Alternatively, Fluent Icing can be opened using the icing (on Linux) or icing.bat (on Windows) file inside the fluent/bin/ folder.

8. Uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

Project → Workspaces → Options

The graphical user interface (GUI) of Fluent Icing is very similar to Fluent, however there are some differences such as:

• The ribbon is reduced to only the File, Project, Results tabs and therefore most actions for setting up your simulation will be performed in the Outline View.

• Individual settings are defined in the Properties window which is accessed by left-clicking an item in the Outline View.

**Note:**

Settings in the Properties window are saved as you define them, unlike dialog boxes which require you to click an OK button.

• The console allows for Python scripting, and can read Python commands from a journal / script file.

#### 1.1.1.3.2. Setup

1. Create a new project file.

File → New Project...

2. Enter Fluent_Icing_NACA0012 as the Project file name within the Select File dialog.

3. Select and import the naca0012.cas.h5 input grid.

<!-- page: 24 -->

**Project → Simulation → Import Case**

A New Simulation window will appear. Enter the Name of the New Simulation as naca0012_icing, and check to enable Load in Solver. Click OK.

Name of the New Simulation

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p24_3.jpg)

A dialog will open asking you to set the operating pressure to 0 Pa. Press Yes to accept this change.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p24_4.jpg)

? Thm m e i sre dio ferent

**Note:**

Absolute pressure is recommended in all icing simulations. Therefore, Fluent Icing will automatically detect the imported case file, whose operating pressure is not equal to zero, when importing the case file. See Airflow in the Fluent Workspaces User's Guide for more details.

A new simulation folder will be created in the Project View, and the naca0012.cas.h5 file will be imported.

<!-- page: 25 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p25_5.jpg)

4. After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under naca0012_icing (loaded).

<!-- page: 26 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p26_6.jpg)

5. The mesh is now displayed in the Graphics window to the right.

<!-- page: 27 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.3%20NACA0012%20Mesh%20Display.jpg)

Figure 1.3: NACA0012 Mesh Display

**6. Define the Simulation Type.**

**Setup**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p27_8.jpg)

Enable Airflow and disable Particles, Ice and CHT under Simulation Type within the Setup panel.

<!-- page: 28 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p28_9.jpg)

**7. Set the Airflow properties for the simulation.**

**Setup → Airflow**

| < Airflow |  |
|---|---|
| ©General |  |
| Airflow Solver | Fluent 4 |
| ©Reference Conditions |  |
| Characteristic Length [m] | 0.5334 |
| Speed [m/s] | 102.797 |
| Temperature [K] | 265.67 |
| Pressure [Pa] | 101325 |
| Mach Number | 0.3146 |
| Reynolds Number | 4.336e+6 |
| Adiabatic Stagnation Temperature [K] | 270.929 |
| ©Direction |  |
| Vector Mode | Angle of attack |
| Lift Direction | Y+ 4 |
| Drag Direction | X+ 4 |
| AoA [deg.] | 4 |
| Yaw [deg.] | 0 |
| Velocity Magnitude [m/s] | 102.797 |

• In the General section:

– Retain the default selection of Fluent for Airflow Solver.

• In the Reference Conditions section, retain the following settings:

– 0.5334 for Characteristic Length [m].

– 102.797 for Speed [m/s].

– 265.67 for Temperature [K].

– 101325 for Pressure [Pa].

• In the Direction section, retain the following settings:

– Angle of attack for Vector Mode.

– Y+ for Lift Direction.

<!-- page: 29 -->

– X+ for Drag Direction.

– 4 for AoA [deg.].

– 0 for Yaw [deg.].

– 102.797 for Vector Magnitude [m/s].

8. Set the Fluent properties for the simulation.

**Setup → Airflow → Fluent Set to Default Air Properties**

A dialog will open. Click OK to accept the air properties computed from the current airflow temperature.

Question

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p29_10.jpg)

This operation will compute air properties from the current airflow temperature (268 K)

**Note:**

This automatically sets the air properties, suggested for icing simulations, from the current reference air temperature. The values of air properties have been computed using the equations presented in Airflow.

For simplicity, thermal conductivity and viscosity equations are shown below.

$$ \begin{array} { r } { k _ { \infty } { = } C _ { 1 } \big ( \frac { T _ { \infty } \gamma _ { 2 } } { T _ { \infty } + 1 3 3 . 7 } \big ) } \end{array} $$

$$ \frac { \mathfrak { u } _ { \infty } } { \mathfrak { u } _ { r e f } }   { = }   \bigg ( \frac { T _ { \infty } } { T _ { r e f } } \bigg ) ^ { 3 \slash _ { 2 } }   \bigg ( \frac { T _ { r e f }   { + } 1 1 0 } { T _ { \infty }   { + } 1 1 0 } \bigg ) $$

where $T _ { \infty }$ refers to the ambient air static temperature, and $C _ { 1 } , T _ { r e f }$ and $\mu _ { r e f }$ are equal to 0.00216176 $\mathsf{W/m/K^{3/2}}$ , 288 K and $1 7 . 9 ^ { * } { 1 0 } ^ { - 6 }$ Pa.s, respectively.

Airflow properties under the Materials section are now automatically updated with values computed from the Reference Conditions under $\Vdash$ Setup → Airflow.

<!-- page: 30 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p30_11.jpg)

• In the Solver section:

– Retain the default selection of Pressure-based for Type.

• In the Models section, retain the following settings:

– Enable Energy.

– K-Omega 2-eqn for Turbulence.

– SST for k-omega Model.

– Disabled for Transition Model.

– Enable both Viscous Heating and Turb. Production Limiter.

• In the Materials section, retain the following settings:

– Air for Fluid.

– Ideal gas for Density - Option.

<!-- page: 31 -->

– Constant for Cp - Option.

– 1004.69 for Cp [J/kg-K].

– Constant for Thermal Conductivity - Option.

– 0.0234394 for Thermal Conductivity [W/m-K].

– Constant for Dynamic Viscosity - Option.

– 1.68018e-5 for Dynamic Viscosity [kg/m-s].

9. Open the Fluent Workspace.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p31_12.jpg)

**Project → Workspaces → Solution**

A dialog will open advising you that the Fluent Solution Workspace will appear in another window. Press OK to proceed.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p31_13.jpg)

Question

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p31_14.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p31_15.jpg)

The Fluent Solution Workspace will now appear in another window. From there, advanced users can apply settings that are not available from the current workspace.

Note: some settings available in the Fluent Solution Workspace may not be supported when connected to the current workspace. Please refer to the manual for more information.

OK

Cancel

**10. Define the Viscous Model.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p31_16.jpg)

**Setup → Models → Viscous (SST k-omega)**

<!-- page: 32 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p32_17.jpg)

• In the Model Constants section, retain the following settings:

– 0.9 for Energy Prandtl Number.

– 0.9 for Wall Prandtl Number.

Press OK to close this window.

11. Define the Reference Values.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p32_18.jpg)

Setup → Reference Values

<!-- page: 33 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p33_19.jpg)

• In the Reference Values section:

– Retain all default values.

12. Define the Report Definitions.

Solution → Report Definitions

<!-- page: 34 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p34_20.jpg)

• In the Report Definitions section:

– Select report-drag and press Edit... (To create a new drag report, you can select New → Force Report → Drag…)

– Retain the default values of 0.99756405, 0.069756474, and 0 for X, Y, and Z for Force Vector.

– Familiarize yourself with the selections in the Drag Report Definition dialog. Press Cancel to close this window.

– De-select report-drag, select report-lift, and press Edit... (To create a new lift report, you can select New → Force Report → Lift…)

– Retain the default values of -0.069756474, 0.99756405, and 0 for X, Y, and Z for Force Vector.

– Familiarize yourself with the selections in the Lift Report Definition dialog. Press Cancel to close this window.

<!-- page: 35 -->

Press Close to close the Report Definitions dialog.

13. Modify the Absolute Criteria for convergence.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p35_21.jpg)

Solution → Monitors → Residual

• In the Equations section, retain the following settings:

– 1e-06 for all Absolute Criteria entries.

– Enable Monitor and Check Convergence for all Residual fields.

**Note:**

Since this 3D simulation provides a 2D solution, ensure to uncheck z-velocity under Monitor and keep Check Convergence enabled.

<!-- page: 36 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p36_22.jpg)

– Enable Show Advanced Options.

– Enable Scale and Compute Local Scale.

– Set Report Option to local scaling.

Press OK to close this window.

14. Maximize the Fluent Icing graphical user interface and close the Fluent Workspace.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p36_23.jpg)

Project → Workspaces → Solution

15. Set the Boundary Conditions for your simulation.

Setup → Boundary Conditions → Inlets → pressure-far-field-4

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p36_24.jpg)

Display

Import Ref. Conditions

Copy...

• In the Airflow section:

– Press Import Ref. Conditions to import the reference conditions of the case file.

Setup → Boundary Conditions → Walls → wall-5

<!-- page: 37 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p37_25.jpg)

• In the Airflow section:

– Retain the default selection of Temperature for Thermal Conditions.

– 280.929 for Temperature [K].

– Select High roughness for Icing under the Wall Roughness drop-down list.

– Set Roughness Height [m] to 0.0005.

– Press on Temp. Adiabatic+10 to ensure a temperature value (adiabatic temperature + 10 degree) is imposed on the wall.

– Repeat the steps above for wall-6 and wall-7.

**Note:**

To perform a simulation of a clean airflow solution:

Set Roughness Height [m] to 0.

<!-- page: 38 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p38_26.jpg)

**16. Set the Solution properties of your simulation.**

**Solution → Airflow**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p38_27.jpg)

Initialize

Calculate

• In the Time Integration section:

– Set Number of Iterations to 400.

– Select CFL under the Method drop-down list.

– Retain the default value of 50 for Courant Number.

<!-- page: 39 -->

• In the Initialization section:

– Select Hybrid under the Method drop-down list.

• In the Post-processing Output section:

– Retain the default selection of Disabled for Write Post-processing Files.

17. Launch the simulation.

**Solution → Airflow → Calculate**

A New run window will appear. Set the Name of the new run to flow_rough.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p39_28.jpg)

18. Once the computation is complete, the Airflow solution file, will be written inside the new run directory, naca0012_icing/flow_rough.

#### 1.1.1.3.3. Solution

1. Take a look at the convergence history of this simulation in the Plots window located at the right of your screen. By default, the Plots window shows all Residuals of the governing equations at each iteration. It is possible to show the residual of a given governing equation by selecting the governing equation next to Curve located at the top of the Plots window. If other reports Reports have been defined in the original case file, they will appear as an option next to Curve. In this tutorial, the input case file contained lift and drag coefficient reports. Examine the convergence of these coefficients listed as report-lift and report-drag. Lift and drag coefficients have converged to 4.0570e-01 and 1.9850e-02 respectively.

The following three figures show the convergence of residuals and lift and drag coefficients.

<!-- page: 40 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.4%20Scaled%20Residuals.jpg)

Figure 1.4: Scaled Residuals

<!-- page: 41 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.5%20Convergence%20of%20Lift%20and%20Drag%20Coefficients%20of%20the%20Clean.jpg)

Figure 1.5: Convergence of Lift and Drag Coefficients of the Clean Airfoil

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p41_31.jpg)

<!-- page: 42 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p42_32.jpg)

#### 1.1.1.3.4. Post-processing

Access the Quick-View options to better visualize the results of your simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p42_33.jpg)

Results → Quick-View

1. Visualize the convective heat flux over the NACA0012 airfoil.

Results → Quick-View → Contour → Heat Flux (Walls)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.7%20Convective%20Heat%20Flux%20Over%20the%20Rough%20NACA0012%20Airfoil.jpg)

Figure 1.7: Convective Heat Flux Over the Rough NACA0012 Airfoil

2. A new quick-view-1 node is created in the Outline View which allows you to modify your heat flux properties.

Results → Contours → quick-view-1

<!-- page: 43 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p43_35.jpg)

3. Modify your heat flux properties until you are satisfied with your view. Press Display to display the solution in the Graphics window. Press on Save Image... to save your solution to an image file.

#### 1.1.1.4. Summary

This tutorial demonstrated how to obtain an airflow solution around a rough NACA0012 airfoil, using Fluent Icing, that is suitable for icing calculations.

#### 1.1.2. Droplet Impingement on the NACA0012

The objectives of this tutorial are to compute the droplet concentration around the NACA0012 airfoil and to compare the collection efficiency of a monodispersed droplet simulation to a statistically-distributed droplet diameter solution. Completion of Fluent Airflow on a Rough NACA0012 Airfoil (p. 1) is required before continuing.

In a monodispersed droplet calculation, a single droplet diameter represents the icing cloud that the aircraft is flying in. In reality, icing clouds never contain only one size of droplets but a distribution of droplet sizes. When running a single droplet diameter, the median volumetric diameter (MVD) of the droplets in the cloud is chosen as the monodispersed value. If a more accurate droplet solution is needed, then a distribution of droplet sizes can be solved for, where the MVD of this distribution matches that of the cloud.

<!-- page: 44 -->

You are invited to read Setting-up a Fluent Icing Simulation for more information on how to set up the input parameters of droplets and/or crystals.

**Note:**

If you closed your Fluent Icing session since the completion of the last tutorial, you must reopen your project and load your previous simulation and settings. To do this, open Fluent Icing, select Project → Open..., and navigate to and select your FLU-

ENT_ICING_NACA0012.flprj project file. Once the project is opened, right-click the naca0012_icing simulation folder, and select Load in Solver. The simulation will be opened, and your window display will switch to the Outline View, with a simulation tree appearing under naca0012_icing (loaded). To ensure that you are working from the most recent settings, go back to the Project View, right-click the flow_rough run, and select Load Settings. Particle simulation requires an airflow solution, therefore, to ensure that the solution of flow_rough is properly loaded into Fluent Icing, in Project View, right-click the out.dat.h5 file under flow_rough and select Load. Finally, go back to the Project tab to continue with the tutorial.

#### 1.1.2.1. Monodispersed Calculation

In this section, you will learn how to set-up and launch a monodispersed droplet simulation using Fluent Icing.

1. Select Project in the top ribbon and go to the Outline View. Select Setup under naca0012_icing (loaded). In its Properties window, make sure that Airflow and Particles are checked. Uncheck Ice and CHT.

**Note:**

Setup, Solution and Results settings of the airflow around the NACA0012 have already been setup in In-Flight Icing Tutorial Using Fluent Icing (p. 1). Therefore, they do not need to be updated.

2. Under Setup → Particles, activate Droplets in Type. Leave the other options unchecked.

3. Go to Droplets, inside Setup → Particles. In the properties window of Droplets,

• Under Droplet Conditions, set the LWC [kg/m3] to 0.00055 and the Droplet Diameter [microns] to 20.

• Under Particles Distribution, keep Monodispersed since you will conduct a water catch simulation using a single droplet size.

• Under Model, keep Water as the Droplet Drag Model. This is the default drag law for droplet particles.

4. Under Setup → Boundary Conditions, expand Inlets and go to pressure-far-field-4. In its properties window, under Particles, ensure From Ref. Conditions is selected and Droplet Velocity Vector remains unchecked. The From Ref. Conditions option will apply the Droplet Conditions, located inside the Droplets window, at the inlet of the pressure-far-field-4, in this

<!-- page: 45 -->

case, the LWC and the MVD. If Droplet Velocity Vector remains unchecked, the airflow velocity is imposed as the droplet velocity at the inlet. The relative velocity between air and droplets is considered to be zero at far-field.

**Note:**

When configuring particle flow simulations, boundary conditions are only specified at inlets.

5. Under Solution → Particles, set 300 as the Number of Iterations under Run Settings. Keep the default settings in Solver and Initialization.

**Note:**

Inside Initialization, From Airflow conditions uses the airflow direction specified in Setup → Airflow as the initial velocity of droplets.

6. Right-click Particles under Solution and choose Calculate to launch the droplet particle simulation in standalone mode. A new window will appear requesting a name for the new run. Name the new run droplets_mvd.

The calculation stops when the convergence level reaches the convergence limits set on the Residual cut-off and on the Change in total beta. Otherwise, the simulation continues until it reaches 300 iterations. In the Plots window, you can look at Residuals, Droplets – Residual – Average, Droplets – Residual – LWC, Droplets – Residual – Momentum, etc. curves and the Droplets -Total Beta and Droplets - Change in Total Beta convergence curves.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.8%20Convergence%20of%20Residuals·%20Momentum,%20LWC%20and%20Average%20Res.jpg)

Figure 1.8: Convergence of Residuals: Momentum, LWC and Average Residuals

<!-- page: 46 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.9%20Convergence%20of%20Total%20Beta%20and%20Change%20in%20Total%20Beta%20Curv.jpg)

Figure 1.9: Convergence of Total Beta and Change in Total Beta Curves

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p46_38.jpg)

Often the solution in the wake of the droplet flow is still converging while the impingement at the surfaces is fully converged. If you wish to converge the wake and the shadow zones further, the Residual cut-off of the Particles panel under Solution should be reduced and the Number of Iterations should be increased. The droplet wake is usually not of interest and it is sufficient to achieve convergence of the total beta alone.

7. When calculations are completed, you may use Quick-View to view the results. Go to the ribbon bar of your Fluent Icing window and, under Results → Quick-View → Contour, choose Collection

<!-- page: 47 -->

Efficiency (Walls) to output the water catch of the monodispersed droplets over the NACA0012. See Figure 1.10: Collection Efficiency of Monodispersed Droplets over a NACA0012 (p. 27).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.10%20Collection%20Efficiency%20of%20Monodispersed%20Droplets%20over%20a.jpg)

Figure 1.10: Collection Efficiency of Monodispersed Droplets over a NACA0012

8. Repeat these steps to output the LWC around the NACA0012. Blue contours define the shadow zone where there is an absence of water droplets. See Figure 1.11: LWC of Monodispersed Droplets Around a NACA0012 (p. 28).

<!-- page: 48 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.11%20LWC%20of%20Monodispersed%20Droplets%20Around%20a%20NACA0012.jpg)

Figure 1.11: LWC of Monodispersed Droplets Around a NACA0012

9. Select Project from the ribbon menu. Notice that naca0012_icing (loaded) simulation now contains the droplets_mvd run which contains the final Droplets solution. In addition to Quick-View, you can also open the results in Viewmerical from the Project View. Right-click the Droplets solution and select View Results With… → Viewmerical. A Viewmerical window will appear allowing you to further post-process the droplet results.

**Note:**

The Droplets solution, shown in the Project View, is a link to a file on the disk. This link points to the filename naca0012.droplet. To show the filenames as they appear on the disk, you may right-click Name under Project View and select Show filenames. Repeat these steps to disable Show filenames before continuing with this tutorial.

10. Move on to the next tutorial, go back to the Project tab.

**Caution:**

Do not close Fluent Icing.

#### 1.1.2.2. Langmuir-D Distribution

There are several cloud droplet size distributions that have been published in the literature. The distributions published by Langmuir have been used by NACA to determine the MVDs currently

<!-- page: 49 -->

listed in Appendix C, which is used for icing certification of aircraft. Advisory Circular No 20-37A from FAA suggests using Langmuir-D distribution for MVDs up to 50 microns. For more details on these distributions, you can consult the Advisory Circular, and also the book by Irving Langmuir, The Collected Works of Irving Langmuir (New York, Pergamon Press, 1960).

The most important reason for considering an analysis using a distribution is that there are droplets larger than the MVD in the distribution, which can impinge further back on the top and bottom of the airfoil, creating a thin but rough layer of ice that can have adverse effects on aerodynamics and control. In this case, solutions for each droplet size of a given distribution are calculated separately. The final solution is then created as a composite of all solutions using weights on each droplet size.

In this tutorial, you will use the set-up created in Monodispersed Calculation (p. 24) as a starting point.

1. Without closing the previous Fluent Icing session (Monodispersed Calculation (p. 24)), in the Outline View panel, go to Setup → Particles → Droplets. In the Droplets window, under Particles Distribution, set Droplet Distribution to Langmuir D.

**Note:**

The current version of Fluent Icing supports pre-defined droplet size distributions (Langmuir B to E). User defined distributions are not yet supported. Below is a representation of a Langmuir D distribution and the droplet diameters that are used to represent this distribution.

<!-- page: 50 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p50_41.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p50_42.jpg)

In the figure above, the droplet diameters are on the horizontal axis, and the weights (the percentage of droplets of a given diameter contained in the cloud) are on the vertical axis. The individual weights are shown with the blue curve, and the overall sum, cumulative weight, is shown with the red curve. On the red curve, the data points are plotted at the mid-range of their cumulative weight intervals. For example, the 20 microns droplet, which happens to be the MVD, covers the cumulative weight range of 35% to 65% and it is therefore plotted at 50% cumulative weight on the red curve.

A Particle droplet simulation is run for each droplet size shown in the above table.

2. Go to Solution → Particles. In its properties window, check Save Distribution Solutions under Output.

This will allow you to save a droplet solution for each droplet size simulated. Otherwise, only the combined solution of the distribution is saved. Keep all the other settings the same.

3. Right-click Particles under Solution, choose Calculate to run the calculation. A window will appear asking if you would like to continue the current run. Choose No. A new run window will

<!-- page: 51 -->

appear. Set the Name of the new run to droplets_langd. Individual runs will be executed one after the other, and the results will be combined.

4. When calculations are completed, you may use Quick-View to view the results. Go to the ribbon bar of your Fluent Icing window and, under Results → Quick-View → Contour, choose Collection Efficiency (Walls) to output the water catch of the Langmuir D droplet distribution over the NACA0012. See Figure 1.12: Collection Efficiency of Droplets with Langmuir-D Distribution over a NACA0012 (p. 31).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.12%20Collection%20Efficiency%20of%20Droplets%20with%20Langmuir-D%20Dist.jpg)

Figure 1.12: Collection Efficiency of Droplets with Langmuir-D Distribution over a NACA0012

5. Repeat these steps to easily output the LWC around the NACA0012. Blue contours define the shadow zone, absence of water droplets. See Figure 1.13: LWC of Droplets with Langmuir-D Distribution Around a NACA0012 (p. 32).

<!-- page: 52 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.13%20LWC%20of%20Droplets%20with%20Langmuir-D%20Distribution%20Around%20a.jpg)

Figure 1.13: LWC of Droplets with Langmuir-D Distribution Around a NACA0012

6. Select Project from the ribbon menu. Notice that naca0012_icing (loaded) simulation now contains the droplets_langd run. This run has a combined Droplets solution as well as each individual Droplets solution located in numbered folders d-01 to d-07.

7. To link each numbered droplet solution to a droplet size of the Langmuir D distribution, in the Project ribbon, select Project → View Options → Select Columns.... A Project window appears. Click the + sign beside Metadata to expand the list of parameters associated to each run and solution. Scroll-down and select Droplets::D-Diam and click OK. A D-Diam column appears next to Name inside the Project panel. This column clearly identifies the droplet diameter used to obtain each solution.

**Note:**

In addition to Quick-View, you may open the results in Viewmerical from the Project View. To display the combined droplet solution in Viewmerical, right-click the Droplets solution file and select View Results With… → Viewmerical. Alternatively, to display an individual droplet solution file, right-click the d-0*/Droplets file of your choice and select View Results With… → Viewmerical. A Viewmerical window will appear allowing you to further post-process the droplet results.

8. Before you move on to the next tutorial, go back to the Project panel.

**Caution:**

Do not close Fluent Icing if you would like to proceed with the next section.

<!-- page: 53 -->

#### 1.1.2.3. Post-Processing Using Viewmerical

To complement the built-in post-processing, Ansys distributes Viewmerical and CFD-Post with the installation package. In this tutorial, you will use Viewmerical to post-process your droplet results. In the next tutorial, you will use CFD-Post to post-process your icing results.

Viewmerical is a light-weight graphical display tool specifically designed for in-flight icing solutions and applications. Viewmerical can display solution field contours, velocity vectors, planar cuts through the volumes, 2D graphs of variables, streamlines, etc. This tutorial will demonstrate some basic features of Viewmerical while comparing the two droplet solutions obtained in the previous sections.

1. In Project View, right-click the naca0012_icing → droplets_langd → Droplets solution and choose View Results With... → Viewmerical. A message may appear asking if you would like to append this solution to a previously opened Viewmerical display. Click New Instance.

2. The program will launch and show an isometric display of the entire grid showing the first solution field, Droplet LWC, of the combined Langmuir D solution.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p53_45.jpg)

3. Rename this dataset by double-clicking the original name, data-naca0012.droplet. A Rename dataset window appears, write LangD in the text box.

4. Go to the Data tab and then change the Color range to Spectrum 2 – 16.

<!-- page: 54 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p54_46.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p54_47.jpg)

5. Align the view angle with the Z-symmetry plane by right-clicking the 3D axes on the lower left, and by choosing Top (Z). Alternatively, you can left-click the Z axis itself.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p54_48.jpg)

6. Zoom in on the airfoil. You can use Ctrl + left-click to draw a zoom box, or scroll the mouse wheel to zoom in and middle-click to pan.

7. Change the font of your legend to bold. Click on the top left corner of the window and select Command window; then type BIGFONTS in the command line of the 3dview console and hit Enter. The legend fonts now become bold.

8. Using the Camera icon on the upper left corner, you can take a snapshot of the solution window to capture the following image.

<!-- page: 55 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.14%20LWC%20of%20a%20Langmuir%20D%20Droplet%20Cloud%20over%20a%20NACA0012%20at%20a.jpg)

Figure 1.14: LWC of a Langmuir D Droplet Cloud over a NACA0012 at an AoA of 4 Degrees, Showing the Shadow Zone (Blue Region)

Examine the LWC distribution in the area close to the airfoil. The blue region is called the shadow zone, where no droplets exist. In between the shadow zone and the free stream, there are bands of high LWC concentrations which are the enrichment zones forming due to the constriction of stream tubes in the continuum domain. These features can be of special interest for downstream aircraft components.

9. Go to the Data tab and choose Collection efficiency-Droplet. Collection efficiency is only displayed on the walls of your geometry. Go to the Objects tab and uncheck BC_1004 and BC_4300 to display the collection efficiency distribution only on the walls (BC_2005, BC_2006, BC_2007, and BC_2008).

Use the left mouse button to rotate, the middle mouse button to pan, and the right-mouse button to zoom in the airfoil surface to obtain the following figure.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p55_50.jpg)

10. For a more in-depth quantitative view, it would be possible to create 2D data plots using Viewmerical. Click the Query tab and enable 2D Plot.

<!-- page: 56 -->

| Objects | Data | View | Query |  |
|---|---|---|---|---|
| 2D Plot |  | Disabled |  |  |
| Selection |  | Disabled |  |  |
|  |  | Enabled |  |  |

Change the Cutting plane to Z and the horizontal axis to Y.

Cutting planeZ L

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p56_51.jpg)

On the lower right corner of Viewmerical, you can directly modify data sets and solution fields. Leave them as they are now.

| LangD Collection efficiency-Droplet |
|---|

11. The color and thickness of the data curve displayed in the graph can be changed by left-clicking the cube menu located on the top right and by choosing Curve Settings. Set the curve color to red and the curve widths to 2 and press OK.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p56_52.jpg)

Finally, the following 2D plot is generated.

<!-- page: 57 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.16%20Collection%20Efficiency%20of%20a%20Langmuir%20D%20Droplet%20Cloud%20on.jpg)

Figure 1.16: Collection Efficiency of a Langmuir D Droplet Cloud on the Surface of the Airfoil at an AoA of 4 Degrees

The maximum beta occurs at the stagnation point, just below the leading edge in this case. The points on the upper and lower surfaces where beta becomes zero are the impingement limits. In rime icing cases, all the water that impinges is frozen instantly, therefore icing limits are the same as the impingement limits. In glaze icing, water can runback and freeze past the impingement limits. Maximum beta is usually no more than 1.0, and reduces as the droplet flow becomes tangent to the surface.

12. To save data points of this collection efficiency distribution, go to the cube menu on the top right and choose Save one file. A new window pops up to browse and name the file that should contain these data points.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p57_54.jpg)

13. You can also open and compare several solution files using Viewmerical. Let’s display simultaneously all 7 droplet size solutions obtained in Langmuir-D Distribution (p. 28).

14. Go to Project View. Under the run droplets_langd, right-click its d-01/Droplets file and select View Results with... → Viewmerical.

15. A message appears asking if you would like to append this solution to a previously opened Viewmerical display. Click Append.

<!-- page: 58 -->

16. Inside Viewmerical, rename this new object by double-clicking its original name in the Object window and enter LangD-01-44.4um in the window Rename dataset, where 01 indicates the droplet solution number and 44.4um is the droplet diameter of the droplet solution.

**Note:**

The droplet diameter of each droplet solution is shown in D-Diam column of the Project panel of the naca0012_icing (loading) simulation. See step 6 of Langmuir-D Distribution (p. 28).

17. Repeat steps 14 to 16 to load the remaining droplet solutions from d-02/Droplets to d-07/Droplets.

**Note:**

Alternatively, it is possible to bring each droplet solution by going to the run droplets_langd folder and by uploading each one of them from Viewmerical. To do this in Viewmerical, perform the following steps:

• Click the button located at the right corner of the Object panel. A window appears to load a pair of files, a grid file and its solution file.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p58_55.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p58_56.jpg)

• Click the folder icon of Grid file and select the naca0012.grid file located inside your project and simulation directory FLU-ENT_ICING_NACA0012/naca0012_icing/.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p58_57.jpg)

• Click the folder icon of Solution file (optional) and select the naca0012.droplet.01 file located inside your project, simulation and run

<!-- page: 59 -->

Press the Load button. A new data set is added to the Object panel. Rename this dataset by double-clicking its original name and enter LangD-01-44.4um in the window Rename dataset, where 01 indicates the droplet solution number and 44.4um is the droplet diameter of the droplet solution.

Repeat these steps for the remaining droplet solutions from naca0012.droplet.02 to naca0012.droplet.07.

18. In Viewmerical, go to the Objects panel, uncheck LangD.

19. Go to the Data panel and click Shared located under Color range. Switch the Data field to Collection efficiency- Droplet.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p59_58.jpg)

20. Go to the Query tab, enable 2D plot, and switch the Cutting plane to Z. The graph should display 8 individual beta distributions. Click LangD, to disable the LangD curve from the 2D plot. You can change the color and thickness of the data curve displayed in the graph via the cube menu on the top right and by choosing Curve Settings. You can also draw a zoom box by Shift + left-click.

<!-- page: 60 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.17%20Collection%20Efficiency%20on%20the%20Surface%20of%20the%20Airfoil%20at.jpg)

Figure 1.17: Collection Efficiency on the Surface of the Airfoil at an AoA of 4 Degrees, Langmuir D Droplet Solutions

The curve with the lowest beta corresponds to the smallest droplet size (LangD-07-6.2 µm), and the one with the largest beta corresponds to the largest droplet size (LangD-01-44.4.µm). Smallest droplets are less ballistic, tend to follow the air flow and avoid the aircraft therefore reducing their collection efficiency and impingement limits. Larger droplets are more ballistic and they do not tend to follow the airflow. Therefore, their collection efficiency and impingement are usually higher than the smallest droplets. In general, this information is crucial to properly design the IPS power requirements and coverage.

**Note:**

The difference between beta curves of different droplet sizes become more pronounced as the aircraft surface size increases. The effect can be dramatic on large blunt surfaces like fuselage noses or radomes where the contribution from the smaller size droplets can be negligible if compared to the largest ones. As a result, the composite or combined solution of a Langmuir simulation can be very different from the solution of the MVD.

21. To compare the LangD result to that of the monodispersed (MVD), go to the Objects panel, check LangD and uncheck all the other LangD-* objects.

<!-- page: 61 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p61_60.jpg)

22. Go to Project View. Under the run droplets_mvd, right-click its Droplets file and select View Results with... → Viewmerical.

23. A message appears asking if you would like to append this solution to a previously opened Viewmerical display. Click Yes.

24. Inside Viewmerical, rename this new object by double-clicking its original name in the Object window and enter MVD in the window Rename dataset.

25. Go to the Query tab, enable 2D plot, and switch the Cutting plane to Z. The graph should display 9 individual beta distributions. click LangD-01-44.4um to LangD-07-6.2um to disable these curves from the 2D plot. Change the color of the MVD to red and of the LangD to blue via the cube menu on the top right and by choosing Curve Settings. Set their width to 2. You can also draw a zoom box by Shift + left-click.

<!-- page: 62 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.18%20Collection%20Efficiency%20on%20the%20Surface,%20Langmuir%20D%20vs.%20M.jpg)

Figure 1.18: Collection Efficiency on the Surface, Langmuir D vs. Monodisperse

The LangD solution is fairly close to that of the MVD. The impingement limits of the Langmuir D solution will always be further back due to the inclusion of larger droplets in the distribution. The maximum beta of the composite is lower than the MVD here. This is not always the case. Based on the size and shape of the impingement surface, the Langmuir D solution can have a maximum beta that is several times higher than the MVD. In this case, however, the results of the MVD and the distribution are close.

26. You will now compare the LWC of the largest and smallest droplet of a Langmuir D distribution. Go to the Objects panel, uncheck LangD and MVD objects and check LangD-01-44.4um (largest droplets) and LangD-07-6.2um (smallest droplets).

27. On the lower right corner of Viewmerical, change Collection efficiency-Droplet to Droplet LWC (kg/m^3).

28. Select LangD-01-44.4um in the Objects panel and choose Horizontal-Left under Split screen menu.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p62_62.jpg)

29. Go to the Data tab and change the color range to Spectrum 2 –16.

<!-- page: 63 -->

30. Align the view angle with the Z-symmetry plane and zoom in to capture the following image:

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.19%20LWC%20Distribution%20and%20Shadow%20Zones%20for%2044.4%20Micron%20Drop.jpg)

Figure 1.19: LWC Distribution and Shadow Zones for 44.4 Micron Droplets (Left) and 6.2 Micron Droplets (Right)

Observe the difference in the shadow zones. The smallest droplets follow the airfoil very closely but avoiding it while the largest droplets barely change their path and hit almost straight on, leaving a larger shadow zone.

#### 1.1.3. Fluent Icing Ice Accretion on the NACA0012

The objective of this tutorial is to compute ice accretion and water runback on the NACA0012 airfoil at different icing temperatures. Icing temperature refers to the free stream air temperature at which the icing is to be computed. Inside Ice, this temperature can be different than what was used for the airflow free stream temperature. Indeed, the formulation of the heat fluxes in Ice allows you to use an air solution obtained at a temperature different than the intended icing temperature. In this manner, several icing temperatures can be investigated using the same airflow solution.

**Note:**

The option to change icing air temperature in icing parameters is provided as a quick method to obtain different ice shapes with different ambient temperatures. It should be understood that this method is not identical in terms of accuracy to running air and droplet flows independently for each of those temperatures. Change in ambient air temperature would result in a proportional change in air density which would change the momentum transfer between air and particles. This would ultimately affect particle flow paths and collection efficiency. For internal flows, where particle thermal equation and/or vapor transport is enabled, icing air temperature should be kept the same as the reference air temperature.

You are invited to read Ice and Walls within the Fluent User's Guide for more information on how to set up the input parameters of the Ice module.

This tutorial will begin as a continuation of Monodispersed Calculation (p. 24), so the monodispersed droplet solution and settings must be loaded.

<!-- page: 64 -->

1. Select Project from the top ribbon menu. To load the settings from the monodispersed run, rightclick the droplets_mvd folder and select Load Settings. To load the monodispersed solution, from the left side panel, right-click the droplets_mvd → Droplets solution file and select Load.

**Note:**

If you closed your Fluent Icing session since the completion of the last tutorial, you must reopen your project and load your previous simulation and settings. To do this, open Fluent Icing, select Project → Open..., and navigate to and select your FLU-ENT_ICING_NACA0012.flprj project file. Once the project is opened, right-click the naca0012_icing simulation folder, and select Load in Solver. The simulation will be opened, and your window display will switch to the Outline View, with a simulation tree appearing under naca0012_icing (loaded). Once this is done, continue with step 1.

2. Under Outline View, select Setup under naca0012_icing (loaded). In its Setup window, make sure that Airflow, Particles and Ice are checked.

3. Under Setup → Ice,

• In Ice Accretion Conditions,

– Check Specify Icing Air Temperature to simulate an icing temperature that is different than the reference/far-field air temperature.

– Set the Icing Air Temperature [K] to 248.15 K (-25 °C).

• In Model,

– Make sure that Icing Model is set to Glaze.

• Leave the other settings as default.

4. In general, there is nothing to set in the Boundary Conditions of Ice unless icing is to be turned off on certain surfaces to reduce computational effort or sink boundaries are to be declared. Examine the options available for each wall without making any changes.

5. Go to Solution and change Log Verbosity to Complete to output extra execution and post-processed data in the Console window.

6. Go to the Solution → Ice,

Under Time, keep the Total Time of Ice Accretion [s] at 420 seconds and the Automatic Time Step option checked. The Ice feature in Fluent Icing is an explicit time-accurate code where the stability of the solution strongly depends on the value of the time step. The automatic time stepping option calculates the optimal stable time step at every iteration, which can change greatly depending on the size of the geometry and the mesh density.

7. Right-click Ice under Solution and choose Calculate to run the calculation. A window will appear. Name the new run ice_mvd_m25C.

<!-- page: 65 -->

8. After the simulation is complete, an Ice solution will be saved in the ice_mvd_m25C run folder.

**Note:**

The Ice solution, shown in the Project View, inside the ice_mvd_m25c run, is a link to a file on the disk. This link points to the filename naca0012.swimsol. To show the filenames as they appear on disk, you may right-click Name under Project View and select Show Filenames. Repeat these steps to disable Show Filenames before continuing with this tutorial.

Look through the Console window of naca0012_icing. The accumulated time, value of the time step, total impingement, film, and mass of ice are printed at selected iterations. Heat flux and ice mass per wall boundary condition are listed in the following two tables. Finally, energy and mass conservation tables are printed. Most of the items in these tables are self-explanatory except perhaps mass of clipped film and runback flux. Clipped film refers to any film that is removed by sink boundaries and on certain nodes which collect and shed water (trailing edges, wing and blade tips, etc.) that are detected automatically. Runback flux is the sum of all edge fluxes in the domain which will be equal to the film removed by sink boundaries, or close to zero (mass conservation).

9. Cycle through the Plots window. By changing the Curve type, you will observe the progress of the total mass of ice, the change in instantaneous ice growth, water film thickness, and ice surface temperature with time. Since the input flow and droplet solutions are steady-state solutions, the icing solutions will eventually reach a steady-state where instantaneous ice growth, water film thickness, and ice surface temperature do not change after a while.

10. Go to the Ribbon menu and select Results. In Quick-View, click Ice Cover → Ice Cover - Viewmerical to see the ice shape and the original surface in Viewmerical. If a window appears asking if you would like to append to a previously opened Viewmerical display, choose New instance.

Alternatively, the ice cover solution can be loaded by going to the Project View, right-clicking Ice located in the ice_mvd_m25C run and selecting View Results With… → Viewmerical. A window will appear, select Ice Cover as the view type. If a window appears asking if you would like to append to a previously opened Viewmerical display, choose New Instance.

<!-- page: 66 -->

You can change the Metallic + Smooth option to other choices in the Object box to see the wireframe profiles and the surface meshes. In the Data panel, you can adjust the Ice thickness threshold based on ice growth to reduce display interlacing due to the overlapping of iced and clean surfaces.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.21%20Ice%20View%20in%20Viewmerical%20Showing%20Shaded%20+%20Wireframe,%20-2.jpg)

Figure 1.21: Ice View in Viewmerical Showing Shaded + Wireframe, -25 °C

At -25 °C (248.15 K), the result is a pure rime ice shape.

11. Do not close the Fluent Icing session. You will now run two more calculations at warmer temperatures.

12. In the Outline View panel, select Setup → Ice and, in Ice Accretion Conditions, check Specify Icing Air Temperature and set the Icing Air Temperature [K] value to 263.15 K (-10 °C).

13. Right-click Ice under Solution and click Calculate to run the calculation. A window will appear. Name the new run ice_mvd_m10C.

14. Repeat steps 12 to 13 with an Icing Air Temperature [K] value of 265.67 K (-7.48 °C). The same as the airflow Temperature [K] in Setup → Airflow → Conditions. Name this run ice_mvd_m7p5C.

**Note:**

This -7.48 °C run is conducted at the same temperature as the airflow simulation. This is the standard usage of Fluent Icing, and most icing simulations will be run in this manner.

Since the icing air temperature is equivalent to the airflow simulation temperature, you can alternatively uncheck Icing Air Temperature [K] to disable it and Fluent Icing will use the airflow simulation temperature by default.

<!-- page: 67 -->

15. Now that there are three different ice shapes computed, you will analyze them using Quick-View. Go to the Ribbon menu and select Results. In Quick-View, click Ice Cover → Ice Cover – Viewmerical. This opens the ice solution calculated in the previous simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.22%20Ice%20View%20in%20Viewmerical%20Showing%20Metallic%20+%20Smooth,%20-7.jpg)

Figure 1.22: Ice View in Viewmerical Showing Metallic + Smooth, -7.5 °C

16. Rename this object by double-clicking its original name in the Object window and enter Ice - 7.5C in the window Rename dataset.

17. To load the -10 °C and -25 °C solutions, go to Project View. Under the ice_mvd_m10C run, rightclick Ice file and select View Results With... → Viewmerical.

18. A message appears asking if you would like to append this solution to a previously opened Viewmerical display. Click Append.

19. A second message appears asking you to select the view type. In this case, select Ice cover as you are going to compare the ice shapes produced by our simulations.

20. Inside Viewmerical, rename this new object by double-clicking its original name in the Object window and enter Ice - 10C in the window Rename dataset.

21. Repeat steps 17 to 20 for the remaining ice shape, ice_mvd_m25C.

22. Click the Lock button at the bottom right of the data set list window located in the Objects panel to enable all the grids in the 2D plot.

23. Go to the Query panel and enable the 2D plot. Change the Cutting plane to Z and Mode to Geometry. At the bottom left of the 2D Plot window, set the horizontal axis to X. Change the

<!-- page: 68 -->

color and thickness of the curves by right-clicking the cube menu on the top right and then by choosing the Curve Settings menu.

**Note:**

In this case, since all simulations were executed using a single ice accretion quasi-steady shot, each *-map curve represents the geometry of the NACA0012.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.23%20Ice%20Shapes%20at%20-25,%20-10,%20and%20-7.5%20C.jpg)

Figure 1.23: Ice Shapes at -25, -10, and -7.5 C

At -25 °C (248.15 K), the cooling effects are large, and all droplets freeze almost instantly producing a rime ice shape. This shape generally resembles the original airfoil profile and can be considered somewhat aerodynamic. As the icing temperature increases, more water can run back away from the stagnation zone and freeze where cooling effects become more predominant. This mechanism initiates the growth of ice horns on the upper and lower sides of the airfoil. These geometric features are common in glaze icing conditions and induce flow separation. Therefore they dramatically change the aerodynamic performance of the airfoil.

To properly capture the shape of the ice horns, a multishot computation is recommended where the grid, air and droplet solutions are updated at certain time intervals.

24. Finally, you will compare the film height of the three solutions. To do this, uncheck all Ice* objects located in the Objects panel of Viewmerical.

25. Go back to the Project View. Under the run ice_mvd_m7p5C, right-click its Ice file and select View Results With... → Viewmerical.

26. A message appears asking if you would like to append this solution to a previously opened Viewmerical display. Click New Instance. A new Viewmerical window will be used to compare the solution values.

27. A second message appears asking you to select the view type. In this case, select Ice solution as you are going to compare the solution fields of our ice simulations.

<!-- page: 69 -->

28. Inside Viewmerical, rename this new object by double-clicking its original name in the Object window and enter -7.5C in the window Rename dataset.

29. Repeat steps 25 to 28 for the remaining run folders, ice_mvd_m10C and ice_mvd_m25C. However, this time select Yes to append these solutions to the previous solution.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p69_67.jpg)

30. In the Data panel, inside Files, choose Film Thickness as the Data field. Click Shared inside Color range.

31. Go to the Query panel and activate the 2D plot. Set the Mode to Data and Cutting plane to Z. Set the horizontal axis to Y. The three curves showing the film height for the 3 different temperatures should be visible. Change the curve colors and thickness using the Curve Settings in the cube menu located at the top right.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.24%20Film%20Height%20Variation%20Over%20the%20Ice%20at%20-25,%20-10,%20and%20-7.jpg)

Figure 1.24: Film Height Variation Over the Ice at -25, -10, and -7.5 C

<!-- page: 70 -->

The film height and extent grow with increasing icing temperatures. At -25 °C, almost all droplets freeze upon impact and there is no water runback on the surface. This temperature produces a rime ice shape. In the contrary, the amount of film and water runback of the other two cases clearly produce ice horns and form glaze ice shapes.

**Caution:**

Do not close Fluent Icing if you would like to proceed to the next section.

#### 1.1.4. Postprocessing an Ice Accretion Solution Using CFD-Post Macros

In this tutorial, you will learn how to quickly post-process one-shot Ice results (ice shape and ice solution fields) using two dedicated CFD-Post macros: Ice Cover – 3D-View and Ice Cover – 2D-Plot. For this purpose, the icing solution of your icing simulation at -7.5 °C of Fluent Icing Ice Accretion on the NACA0012 (p. 43) is used and, therefore, completion of Fluent Icing Ice Accretion on the NACA0012 (p. 43) is required.

For more information regarding these macros, consult CFD-Post Macros within the FENSAP-ICE User Manual.

**Note:**

CFD-Post only supports .h5 format files when beta features are enabled. Therefore, in order to ensure full compatibility with CFD-Post, first load CFD-Post, go to Edit → Options.... Inside the Options window, go to CFD-Post → General → Beta Options and check Enable Beta Features.

1. Inside your Fluent Icing window, go to the Ribbon menu and select Results. In Quick-View, click Ice Cover → Ice Cover – CFD-Post.

2. After opening CFD-Post, a Domain Selector window will request confirmation to load the following domains: ice swimsol, map grid, and map swimsol. Click OK to proceed.

<!-- page: 71 -->

Domain Selector

Domains to load

ice swimsol

map grid

日 map swimsol

Don't show this panel again

Note that you can enable this panel at any time from Edit->Options->Files

OK

Cancel

3. Go to the Calculators tab and double-click Macro Calculator. The Macro Calculator’s interface panel will be activated and displayed.

| Outline | Variables | Expressions | Calculators | Turbo |  |
|---|---|---|---|---|---|
| Macro Calculator Mesh Calculator Function Calculator |  |  |  |  |  |

**Note:**

The Macro Calculator can also be accessed by selecting Tools → Macro Calculator from CFD-Post’s main menu.

4. Select the Ice Cover – 3D-View macro script from the Macro drop-down list. This will bring up the user interface which contains all input parameters required to view ICE3D output solutions in the CFD-Post 3D Viewer.

Macro Calculator

Macro

Ice Cover - 3D-View

Please select 1. Multi-shot #, 2. View Mode, 3. Display Mode, 4. Display Variable, 5. Range, 6. Display Mesh, 7. Figure, 8. Movie

<!-- page: 72 -->

5. The default settings inside the Macro Calculator panel will allow you to automatically output the ice shape of a one-shot icing simulation by pressing Calculate. Figure 1.25: Ice View with CFD-Post, Ice Cover (p. 52) shows the output of the default settings of the macro.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.25%20Ice%20View%20with%20CFD-Post,%20Ice%20Cover.jpg)

Figure 1.25: Ice View with CFD-Post, Ice Cover

**Note:**

To change the style of the ice shape display, go to the Display Mode and select one of following options: Ice Cover, Ice Cover – shaded, Ice Cover – No Orig, Ice Cover (only) or Ice Cover (only) - shaded. To output the surface mesh of the ice shape, go to the Display Mesh and select Yes. Figure 1.26: Ice View in CFD-Post, Ice Cover with Display Mesh (p. 53) shows the output of activating Ice Cover under Display Mode by selecting Yes under Display Mesh and pressing Calculate at the bottom of the Macro Calculator.

<!-- page: 73 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.26%20Ice%20View%20in%20CFD-Post,%20Ice%20Cover%20with%20Display%20Mesh.jpg)

Figure 1.26: Ice View in CFD-Post, Ice Cover with Display Mesh

6. To display the solution fields of your icing simulation, you can either select Ice Solution – Overlay, Ice Solution or Surface Solution under Display Mode. In this case, you will output the ice accretion rate over the ice layer. To do this, select Ice Solution – Overlay in Display Mode, Instant. Ice Growth (kg s^-1 m^-2) in Display Variable and No in Display Mesh to turn off the displaying surface mesh.

7. Click Calculate to view the instantaneous ice growth over the ice shape. Figure 1.27: Ice View in CFD-Post, Instantaneous Ice Growth over Ice Cover Surface (p. 54) shows the output of the macro.

<!-- page: 74 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.27%20Ice%20View%20in%20CFD-Post,%20Instantaneous%20Ice%20Growth%20over%20Ic.jpg)

Figure 1.27: Ice View in CFD-Post, Instantaneous Ice Growth over Ice Cover Surface

**Note:**

You are invited to modify the input parameter of Display Variable to view different fields of the ICE3D solution.

8. You will now explore some quick post-processing capabilities of the Ice Cover – 2D-Plot macro. In the Macro drop-down list of the Macro Calculator panel, change the macro to Ice Cover – 2D-Plot.

**Note:**

This switches the macro from Ice Cover – 3D-View to Ice Cover – 2D-Plot. Switch back to Ice Cover – 3D-View in the same way if needed.

9. Change Plot’s Title from default, ICE SHAPE PLOT, to Ice Shape at -7.5 C, since you are creating a 2D-plot of the ice shape.

10. Inside 2D-Plot (with),

• Set Mode to Geometry to output an ice shape. The other options output the ice solution fields.

• Set Cutting Plane By to Z Plane. Specify a Z=0 plane by setting X/Y/Z Plane to 0.

• Set the X-Axis to X and the Y-Axis to Y.

11. To center the 2D-Plot around the leading edge of the NACA0012, in 2D-Plot (with),

<!-- page: 75 -->

Change the (x)Range of the X-Axis from Global to User Specified. Specify values of 0.075 and -0.01 in the input boxes of (Usr.Specif.x)Max and (Usr.Specif.x)Min, respectively.

• Change the (y)Range of the Y-Axis from Global to User Specified. Specify values of 0.03 and -0.03 in the input boxes of (Usr.Specif.y)Max and (Usr.Specif.y)Min, respectively.

12. Leave the other default settings unchanged and click Calculate to create a 2D-Plot of the ice shape in ChartViewer. Adjust the output window’s size. Figure 1.28: 2D-Plot in CFD-Post, Clean Wall Surface and Ice Cover Surface (p. 55) shows the output of the macro.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.28%202D-Plot%20in%20CFD-Post,%20Clean%20Wall%20Surface%20and%20Ice%20Cover.jpg)

Figure 1.28: 2D-Plot in CFD-Post, Clean Wall Surface and Ice Cover Surface

13. To create a 2D-plot of an ice solution field, first change the name of the plot. In this case, enter Ice Thickness at -7.5 C in the Plot’s Title field since you will create a water film 2D plot along the thickness of the airfoil.

14. Inside 2D-Plot (with),

• Set Mode to Solution (on Map Surfaces) to output the water film over the NACA0012. Selecting Solution (on Ice Surfaces) will output the ice field over the ice shape.

• Set Cutting Plane By to Z Plane. Specify a Z=0 plane by setting X/Y/Z Plane to 0.

• Set the X-Axis to Y.

• Set the Y-Axis to Ice Thickness (m).

15. To center the 2D-Plot around a meaningful scale to clearly see the water film distribution, in 2D-Plot (with),

• Make sure that (x)Range of the X-Axis is set to User Specified. Enter values of 0.02 and -0.04 for (Usr.Specif.x)Max and (Usr.Specif.x)Min, respectively.

<!-- page: 76 -->

• Set (y)Range of the Y-Axis to Global. The macro will use the max./min. values of the water film thickness to define the range of the Y-Axis.

16. Leave the other default settings unchanged and click Calculate to update the 2D plot in ChartViewer. Figure 1.29: 2D-Plot in CFD-Post, Ice Thickness Distribution (p. 56) shows the output of the macro.

**Note:**

You are invited to modify the input parameter of 2D-Plot (with) → Y-Axis to view different fields of the ICE3D solution.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.29%202D-Plot%20in%20CFD-Post,%20Ice%20Thickness%20Distribution.jpg)

Figure 1.29: 2D-Plot in CFD-Post, Ice Thickness Distribution

#### 1.1.5. Multi-Shot Ice Accretion with Automatic Remeshing

As ice grows, the geometric profile of the contaminated airfoil changes which modifies the flow of air and water droplets around it. The quasi-steady multishot approach allows simulation of realistic and accurate ice shapes. In this approach, the total time of ice accretion is divided into smaller steadystate intervals (shots), where the mesh used to calculate the airflow, the droplet impingement, and the ice accretion is updated at the end of each shot to account for the ice shape. In this tutorial, you will use automatic remeshing with Fluent Meshing to rebuild a computational domain around the ice shape generated at each shot.

**Note:**

Two approaches are supported in Fluent Icing to represent the computational domain at each shot: the automatic mesh displacement approach and the automatic remeshing with Fluent Meshing method.

<!-- page: 77 -->

The automatic mesh displacement uses the initial surface mesh to represent the ice shape. Surface nodes are moved inside the computational domain to represent the ice that forms at each shot. This process keeps the number of nodes and cells constant. As the ice shape grows, the total area covered by the boundary wall mesh increases which changes the size and the aspect ratio of the cells near the ice. This may result in a less than optimal grid spacing if the initial mesh is not fine enough. For complex ice shapes, manual remeshing maybe required in order to continue the multishot process when using automatic mesh displacement.

Alternatively, it is possible to use automatic remeshing with Fluent Meshing when simulating multi-shot icing. Remeshing refines and reorganizes the mesh topology on and around the ice. This leads to more stable and accurate air and droplet solutions for the next shot. Negative volume elements that often form with large mesh deformations are avoided with remeshing. For more information regarding automatic remeshing, consult Ice.

1. This tutorial is a continuation of the previous tutorial. The last run that was computed was the ice_mvd_m7p5C run. The current settings setup in the simulation panel will be consistent with the settings from that run. However, to be certain that you begin from those conditions, you may right-click the ice_mvd_m7p5C run in the Project View panel and select Load settings.

2. In the Outline View, go to Setup → Ice. In its Properties window, check Beading under Model. Beading is the roughness model of the Ice component. At the end of each shot, Beading will produce a roughness distribution that is used by the airflow solver (Fluent or FENSAP) during the next shot. This approach removes any arbitrary specification of roughness value. The first shot always needs some initial roughness, 0.5 mm in In-Flight Icing Tutorial Using Fluent Icing (p. 1), since Ice is not run a priori. However, the remaining shots will use the distribution obtained from the beading model.

**Note:**

Alternatively, the initial shots could be conducted over small time intervals where the surface roughness can be allowed to grow from 0 to a reasonable level, removing the need to specify an initial roughness value. For internal flows, you should start with a zero initial roughness instead. Roughness should be allowed to build progressively using shorter icing shots.

**3. Click Solution and, in its Properties window, under Multi-shot:**

• Set Number of Shots to 3.

• Check Save Files at Each Shot to examine the steady-state solutions at the end of each shot.

At the start of each shot, the airflow can be initialized using the parameters defined in the case file (Reinitialize) or the interpolated airflow solution from the previous shot (Continue). This can be defined inside the Airflow Restart option. In the current simulation, leave it to Reinitialize, which is the default option.

**4. Under Solution → Ice,**

<!-- page: 78 -->

• In Time, change the Total Time of Ice Accretion [s] from 420 to 140 which corresponds to 1/3rd of the total time.

• Click Set-up Remeshing, located at the bottom of the Ice panel. This automatically sets Fluent Meshing as the remeshing solver, and adds extra options, under Remeshing, to control the type of mesh refinement at each shot.

• Below Remeshing, several options are available to control the surface mesh refinement as well as hexas (boundary layer cells) and prisms that will compose the computational domain at each shot. Enter the following settings as shown in the image below.

| ©Remeshing |  |
|---|---|
| Additional Options | √ |
| Global Sizing - Min/Max | [0.0002, 1] |
| Global Sizing - Growth Rate | 1.2 |
| Proximity Sizing - Min | 0.001 |
| Proximity Sizing - Growth Rate | 1.1 |
| Proximity Sizing - Cells per Gap | 2 |
| Curvature Sizing - Min/Max | [0.0002, 0.004] |
| Curvature Sizing - Growth Rate | 1.1 |
| Curvature Sizing - Normal Angle | 5 |
| Prism - Number of Layers | 32 |
| Prism - First Cell Height | 1e-6 |
| Prism - Last Cell Ratio | 10 |
| Material Point | [0.57, 0, 0.05] |
| Wrap - Resolution Factor | 0.75 |
| Cell Sizing | Geometric |
| Cell Sizing - Growth Rate | 1.2 |
| Dimension | 2.5D |
| Extrusion - Z Thickness | 0.1 |
| Rotational Periodic | □ |
| Translational Periodic |  |

By selecting 2.5D under Dimension, you are indicating to Fluent Meshing to generate a 2.5D mesh by extruding a surface mesh from one symmetry plane to the other. Therefore, there are some requirements that the initial case file that is imported into Fluent Icing must have:

Symmetry planes that represent the span of the airfoil must be Z planes. One of the two symmetry planes must be located at Z=0 and the other should be placed at a Z+ location.

– Both symmetry planes must share the same zone name and type.

<!-- page: 79 -->

– The material point must be located near the trailing edge and at half-span.

Below are some useful recommendations to consider based on the type of trailing edge that your 2.5D airfoil has:

– Sharp trailing edge

Split the pressure and suction sides into two separated zone BCs. The trailing edge will be a geometric edge that separates these two BCs.

– Blunt trailing edge

Put the blunt trailing edge surface in a separate zone BC.

For more information, consult Ice.

5. Right-click Solution and then select Reset to automatically remove previous airflow, particles and ice solutions from memory.

6. Launch the multishot calculation by right-clicking Solution and then by selecting Run Multi-Shot. A Warning message will appear highlighting the need to switch to Use ref. temperature in order to proceed with this multishot simulation. Select Use ref. temperature since the icing temperature must be identical to the airflow reference temperature when running a multishot simulation.

7. Another window will appear. Name the new run ice_mvd_m7p5C_multi and press OK.

8. Go to the Plots window and monitor the convergence of Airflow, Particles and Ice solvers. In the Plots window, first select a shot and a solver next to Dataset, and then choose the residual or report to output next to Curve. The image below shows the residuals of the 3rd shot of the Airflow and Particles solvers.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p79_74.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p79_75.jpg)

9. Go to the Project View by clicking the Project tab in the top ribbon menu. Under the naca0012_icing (loaded) simulation, a new run named ice_mvd_m7p5C_multi now appears and is specified as (current). Expand the run by clicking the + icon to the left of ice_mvd_m7p5C_multi to show the files associated with the run. A shot.** folder is created for each shot of the icing calculation, and includes a two-digit number that links these folders to their shot number. Once all calculations are complete, view the final ice shape by following these steps:

<!-- page: 80 -->

a. Right-click shot.01/Ice and select Surface Grid → View With Viewmerical to load the clean airfoil surface. Select New Instance if asked to append this solution to an existing Viewmerical window.

b. Right-clicking shot.03/Ice and select View Results With... → Viewmerical to load the result of computed ice shape. Click Append when a message appears asking if you would like to append this to a previously opened Viewmerical display. A View Ice dialog will then open asking you to select the view type, select Ice Cover to proceed.

c. In Viewmerical, click the loaded clean airfoil surface grid-naca0012.01.map.grid under the Objects panel. In Object, select Metallic + Smooth and double-click Cell to open the Select Color window. In this window, set the HTML color to #474747 and press OK.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p80_76.jpg)

d. Click the loaded ice shape ice-naca0012.03.swimsol under the Objects panel. Make sure that Metallic + Smooth is selected in Object. Go to the Data panel and select Ice cover (only) under the Display mode of ICE3D. Set the Ice Growth value to 0.1 kg/m^2 under Ice thickness threshold.

<!-- page: 81 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p81_77.jpg)

e. Go to the View panel. Set the Ambient light boost to a value of 20 % under Global display settings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.30%203-Shots%20Ice%20Shape%20at%20-7.5%20C.jpg)

Figure 1.30: 3-Shots Ice Shape at -7.5 C

After viewing this ice shape, close Viewmerical.

<!-- page: 82 -->

10. Next, compare the ice shape of the multishot run to that of the single shot run. Go to the Project View. Under the run ice_mvd_m7p5C_multi, right-click shot.01/Ice and select Surface Grid → View With Viewmerical. This grid file represents the surface grid (called naca0012.01.map.grid on disk) used to calculate the 1st shot of ice accretion.

11. Rename this object by double-clicking the grid-naca0012.01.map.grid object name and enter Airfoil into the Rename dataset window.

12. Under the run ice_mvd_m7p5C_multi, right-click shot.03/Ice and select Iced grid → View with View- merical. This grid file represents the ice surface grid (naca0012..03.ice.grid on disk) calculated during the 3rd shot of ice accretion.

13. A message appears asking if you would like to append this to a previously opened Viewmerical display. Choose Append.

14. Rename this object by double-clicking the grid-naca0012.03.ice.grid object name and enter Ice -7p5C, 3 shots in the Rename dataset window.

15. Under the run ice_mvd_m7p5C, right-click Ice and select Iced grid → View with Viewmerical. This grid file represents the ice surface grid calculated during the single shot run.

16. A message appears asking if you would like to append this to a previously opened Viewmerical display. Choose Append.

17. Rename this object by double-clicking the grid-naca0012.ice.grid object name and enter Ice -7p5C, 1 shot in the Rename dataset window.

18. Click the Lock icon at the lower right of the data set list in the Objects window.

19. Go to the Query panel and activate the 2D plot. Set the Mode to Geometry and Cutting plane to Z. Set the horizontal axis to X. The three curves showing NACA0012 and the ice shapes should be visible. Change the curve colors and thickness using the Curve Settings in the cube menu located at the top right. You can also draw a zoom box by Shift + left-click.

**Note:**

The multishot simulation produces an upper horn that is more pronounced. This is mainly due to the continuous increase in collection efficiency and convective heat fluxes (cooling effects) as the upper horn curvature increases. The lower part of the ice is also thicker where the roughness has grown beyond the initial 0.5mm to about 1 mm (average), which causes the water film to freeze sooner and show less runback compared to the single shot solution.

<!-- page: 83 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.31%20Ice%20Shapes%20at%20-7.5%20C,%20Obtained%20Using%20One%20Shot%20and%20Thre.jpg)

Figure 1.31: Ice Shapes at -7.5 C, Obtained Using One Shot and Three Shots Computations

#### 1.1.6. Multi-Shot Ice Accretion With Automatic Remeshing – Postprocessing Using CFD-Post

In this tutorial, you will learn how to quickly post-process and generate figures and animations of a multishot ice accretion simulation (ice shape and ice solution fields) using two dedicated CFD-Post macros: Ice Cover – 3D-View and Ice Cover – 2D-Plot. For this purpose, the multishot icing solution of Multi-Shot Ice Accretion with Automatic Remeshing (p. 56) is used and, therefore, completion of Multi-Shot Ice Accretion with Automatic Remeshing (p. 56) is required.

For more information regarding these macros, consult CFD-Post Macros within the FENSAP-ICE User Manual.

1. Inside your Fluent Icing window, go to the Ribbon menu and select Results. In Quick-View, click Ice Cover → Multi-shot Ice Cover – CFD-Post.

2. After opening CFD-Post, a Domain Selector window will request confirmation to load the following domains: ice swimsol, map grid, and map swimsol. Click OK to proceed.

3. Go to the Calculators tab and double-click Macro Calculator. The Macro Calculator’s interface panel will be activated and displayed.

<!-- page: 84 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p84_80.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p84_81.jpg)

**Note:**

The Macro Calculator can also be accessed by selecting Tools → Macro Calculator from the CFD-Post’s main menu.

4. Select the Ice Cover – 3D-View macro script from the Macro drop-down list. This will bring up the user interface which contains all input parameters required to view ICE3D output solutions in the CFD-Post 3D Viewer.

**Macro Calculator**

Macro

Ice Cover - 3D-View

Please select 1. Multi-shot #, 2. View Mode, 3. Display Mode, 4. Display Variable, 5. Range, 6. Display Mesh, 7. Figure, 8. Movie

5. The default settings inside the Macro Calculator panel will allow you to automatically output the ice shape for the first shot of the multishot simulation. Output the ice shape at the end of the multishot simulation of Multi-Shot Ice Accretion with Automatic Remeshing (p. 56). This corresponds to the ice shape of shot 3, by specifying 3 for Multi-shot # and clicking Calculate. Figure 1.32: Ice View in CFD-Post, Final Ice Shape (p. 65) shows the output of the final ice shape.

<!-- page: 85 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.32%20Ice%20View%20in%20CFD-Post,%20Final%20Ice%20Shape.jpg)

Figure 1.32: Ice View in CFD-Post, Final Ice Shape

**Note:**

To change the style of the ice shape display, go to Display Mode and select one of following options: Ice Cover, Ice Cover – Shaded, Ice Cover – No Orig, Ice Cover (only) or Ice Cover (only) - shaded. To output the surface mesh of the ice shape, go to the Display Mesh and select Yes.

6. To display the solution fields of your icing simulation, you can either select Ice Solution – Overlay, Ice Solution or Surface Solution under Display Mode. In this case, you will output the ice accretion rate over the ice layer of the 3rd shot. To do this, select Ice Solution – Overlay in Display Mode, Instant. Ice Growth (kg s^-1 m^-2) in Display Variable and No in Display Mesh to turn off the displaying surface mesh.

7. Click Calculate to view the instantaneous ice growth over the ice shape. Figure 1.33: Ice View in CFD-Post, Instantaneous Ice Growth over Ice Cover Surface, Final Ice Shape (p. 66) shows the output of the macro.

<!-- page: 86 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.33%20Ice%20View%20in%20CFD-Post,%20Instantaneous%20Ice%20Growth%20over%20Ic.jpg)

Figure 1.33: Ice View in CFD-Post, Instantaneous Ice Growth over Ice Cover Surface, Final Ice Shape

8. You can also generate and save animations that highlight the ice shape evolution of your multishot simulation. Follow these steps to create and save a custom animation.

• Set Multi-shot # to 1. The animation starts at the assigned shot number in Multi-shot # to the last shot of the simulation.

• Set (Multi-shot) Movie to On and click Calculate to see the animation on the 3D Viewer window.

• To save this animation, in (Multi-shot) Movie,

– Set Save to Yes.

– Select an export Format. Two formats are supported, wmv and MPEG4. The default is wmv.

– Specify a Filename.

• Click Calculate to generate and save the animation. A message will appear to notify you of the location where the animation is saved and of the first shot used to generate the animation.

**Note:**

If CFD-Post was opened using Fluent Icing, the animation will be saved in your run directory. If CFD-Post was opened in standalone mode, the animation will be saved in the Window’s system default folder.

<!-- page: 87 -->

9. Select Ice Cover – 2D-Plot from the Macro drop-down list to create 2D-plots of the multishot simulation. You will create a 2D-Plot that contains all the ice shapes generated by the multishot simulation.

10. Make sure that Multi-shot # is set to 1.

11. Change Plot’s Title from ICE SHAPE PLOT, to Multishot Ice Shape at -7.5 C (3 shots).

12. Select Multi-Shots in 2D-Plot (with). The macro will generate a series of 2D plot curves, starting from the assigned shot number in Multi-shot # to the last shot of the simulation.

13. Inside 2D-Plot (with),

• Set Mode to Geometry to output an ice shape. The other options output the ice solution fields.

• Set Cutting Plane By to Z Plane. Specify a Z=0 plane by setting X/Y/Z Plane to 0.

• Set the X-Axis to X and the Y-Axis to Y.

14. To center the 2D-Plot around the leading edge of the NACA0012, in 2D-Plot (with),

• Change the (x)Range of the X-Axis from Global to User Specified. Specify values of 0.06 and -0.025 in the input boxes of (Usr.Specif.x)Max and (Usr.Specif.x)Min, respectively.

• Change the (y)Range of the Y-Axis from Global to User Specified. Specify values of 0.025 and -0.035 in the input boxes of (Usr.Specif.y)Max and (Usr.Specif.y)Min, respectively.

15. Leave the other default settings unchanged and click Calculate to create a 2D-Plot of the multiple ice shapes in ChartViewer of CFD-Post. Adjust the output window’s size. Figure 1.34: 2D-Plot in CFD-Post, Ice Shapes of the Multishot Simulation (p. 68) shows the output of the macro.

<!-- page: 88 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.34%202D-Plot%20in%20CFD-Post,%20Ice%20Shapes%20of%20the%20Multishot%20Simul.jpg)

Figure 1.34: 2D-Plot in CFD-Post, Ice Shapes of the Multishot Simulation

**Note:**

To create 2D plots of the ice solution fields, go to 2D-Plot (with) → Mode and select either Solution (on Ice Surfaces) or Solution (on Map Surfaces). Then go to 2D-Plot (with) → Y-Axis and select the ice solution field of interest. Specify a (x)Range and a (y)Range that are suitable. Click Calculate to output the 2D-Plot of the ice solution field in ChartViewer.

16. The 2D-Plot macro can also export all plotted curves to .csv format file and simultaneously save the plot as a figure. Keep all input parameters above unchanged and follow these steps.

• To export all plotted curves to a .csv file, set Export (to csv) to Yes and specify a file name under Filename (csv).

• To save a figure of the 2D-Plot, set Save Figure to Yes, select a Format for the figure (PNG or BMP) and specify a Filename to save the figure.

• Click Calculate to generate the 2D plot, export all data points to a .csv file and save the plot into a figure file. A message will appear to notify you of the location where the .csv and figure file are saved.

**Note:**

If CFD-Post was opened using Fluent Icing, both the .csv and figure files will be saved in the working directory. If CFD-Post was opened in standalone mode, both files will be saved in the Windows’ system default folder.

<!-- page: 89 -->

#### 1.1.7. FENSAP Airflow on the Clean NACA0012 Airfoil

The objective of this tutorial is to obtain an airflow solution around a clean NACA0012 airfoil using FENSAP in Fluent Icing.

**Note:**

In this tutorial the FENSAP Airflow Solver is used. If you would like to instead use the Fluent Airflow Solver, go to In-Flight Icing Tutorial Using Fluent Icing (p. 1).

FENSAP-ICE modules in Fluent Icing solve only 3D problems. In order to solve pure 2-D problems, it is recommended to generate 3D grids by extruding these 2D domains along their span or thickness. One single element is sufficient to represent the span or thickness of the 3D domain. In this manner, Fluent Icing is always executed in 3-D mode.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.35%20NACA0012%20Structured%20C-Mesh%20Overview%20and%20Close-Up.jpg)

Figure 1.35: NACA0012 Structured C-Mesh Overview and Close-Up

#### 1.1.7.1. FENSAP Airflow Solution on a Clean NACA0012 Airfoil

1. Using the same grid file as In-Flight Icing Tutorial Using Fluent Icing (p. 1), launch Fluent Icing on your computer. In the Fluent Launcher window, select Icing. Icing is only available if Capability Level → Enterprise is selected. The usage of the Icing feature requires a Fluent license with Enterprise level. Set the number of processes to 2 to 4 CPUs. Click Start to launch Fluent Icing.

2. Once Fluent Icing opens, the Project tab will be displayed by default. In the Project’s top ribbon panel, select Project → New... and enter FLUENT_ICING_NACA0012_FENSAP to create a new project folder.

3. In the Project’s top ribbon panel, select Simulation → Import Case, and browse to and select the ../workshop_input_files/Input_Grid/Naca0012/naca0012.cas.h5 file created in the previous section. A New Simulation window will appear. Enter the Name of the

<!-- page: 90 -->

New Simulation as naca0012_icing, and check to enable Load in Solver. A new simulation folder will be created in your project folder, and the naca0012.cas.h5 file will be imported.

**Note:**

The naca0012.cas.h5 input case file has already been setup properly in standalone Fluent for use in Fluent Icing simulations.

4. After the .cas.h5 file has been successfully loaded, the Simulation tab is displayed, and a new simulation tree appears under naca0012_icing (loaded) in the Outline View window.

5. Select Setup under naca0012_icing (loaded) and, in its Properties window, uncheck Particles and Ice.

6. Inside the Outline View window, right-click the Airflow icon located under Setup and select Update with Fluent Case Settings to make sure that the Fluent simulation settings are properly transferred to Fluent Icing.

7. Left-click the Airflow icon to bring up the Airflow window. Under Setup → Airflow in the General section, set the Airflow Solver to FENSAP.

8. Under Outline View, click Setup → Airflow → FENSAP. In the Turbulence section, set the Turbulence Model to Spalart-Allmaras and Transition to No transition.

9. Under Setup → Boundary Conditions, expand Inlets and select pressure-far-field-4. In the properties panel, Conditions is set to Case settings by default. This setting ensures that the boundary conditions will be taken directly from the settings already applied in the case file. If you would like to modify the boundary conditions for a particular run, Conditions can be set to Edit, which causes all the boundary conditions for that boundary type to appear in the properties panel. For now, keep Conditions set to Case settings.

10. Under Setup → Boundary Conditions, expand Walls and click the wall surfaces (wall-5, wall-6 and wall-7). The wall boundary conditions have already been setup properly in the initial case file. Notice that the Thermal Conditions are set to Temperature and the Temperature [K] value is set to 280.929 K. This value is equivalent to 10 degrees higher than the adiabatic stagnation air temperature, which is the classic method for performing icing simulations, and can be set by right-clicking the wall surface name in the Outline View and then by selecting Set Temperature to Adiabatic+10.

11. Under Solution → Airflow, increase the Number of Iterations to 500. Set the CFL to 100, enable CFL Ramping and set the CFL Ramping Iterations to 300. A steady state simulation will be executed.

12. Under the Output, set Forces to Drag-Custom direction. Set the Lift Axis to Y+. Set the Drag - X, Drag - Y and Drag - Z values to 0.997564, 0.069756, and 0, respectively. Set the Reference Area to 0.05334 m2.

13. Right-click the Airflow icon under Solution and select Calculate to launch this simulation. A new window will appear requesting a name for the new run. Name the new run flow_clean.

<!-- page: 91 -->

14. Once the computation is complete, the Airflow solution will appear in the flow_clean run directory.

15. Take a look at the convergence history of this simulation in the Plots window located at the right of your screen. The following two figures show the convergence of residuals and lift and drag coefficients. You can obtain these figures by selecting Residuals, Forces – Lift coefficient and Forces – Drag coefficient respectively next to Curve which is located at the top of the Plots window.

In the Console, the residuals and coefficients are provided at each iteration. Examine the convergence of lift and drag coefficients listed as lift and drag. Lift and drag coefficients have converged to 4.617600e-01 and 8.32458-03 respectively.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.36%20Scaled%20Residuals.jpg)

Figure 1.36: Scaled Residuals

<!-- page: 92 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.37%20Convergence%20of%20Lift%20and%20Drag%20Coefficients%20of%20the%20Rough.jpg)

Figure 1.37: Convergence of Lift and Drag Coefficients of the Rough Airfoil

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p92_88.jpg)

<!-- page: 93 -->

16. Go to the ribbon bar of your Fluent Icing window and, under Results → Quick-View → Contour, choose Heat Flux (Walls) to output the convective heat flux over the rough NACA0012. See Figure 1.39: Convective Heat Flux Over the Clean NACA0012 Airfoil (p. 73).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.39%20Convective%20Heat%20Flux%20Over%20the%20Clean%20NACA0012%20Airfoil.jpg)

Figure 1.39: Convective Heat Flux Over the Clean NACA0012 Airfoil

17. Within the Project View, you will notice that the naca0012_icing (loaded) simulation now contains the run folder flow_clean, which contains the Airflow solution.

#### 1.1.8. FENSAP Airflow Solution on the Rough NACA0012 Airfoil

The objective of this tutorial is to obtain an airflow solution around a rough NACA0012 airfoil using FENSAP, within the Fluent Icing framework, and to use this solution for water catch and ice accretion simulations. Completion of the previous tutorial, FENSAP Airflow on the Clean NACA0012 Airfoil (p. 69), is required before beginning this tutorial.

Ice forms surface roughness as it accretes. This roughness increases the momentum deficit and the skin friction, which in turn thickens the boundary layer and increases drag. Convective heat flux is also in- creased through additional turbulent conductivity within the boundary layer. It is therefore

<!-- page: 94 -->

essential to properly model the roughness produced naturally by the ice accretion process to obtain realistic ice shapes. Fluent Icing models such roughness by applying an appropriate sand-grain roughness height distribution over iced walls. In Fluent Icing, this height can be specified on each wall as a constant value, or as a distribution via empirical or analytical methods such as ice bead modeling. See Surface Roughness within the FENSAP-ICE User Manual or the Set-up → Boundary Conditions → Wall and Set-up → Ice sections within the Fluent User's Guide for more details on surface roughness.

**Note:**

If you closed your Fluent Icing session since the completion of the last tutorial, you must reopen your project and load your previous simulation and settings. To do this, open Fluent Icing, select Project → Open..., and navigate to and select your FLU-ENT_ICING_NACA0012_FENSAP.flprj project file. Once the project is open, rightclick the naca0012_icing simulation folder, and select Load in Solver. The simulation will be opened, and your window display will switch to the simulation view, with a simulation tree appearing under naca0012_icing (loaded). To ensure that you are working from the most recent settings, go back to the Project View, right-click the flow_clean run, and select Load Settings. Finally, go back to the simulation view to continue with the tutorial.

1. Select Setup under naca0012_icing (loaded) and, in its Properties window, make sure Particles and Ice are unchecked.

2. Under Setup → Boundary Conditions, update the following wall surfaces:

• Select the wall-5 boundary. In the Wall Roughness section of Airflow, select High roughness for Icing and set its Roughness Height [m] to 0.0005 m.

• Repeat this process for wall boundaries wall-6, and wall-7.

3. Under Solution, right-click Airflow from the side menu. Select Reset.

4. Right-click Airflow again and select Calculate to launch this simulation. A window may appear asking if the current run should be continued. Select No. A New run window will then appear requesting a name for the new run. Name the new run flow_rough.

**Note:**

If you closed Fluent Icing after the completion of the last tutorial, a window will appear asking to create a new run once you click Calculate. Set the Name of the new run to flow_rough and press OK.

5. Once the computation is complete, the Airflow solution will appear in the flow_rough run directory.

6. Take a look at the convergence history of this simulation in the Graphics window located at the right of your screen. The following two figures show the convergence of residuals and lift and drag coefficients. You can enlarge and move the legend box in the Graphics window by dragging one side of the box.

<!-- page: 95 -->

In the Console, the residuals and coefficients are provided at each iteration. As it is not possible to zoom in on the graphs, the printed values in the log can be referred to if needed. Examine the convergence of lift and drag coefficients listed as lift and drag. Lift and drag coefficients have converged to 4.247817e-01 and 1.874172-02 respectively.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.40%20Scaled%20Residuals.jpg)

Figure 1.40: Scaled Residuals

<!-- page: 96 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.41%20Convergence%20of%20Lift%20and%20Drag%20Coefficients%20of%20the%20Rough.jpg)

Figure 1.41: Convergence of Lift and Drag Coefficients of the Rough Airfoil

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p96_92.jpg)

<!-- page: 97 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.42%20The%20Residual%20Values.jpg)

Figure 1.42: The Residual Values

7. Go to the ribbon bar of your Fluent Icing window and, under Results → Quick-View → Contour, choose Heat Flux (Walls) to output the convective heat flux over the rough NACA0012. See Figure 1.43: Convective Heat Flux Over the NACA0012 (p. 77).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.43%20Convective%20Heat%20Flux%20Over%20the%20NACA0012.jpg)

Figure 1.43: Convective Heat Flux Over the NACA0012

This tutorial described the process of simulating the rough airflow over the NACA0012 airfoil using the FENSAP Airflow Solver within Fluent Icing. This can be seen as an alternate tutorial to In-Flight Icing Tutorial Using Fluent Icing (p. 1), where Fluent is used as the airflow solver. After completing this alternate tutorial, you may continue with the droplet impingement and icing tu-

<!-- page: 98 -->

torials, Droplet Impingement on the NACA0012 (p. 23) through Multi-Shot Ice Accretion With Automatic Remeshing – Postprocessing Using CFD-Post (p. 63), as the procedure is similar.

**Caution:**

If you would like to continue with additional tutorials, do not close Fluent Icing.

#### 1.1.9. Scheduling a Sequence of Runs With Fluent Icing

This tutorial is divided into the following sections:

1.1.9.1. Introduction

1.1.9.2. Problem Description

1.1.9.3. Setup and Solution

1.1.9.4. Summary

#### 1.1.9.1. Introduction

The Run Sequence feature makes it possible to prepare several runs with different settings and execute them in sequence without having to manually change settings between each runs. It is available if Advanced Settings is enabled through File → Preferences... → Icing, and activated by selecting File → Read Run Sequence…. A Select File dialog will open allowing you to select the spreadsheet that contains the list of runs. The spreadsheet must be in .csv format and follow a certain structure to be read correctly by Fluent Icing.

#### 1.1.9.2. Problem Description

The goal of this tutorial is to explore different icing conditions using Fluent Icing's Run Sequence feature which will allow you to find out the most critical icing condition, generate an ice shape in that condition and compare the wing performance degradation due to ice at different angles of attack.

#### 1.1.9.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

1.1.9.3.1. Preparation

1.1.9.3.2. Setup

1.1.9.3.3. Post-processing

#### 1.1.9.3.1. Preparation

To prepare for running this tutorial:

1. Download the fluent_icing_run_sequence.zip file .

2. Unzip fluent_icing_run_sequence.zip to your working directory.

3. The file, grid.cas, can be found in the folder.

<!-- page: 99 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p99_95.jpg)

4. Use the Fluent Launcher to start Ansys Fluent.

5. In the Fluent Launcher, set the Capability Level to Enterprise, then select Icing.

6. Set Solver Processes between 4 and 8.

7. Click Start.

Alternatively, Fluent Icing can be opened using the icing (on Linux) or icing.bat (on Windows) file inside the fluent/bin/ folder.

Uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

Project → Workspaces → Options

Workspaces

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p99_96.jpg)

Options

Use Custom Solver Launch Settings

Show Solution Workspace on Launch Enable Solution Workspace Graphics

#### 1.1.9.3.2. Setup

1. Create a new project file.

H File → New Project...

2. Enter Run_Sequence_Tutorial as the Project file name within the Select File dialog.

3. Select and import the grid.cas input grid.

Project → Simulation → Import Case

A New Simulation window will appear. Enter the Name of the New Simulation as grid, and check to enable Load in Solver. Click OK.

<!-- page: 100 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p100_97.jpg)

A new simulation folder will be created in the Project View, and the grid.cas file will be imported.

<!-- page: 101 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.44%20Fluent%20Icing%20Workspace.jpg)

Figure 1.44: Fluent Icing Workspace

4. Enable Advanced Settings to expose advanced features.

File → Preferences... → Icing → Advanced Settings

<!-- page: 102 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p102_99.jpg)

5. After the .cas file has been successfully loaded, a new Outline View tree appears under grid (loaded).

<!-- page: 103 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p103_100.jpg)

6. The mesh is now displayed in the Graphics window to the right.

<!-- page: 104 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.45%20Grid%20Mesh%20Display.jpg)

Figure 1.45: Grid Mesh Display

7. Define the Simulation Type.

**Setup**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p104_102.jpg)

Enable Airflow and Particles and Ice under Simulation Type.

8. In the Icing Domain section, retain the following setting:

<!-- page: 105 -->

• Fixed for Reference Frame (Single Domain).

9. Set the Airflow properties for the simulation.

**Setup → Airflow**

| Airflow |  |
|---|---|
| ©General |  |
| Airflow Solver | Fluent 4 |
| ©Reference Conditions |  |
| Characteristic Length [m] | 0.5334 |
| Speed [m/s] | 128 |
| Temperature [K] | 268 |
| Pressure [Pa] | 84312 |
| Mach Number | 0.39 |
| Reynolds Number | 4.423e+6 |
| Adiabatic Stagnation Temperature [K] | 276.154 |
| ©Direction |  |
| Vector Mode | Angle of attack |
| Lift Direction | Y+ 4 |
| Drag Direction | X+ |
| AoA [deg.] | 4 |
| Yaw [deg.] | 0 |
| Velocity Magnitude [m/s] | 128 |

• In the General section:

– Retain the default selection of Fluent for Airflow Solver.

• In the Reference Conditions section, retain the following settings:

– 0.5334 for Characteristic Length [m].

– 128 for Speed [m/s].

– 268 for Temperature [K].

– 84312 for Pressure [Pa].

• In the Direction section, retain the following settings:

– Angle of attack for Vector Mode.

<!-- page: 106 -->

– Y+ for Lift Direction.

– X+ for Drag Direction.

– 4 for AoA [deg.].

– 0 for Yaw [deg.].

– 128 for Vector Magnitude [m/s].

10. Set the Fluent properties for the simulation.

**Setup → Airflow → Fluent**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p106_103.jpg)

• In the Solver section:

– Retain the default selection of Pressure-based for Type.

• In the Models section, retain the following settings:

– Enable Energy.

– K-Omega 2-eqn for Turbulence.

– SST for k-omega Model.

– Disabled for Transition Model.

– Enable both Viscous Heating and Turb. Production Limiter.

• In the Materials section, retain the following setting:

<!-- page: 107 -->

– Case settings for Fluid.

11. Set the Particles properties of the simulation.

**Setup → Particles**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p107_104.jpg)

Enable Droplets under Type.

12. Set the Droplets properties of the simulation.

**Setup → Particles → Droplets**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p107_105.jpg)

• In the Droplet Conditions section, retain the following settings:

– 0.0024 for LWC [kg/m3].

– 20 for Droplet Diameter [microns].

– 1000 for Water Density [kg/m3].

<!-- page: 108 -->

– Disable SLD.

– Disabled for Appendix Conditions.

• In the Particles Distribution section, retain the following setting:

– Monodispersed for Particles Distribution.

• In the Model section, retain the following settings:

– Water for Droplet Drag Model.

13. Set the Ice properties of the simulation.

**Setup → Ice**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p108_106.jpg)

• In the Ice Accretion Conditions section, retain the following settings:

– 0.9 for Recovery Factor.

– Disable Specify Icing Air Temperature.

– 100 for Relative Humidity.

• In the Model section, retain the following settings:

– Glaze for Icing Model.

– Enable Beading.

– Disabled for Ice Shedding.

• In the Ice Properties section, retain the following settings:

<!-- page: 109 -->

– Constant for Ice Density Type.

– 917 for Constant Ice Density [kg/m3].

14. Set the Boundary Conditions for your simulation.

**Setup → Boundary Conditions → Inlets → pressure-far-field-11**

| pressure-far-field-11 |  |
|---|---|
| Name | pressure-far-field-11 |
| Type | pressure-far-field |
| ©Particles |  |
| From Ref. Conditions | √ |
| Droplet Velocity Vector | □ |
| ©Airflow |  |
| Conditions | Edit |
| Temperature [K] | 268 |
| Pressure [Pa] | 84312 |
| Velocity Mode | Mach 4 |
| Speed [m/s] | 128 |
| Mach Number | 0.390029 |
| Direction | Vector Angle 4 |
| Alpha (X-Y) [deg.] | 4 |
| Beta (X-Z) [deg.] | 0 |
| Flow Direction X [m/s] | 0.997564 |
| Flow Direction Y [m/s] | 0.0697565 |
| Flow Direction Z [m/s] | 0 |
| Turbulence Specification | Intensity and Viscosity Ratio |
| Turbulent Intensity [%] | 0.08 |
| Turbulent Viscosity Ratio | 1e-5 |

**• In the Airflow section:**

– Press Import Ref. Conditions to import the reference conditions of the case file.

– Select Vector components under the Direction drop-down list.

– 0.997564 for Flow Direction X.

– 0.0697565 for Flow Direction Y.

<!-- page: 110 -->

– 0 for Flow Direction Z.

– Select Intensity and Viscosity Ratio under the Turbulence Specification drop-down list.

– 0.08 for Turbulent Intensity [%].

– 1e-5 for Turbulent Viscosity Ratio.

Note:

Repeat the steps above for pressure-far-field-4.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p110_107.jpg)

Setup → Boundary Conditions → Walls → zone2000

**• In the Airflow section:**

– Retain the default selection of Temperature for Thermal Conditions.

– Press on Temp. Adiabatic+10 to ensure a temperature value (adiabatic temperature + 10 degree) is imposed on the wall.

– Select High roughness for Icing under the Wall Roughness drop-down list.

– Set Roughness Height [m] to 0.0005.

– Repeat the steps above for zone2001 through zone2004.

15. Set the Solution properties of your simulation.

<!-- page: 111 -->

**Solution → Airflow**

**Airflow**

**©Time Integration**

Number of Iterations

1000

Method

Courant Number

**Initialization**

Method

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p111_108.jpg)

FMG Courant Number

FMG

0.75

**©Post-processing Output**

Write Post-processing Files

Disabled

Additional Output in FENSAP Format

• In the Time Integration section:

– Set Number of Iterations to 1000.

– Select CFL under the Method drop-down list.

– Retain the default value of 50 for Courant Number.

• In the Initialization section:

– Select FMG under the Method drop-down list.

– Retain the default value of 0.75 for FMG Courant Number.

• In the Post-processing Output section:

– Retain the default selection of Disabled for Write Post-processing Files.

**16. Solution → Particles**

<!-- page: 112 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p112_109.jpg)

• In the Run Settings section, retain the following setting:

– 200 for Number of Iterations.

• In the Solver section, retain the following settings:

– 20 for CFL.

– 1e-5 for Artificial Viscosity Coef.

– 1e-8 for Residual Cut-Off.

– 1e-10 for Change in Total Beta.

• In the Initialization section, retain the following settings:

– The Velocity settings will be set to From Airflow conditions. The settings imported under the Airflow panel will be used.

– Disable Dry Initialization.

• In the Monitors section, retain the following settings:

– Enable Total Beta.

<!-- page: 113 -->

– Enable Change in Total Beta.

– Disable Mass Deficit.

**17. Solution → Ice**

| Ice |  |
|---|---|
| ©Time |  |
| Total Time of Ice Accretion [s] | 140 |
| Automatic Time Step | √ |
| ©Advanced |  |
| Disable EID Preprocessing |  |
| ©Mesh |  |
| Remeshing | Fluent Meshing |
| ©Remeshing |  |
| Additional Options |  |
| Global Sizing - Min/Max | [0.001, 0.1] |
| Global Sizing - Growth Rate | 1.2 |
| Proximity Sizing - Min | 0.001 |
| Curvature Sizing - Min/Max | [0.001, 0.01] |
| Curvature Sizing - Growth Rate | 1.2 |
| Prism - Number of Layers | 21 |
| Prism - First Cell Aspect Ratio | 1000 |
| Prism - Growth Rate | 1.2 |
| Material Point | [0.57, 0, 0.05] |
| Dimension | 2.5D 4 |
| Extrusion - Z Thickness | 0.1 |
| Rotational Periodic | □ |
| Translational Periodic |  |

• In the Time section, retain the following setting:

– 140 for Total Time of Ice Accretion [s].

– Enable Automatic Time Step.

• In the Mesh section:

– Retain the default selection of Fluent Meshing for Remeshing.

<!-- page: 114 -->

• In the Remeshing section, retain the following settings:

– [0.001, 0.1] for Global Sizing - Min/Max.

– 1.2 for Global Sizing - Growth Rate.

– 0.001 for Proximity Sizing - Min.

– [0.001, 0.01] for Curvature Sizing - Min/Max.

– 1.2 for Curvature Sizing - Growth Rate.

– 21 for Prism - Number of Layers.

– 1000 for Prism - First Cell Aspect Ratio.

– 1.2 for Prism - Growth Rate.

– [0.57, 0, 0.05] for Material Point.

– 2.5D for Dimension.

– 0.1 for Extrusion - Z Thickness.

18. Open the ice_parametric.csv file found within fluent_icing_run_sequence.zip.

The file contains mandatory columns consisting of specific keywords listed below pertaining to settings within the Fluent Icing user interface Properties panel.

• Cell A2 - simulation: The .cas file used for the simulation.

• Cell B2 - run: The run name which will be displayed within the Project View after the simulation completes.

• Cell C1 - keywords: The solver used for the specific run.

• – Cell C2 - solver

– Cell D2 - Pressure

– Cell E2 - Temperature

• Cell F1 - Walls

– Cell F2 - Temperature

• Cell G1 - Setup Particles

– Cell G2 - Droplet Diameter

• Cell H1 - Setup Particles

– Cell H2 - LWC

<!-- page: 115 -->

The first run (flow_268K - B3) is a flow simulation at 5000 feet with a -10 degree temperature deviation from standard atmosphere. The walls are at adiabatic temperature +10 degrees.

**Note:**

The Pressure and Temperature columns will overwrite everywhere you have Pressure or Temperature defined in Fluent Icing (Reference Values, Inlets, Walls). For example, Temperature will overwrite Temperature [K] (temperature at the wall) found under Setup → Boundary Conditions → Walls → zone2000. Therefore, columns using the Walls keyword have been added to use a different temperature at the walls.

**19. Review the Particles and Ice runs.**

|  | A | B | C | D | E | F | G | H |
|---|---|---|---|---|---|---|---|---|
| 1 |  |  | keywords |  |  | Walls | Setup Particles | Setup Particles |
| 2 | simulation | run | solver | Pressure | Temperature | Temperature | Droplet Diameter | LWC |
| 3 | grid | flow_268K | flow | 84312 | 268 | 283.28 |  |  |
| 4 | grid | particles_20micron_268K | particles |  |  |  | 20 | 0.0024 |
| 5 | grid | ice_20micron_268K | ice |  |  |  |  |  |

Following Appendix C conditions, 20 microns (Cell G4) is specified as your Droplet Diameter and 0.0024 kg/m3 (Cell H4) as the LWC. These settings match those found under the Droplets panel.

Row 5 contains your Ice run as shown in the figure above.

You would continue adding the same Particles and Ice conditions for 30 and 40 microns with a LWC of 0.0017 and 0.00063 respectively.

|  | A | B | C | D | E | F | G | H |
|---|---|---|---|---|---|---|---|---|
| 1 |  |  | keywords |  |  | Walls | Setup Particles | Setup Particles |
| 2 | simulation | run | solver | Pressure | Temperature | Temperature | Droplet Diameter | LWC |
| 3 | grid | flow_268K | flow | 84312 | 268 | 283.28 |  |  |
| 4 | grid | particles_20micron_268K | particles |  |  |  | 20 | 0.0024 |
| 5 | grid | ice_20micron_268K | ice |  |  |  |  |  |
| 6 | grid | particles_30micron_268K | particles |  |  |  | 30 | 0.0017 |
| 7 | grid | ice_30micron_268K | ice |  |  |  |  |  |
| 8 | grid | particles_40micron_268K | particles |  |  |  | 40 | 0.00063 |
| 9 | grid | ice_40micron_268K | ice |  |  |  |  |  |

20. The same steps are repeated for 10,000ft (flow_258K) and 15,000ft (flow_248K).

The final spreadsheet is shown below:

<!-- page: 116 -->

|  | A | B | C | D | E | F | G | H |
|---|---|---|---|---|---|---|---|---|
| 1 |  |  | keywords |  |  | Walls | Setup Particles | Setup Particles |
| 2 | simulation | run | solver | Pressure | Temperature | Temperature | Droplet Diameter | LWC |
| 3 | grid | flow_268K | flow | 84312 | 268 | 283.28 |  |  |
| 4 | grid | particles_20micron_268K | particles |  |  |  | 20 | 0.0024 |
| 5 | grid | ice_20micron_268K | ice |  |  |  |  |  |
| 6 | grid | particles_30micron_268K | particles |  |  |  | 30 | 0.0017 |
| 7 | grid | ice_30micron_268K | ice |  |  |  |  |  |
| 8 | grid | particles_40micron_268K | particles |  |  |  | 40 | 0.00063 |
| 9 | grid | ice_40micron_268K | ice |  |  |  |  |  |
| 10 | grid | flow_258K | flow | 69691 | 258 | 273.28 |  |  |
| 11 | grid | particles_20micron_258K | particles |  |  |  | 20 | 0.002 |
| 12 | grid | ice_20micron_258K | ice |  |  |  |  |  |
| 13 | grid | particles_30micron_258K | particles |  |  |  | 30 | 0.00092 |
| 14 | grid | ice_30micron_258K | ice |  |  |  |  |  |
| 15 | grid | particles_40micron_258K | particles |  |  |  | 40 | 0.00045 |
| 16 | grid | ice_40micron_258K | ice |  |  |  |  |  |
| 17 | grid | flow_248K | flow | 57207.9 | 248 | 263.28 |  |  |
| 18 | grid | particles_20micron_248K | particles |  |  |  | 20 | 0.0013 |
| 19 | grid | ice_20micron_248K | ice |  |  |  |  |  |
| 20 | grid | particles_30micron_248K | particles |  |  |  | 30 | 0.00066 |
| 21 | grid | ice_30micron_248K | ice |  |  |  |  |  |
| 22 | grid | particles_40micron_248K | particles |  |  |  | 40 | 0.00032 |
| 23 | grid | ice_40micron_248K | ice |  |  |  |  |  |

Save this spreadsheet within your Run_Sequence_Tutorial.cffdb/grid project folder.

21. Launch the run sequence.

**File → Read Run Sequence...**

| Fluent Icing |  |
|---|---|
| File | Project |
| New Project...Open Project...Close Project |  |
| Import Case to Project...Save CaseSave Case as... |  |
| Import File... |  |
| Read Script File... |  |
| Read Run Sequence... |  |
| Start Journal... |  |
| Preferences... |  |
| Exit |  |

Select the ice_parametric.csv file from the Select File dialog. Press OK.

<!-- page: 117 -->

A dialog will open advising you Fluent Icing will now execute 21 runs in sequence. Press OK to proceed.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p117_110.jpg)

22. Once the computation is complete, the solution files will be written inside the Project View:

• grid

– flow

– particles

– ice

Project → Project View

<!-- page: 118 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p118_111.jpg)

23. Under the grid (loaded) simulation, a list of run folders now appear. Expand each folder by clicking the + icon to show the files associated with the run. Each folder contains either an Airflow run, three Droplets runs, at different microns (20, 30, 40) and three Ice runs, also at different microns (20, 30, 40).

<!-- page: 119 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p119_112.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p119_113.jpg)

24. When reviewing the convergence of each run, you can see that the least ideal conditions are at 258 K and 20 microns.

25. To view the final ice shape, right-click Ice located under ice_20micron_258k within the Project View. Select View Results With... → Viewmerical. Choose Ice cover in the View Ice dialog.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.46%20Ice%20Shape%20at%20258K%20and%2020%20Microns.jpg)

Figure 1.46: Ice Shape at 258K and 20 Microns

26. Load the ice_20micron_258K settings.

Project View → ice_20micron_258K Load Settings

27. Define the multi-shot run settings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p119_115.jpg)

Solution → Ice

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p119_116.jpg)

• In the Time section, retain the following settings:

– 60 for Total Time of Ice Accretion [s].

– Enable Automatic Time Step.

– Press on Set-Up Remeshing to enable remeshing using Fluent Meshing.

28. Launch the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p119_117.jpg)

Solution

<!-- page: 120 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p120_118.jpg)

• In the Multi-shot section, retain the following settings:

– 4 for Number of Shots.

– Enable Save Files at Each Shot.

– Reinitialize for Airflow Restart.

– Uniform for Settings.

• In the Global Settings section, retain the following settings:

– Minimal for Log Verbosity.

– Default for Plotting.

Launch the simulation by pressing Run Multi-Shot.

A New run window will appear. Set the Name of the new run to multishot_ice_parametric and press OK.

<!-- page: 121 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p121_119.jpg)

**Note:**

Alternatively, you can launch the multi-shot calculation using Solution Run Multi-Shot

29. Once your multi-shot simulation ends, save your case.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p121_120.jpg)

H Project → Simulation → Save Case

30. Once your case has been saved, close your simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p121_121.jpg)

Project → Simulation → Close Simulation

A Information dialog will open asking if you would like to save the case before closing the solver. Press Yes to proceed.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p121_122.jpg)

31. Close your project.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p121_123.jpg)

Project → Project → Close

32. Proceed with creating a new project file.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p121_124.jpg)

File → New Project...

<!-- page: 122 -->

33. Enter Run_Sequence_Tutorial_Iced_Grid as the Project file name within the Select File dialog.

34. Select and import the grid.05.cas file found under Run_Sequence_Tutorial.cffdb/grid/multishot_ice_parametric/grid.05.cas.

**Project → Import Case**

A New Simulation window will appear. Enter the Name of the New Simulation as iced_grid, and check to enable Load in Solver. Click OK.

New Simulation

2 ×

Name of the New Simulation

iced_grid

Load in Solver

Use Custom Solver Launch Settings

OK

Cancel

An Information dialog opens advising you of different node mapping between the current grid and previous solution files. Press OK to proceed since you will be creating new solution files based on the newly imported grid.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p122_125.jpg)

**Information**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p122_126.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p122_127.jpg)

The current grid has a different node mapping.

The previous solutions files are not compatible with the new grid. (To avoid this issue, ensure to use the same CPU count and Fluent version

in the original Fluent computation then in Fluent Icing.)

OK

35. After the grid.05.cas file has been successfully loaded, a new Outline View tree appears under iced_grid (loaded).

<!-- page: 123 -->

36. After importing the file, have a look at the pressure and temperature values under Setup → Airflow

• In the Reference Conditions section, retain the following settings:

– 258 for Temperature [K].

– 69691 for Pressure [Pa].

37. Set the Boundary Conditions for your simulation.

Setup → Boundary Conditions → Inlets → pressure-far-field-11

<!-- page: 124 -->

| pressure-far-field-11 |  |
|---|---|
| Name | pressure-far-field-11 |
| Type | pressure-far-field |
| ©Particles |  |
| From Ref. Conditions | V |
| Droplet Velocity Vector | □ |
| ©Airflow |  |
| Conditions | Edit |
| Temperature [K] | 258 |
| Pressure [Pa] | 69691 |
| Velocity Mode | Mach 4 |
| Speed [m/s] | 128 |
| Mach Number | 0.397516 |
| Direction | Vector components 4 |
| Flow Direction X | 0.997564 |
| Flow Direction Y | 0.0697565 |
| Flow Direction Z | 0 |
| Turbulence Specification | Intensity and Viscosity Ratio |
| Turbulent Intensity [%] | 0.08 |
|  |  |
| Turbulent Viscosity Ratio | 1e-5 |

Display

Import Ref. Conditions

Copy...

**• In the Airflow section:**

– Press Import Ref. Conditions to import the reference conditions of the case file.

**Note:**

Repeat the steps above for pressure-far-field-4.

<!-- page: 125 -->

**Setup → Boundary Conditions → Walls → zone2000**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p125_128.jpg)

**• In the Airflow section:**

– Retain the default selection of Temperature for Thermal Conditions.

– Press on Temp. Adiabatic+10 to ensure a temperature value (adiabatic temperature + 10 degrees) is imposed on the wall.

– Repeat the steps above for zone2001 through zone2004.

**38. Save your case.**

Project → Simulation → Save Case

39. Once your case has been saved, close your simulation.

Project → Simulation → Close Simulation

A Information dialog will open asking if you would like to save the case before closing the solver. Press Yes to proceed.

<!-- page: 126 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p126_129.jpg)

40. While in the same project, select and import the grid.cas input grid once again.

Project → Simulation → Import Case

A New Simulation window will appear. Enter the Name of the New Simulation as clean_grid, and check to enable Load in Solver. Click OK.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p126_130.jpg)

A new simulation folder will be created in the Project View and the grid.cas file will be imported.

41. Set the Airflow properties for the simulation.

Setup → Airflow

<!-- page: 127 -->

| Airflow |  |
|---|---|
| General |  |
| Airflow Solver | Fluent |
| ⑦Reference Conditions |  |
| Characteristic Length [m] | 0.5334 |
| Speed [m/s] | 128 |
| Temperature [K] | 258 |
| Pressure [Pa] | 69691 |
| Mach Number | 0.3975 |
| Reynolds Number | 3.914e+6 |
| Total Temperature [K] | 266.154 |
| ©Direction |  |
| Vector Mode | Angle of attack |
| Lift Direction | Y+ |
| Drag Direction | X+ |
| AoA [deg.] | 4 |
| Yaw [deg.] | 0 |
| Velocity Magnitude [m/s] | 128 |

• In the General section:

– Retain the default selection of Fluent for Airflow Solver.

• In the Reference Conditions section, retain the following settings:

– 0.5334 for Characteristic Length [m].

– 128 for Speed [m/s].

– 258 for Temperature [K].

– 69691 for Pressure [Pa].

• In the Direction section, retain the following settings:

– Angle of attack for Vector Mode.

– Y+ for Lift Direction.

– X+ for Drag Direction.

– 4 for AoA [deg.].

<!-- page: 128 -->

– 0 for Yaw [deg.].

– 128 for Vector Magnitude [m/s].

42. Set the Boundary Conditions for your simulation.

**Setup → Boundary Conditions → Inlets → pressure-far-field-11**

| pressure-far-field-11 |  |
|---|---|
| Name | pressure-far-field-11 |
| Type | pressure-far-field |
| ©Particles |  |
| From Ref. Conditions | V |
| Droplet Velocity Vector |  |
| ©Airflow |  |
| Conditions | Edit |
| Temperature [K] | 258 |
| Pressure [Pa] | 69691 |
| Velocity Mode | Mach 4 |
| Speed [m/s] | 128 |
| Mach Number | 0.397516 |
| Direction | Vector components 4 |
| Flow Direction X | 0.997564 |
| Flow Direction Y | 0.0697565 |
| Flow Direction Z | 0 |
| Turbulence Specification | Intensity and Viscosity Ratio |
| Turbulent Intensity [%] | 0.08 |
| Turbulent Viscosity Ratio | 1e-5 |

Display

Import Ref. Conditions

Copy...

• In the Airflow section:

<!-- page: 129 -->

– Press Import Ref. Conditions to import the reference conditions of the case file.

**Note:**

Repeat the steps above for pressure-far-field-4.

**Setup → Boundary Conditions → Walls → zone2000**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p129_131.jpg)

**• In the Airflow section:**

– Retain the default selection of Temperature for Thermal Conditions.

– Press on Temp. Adiabatic+10 to ensure a temperature value (adiabatic temperature + 10 degrees) is imposed on the wall.

– Repeat the steps above for zone2001 through zone2004.

**43. Save your case.**

H Project → Simulation → Save Case

44. Close Fluent Icing.

HoOH File → Exit

A dialog will open asking you to save the clean_grid simulation case, press Yes to proceed.

<!-- page: 130 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p130_132.jpg)

Save the case? Simulation: clean_grid

Yes

No

45. Reopen Fluent Icing, by selecting Icing, keeping Solver Processes at 4 and pressing Start.

46. Open your Run_Sequence_Tutorial_Iced_Grid project.

Project Library → Run_Sequence_Tutorial_Iced_Grid Open

47. Load your clean_grid project.

Project View → clean_grid Load in Solver

48. Open the perf_degradation.csv file found within fluent_icing_run_sequence.zip. You will notice a range of angles of attack. The goal of this .csv file is to run a sweep across various angles of attack using the imported grids and looking at the final performance degradation of the contaminated wing.

Two simulation are included in the angle of attack sweep, the clean_grid and iced_grid simulation. Each consists of six sweeps, using specific keywords found within Fluent Icing's Properties panels.

|  | A | B | C | D | E | F | G | H | I | J | K | L |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
|  |  |  | keywords |  |  |  |  |  |  |  | Inlets | Inlets |
| 2 | simulation | run | solver | Speed V | ector Mode | Lift Direction | Drag Direction | AoA | Yaw V | elocity Magnitude | Direction | Alpha (X-Y |
| 3 | clean_grid | clean_AoA_m2deg | flow | 128 &qu | ot;Angle of attack" | "Y+" | "X+" | -2 | 0 | 128 &qu | ot;Vector Angle" |  |
| 4 | clean_gridc | lean_AoA_0deg | flow | 128 &qu | ot;Angle of attack" | "Y+" | "X+" | 0 | 0 | 128 &qu | ot;Vector Angle" |  |
| 5 | clean_grid | clean_AoA_2deg | flow | 128 &qu | ot;Angle of attack" | "Y+" | "X+" | 2 | 0 | 128 &qu | ot;Vector Angle" |  |
| 6 | clean_grid | clean_AoA_4deg | flow | 128 &qu | ot;Angle of attack" | "Y+" | "X+" | 4 | 0 | 128 &qu | ot;Vector Angle" |  |
| 7 | clean_grid | clean_AoA_6deg | flow | 128 &qu | ot;Angle of attack"&q | uot;Y+" | "X+" | 6 | 0 | 128 &qu | ot;Vector Angle" |  |
| 8 | clean_grid | clean_AoA_8deg | flow | 128 &q | uot;Angle of attack"&q | uot;Y+" | "X+" | 8 |  | 128 &qu | ot;Vector Angle" |  |
| 9 | iced_grid | iced_AoA_m2deg_ice | flow | 128 &quo | t;Angle of attack" " | ;Y+" | "x+" | -2 | 0 | 128 &qu | ot;Vector Angle" |  |
| 10 | iced_grid | iced_AoA_0deg_ice | 1flow | 128 &quo | t;Angle of attack" " | ;Y+" | "X+" | 0 | 0 | 128 &qu | ot;Vector Angle" |  |
| 11 | iced_grid | iced_AoA_2deg_ice | flow | 128 &quo | t;Angle of attack" " | ;Y+" | "X+" | 2 | 0 | 128 &qu | ot;Vector Angle" |  |
| 12 | iced_grid | iced_AoA_4deg_ice | flow | 128 &quo | t;Angle of attack" " | ;Y+" | "x+" | 4 | 0 | 128 &qu | ot;Vector Angle" |  |
| 13 | iced_grid | iced_AoA_6deg_ice | flow | 128 &qu | ot;Angle of attack"&q | uot;y+" | "X+" | 6 0 | 128 &qu | ot;Vector Angle" |  |  |
| 14 | iced_grid | iced_AoA_8deg_ice | flow | 128 &qu | ot;Angle of attack" | "Y+" | "X+" | 8 0 | 128 &qu | ot;Vector Angle" |  |  |

Review the various keywords and column titles. When ready, save this spreadsheet to your Run_Sequence_Tutorial_Iced_Grid.cffdb project folder.

49. Launch the run sequence.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p130_133.jpg)

File → Read Run Sequence...

<!-- page: 131 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p131_134.jpg)

Select the perf_degradation.csv file from the Select File dialog. Press OK.

A dialog will open advising you Fluent Icing will now execute 12 runs in sequence. Press OK to proceed.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p131_135.jpg)

50. Once the computation is complete, the solution files will be written inside the Project View.

<!-- page: 132 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p132_136.jpg)

#### 1.1.9.3.3. Post-processing

1. You can verify the convergence of each Airflow run. You will notice that the iced grid related to angles of attack 4, 6 and 8 have not converged well.

<!-- page: 133 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p133_137.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p133_138.jpg)

<!-- page: 134 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p134_139.jpg)

You can rerun them using the following new settings:

**Solution → Airflow**

• In the Time Integration section:

– 3000 for Number of Iterations.

– 5 for Courant Number.

**File → Read Run Sequence...**

Use the same perf_degradation.csv file to rerun this sequence.

2. Fluent Icing will detect that some runs already exist, click Configure... and select iced_AoA_4deg, iced_AoA_6deg and iced_AoA_8deg to be the only ones to rerun.

<!-- page: 135 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p135_140.jpg)

Press OK to proceed.

3. Once the simulation has ended, you can extract lift coefficient from each simulation by selecting the Airflow solution of each run and selecting the Curve drop-down and extract the value at 1000 iterations.

<!-- page: 136 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p136_141.jpg)

**Note:**

Repeat the steps above for the other Airflow solutions found under iced_grid and clean_grid. Use the lift_vs_aoa.xlsx file found within fluent_icing_run_sequence.zip to plot your results.

<!-- page: 137 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p137_142.jpg)

#### 1.1.9.4. Summary

This tutorial demonstrated how to use Fluent Icing's Run Sequence feature to allow you to find out the most critical icing condition, generate an ice shape in that condition and compare the wing performance degradation due to ice at different angles of attack. The Run Sequence can be used for different usages. It is able to modify any settings in the Outline View hence why parametric studies can be performed for every property in Fluent Icing.

### 1.2. Droplet Impingement Using Fluent Icing

The following sections of this tutorial are:

1.2.1. Droplet Impingement on a Complete Aircraft

1.2.2. Splashing and Bouncing by Post-processing on a NACA23012 Airfoil

1.2.3. Splashing and Bouncing with Reinjection on a Three-Element Airfoil

#### 1.2.1. Droplet Impingement on a Complete Aircraft

This tutorial is divided into the following sections:

1.2.1.1. Introduction

1.2.1.2. Problem Description

<!-- page: 138 -->

#### 1.2.1.3. Setup and Solution

1.2.1.4. Summary

#### 1.2.1.1. Introduction

The objective of this tutorial is to simulate 3D droplet impingement on a realistic airplane configuration using Fluent Icing. Next you will cover the SLD (supercooled large droplets) regime where the large droplets can break-up, splash, and bounce based on their size and impact velocity, changing the collection efficiency distribution.

This tutorial demonstrates the droplet impingement computation over the DLR-F6 aircraft (wing/body) geometry. There is no yaw angle and the grid only contains one side of the symmetry plane. The grid is unstructured, composed of 4.8 million cells approximately.

This tutorial is written with the assumption that you have completed the introductory tutorials found in this manual and that you are familiar with the Ansys Fluent Outline View and Ribbon structure, see The Outline View and The Ribbon for more details. Some steps in the setup and solution procedure will not be shown explicitly.

#### 1.2.1.2. Problem Description

The aircraft considered is the DLR-F6 which is a wing-body configuration. The flight condition used in this tutorial represents example of an in-flight icing condition. The problem considers the droplet impingement simulation over the aircraft’s wall boundaries. The grid is unstructured, composed of 4.8 million cells approximately. This mesh is very coarse, and therefore should be used for demonstration purposes only. The limits of the computational domain are defined by a hemispherical boundary defined as a pressure-far-field boundary type, and a flat circular boundary defined as a symmetry plane in the Z-direction.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.47%20DLR-F6%20Mesh.jpg)

Figure 1.47: DLR-F6 Mesh

#### 1.2.1.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

<!-- page: 139 -->

1.2.1.3.1. Preparation

1.2.1.3.2. Setup

1.2.1.3.3. Solution

#### 1.2.1.3.1. Preparation

To prepare for running this tutorial:

1. Download the fluent_icing_droplet_impingement.zip file .

2. Unzip fluent_icing_droplet_impingement.zip to your working directory.

3. The file, DLR.cas.h5, can be found in the folder.

4. Use the Fluent Launcher to start Ansys Fluent.

5. In the Fluent Launcher, set the Capability Level to Enterprise, then select Icing.

6. Set Solver Processes between 4 and 16.

7. Click Start.

Alternatively, Fluent Icing can be opened using the icing (on Linux) or icing.bat (on Windows) file inside the fluent/bin/ folder.

8. Uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

Project → Workspaces → Options

Use Custom Solver Launch Settings

#### 1.2.1.3.2. Setup

1. Create a new project file.

File → New...

2. Enter Droplet_Impingement_Complete_Aircraft as the Project file name within the Select File dialog.

<!-- page: 140 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p140_144.jpg)

3. Select and import the DLR.cas.h5 input grid.

Project → Simulation → Import Case

A New Simulation window will appear. Enter the Name of the New Simulation as DLR, and check to enable Load in Solver. Click OK.

New Simulation

2 ×

Name of the New Simulation

DLR

Load in Solver

Use Custom Solver Launch Settings

OK

Cancel

A new simulation folder will be created in the Project View, and the DLR.cas.h5 file will be imported.

<!-- page: 141 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p141_145.jpg)

4. After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under DLR (loaded).

<!-- page: 142 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p142_146.jpg)

5. The mesh is now displayed in the Graphics window to the right.

<!-- page: 143 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.49%20DLR%20Mesh%20Display.jpg)

Figure 1.49: DLR Mesh Display

**6. Define the Simulation Type.**

**Setup**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p143_148.jpg)

Enable Airflow and Particles and disable Ice under Simulation Type.

7. Set the Airflow properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p143_149.jpg)

Setup → Airflow

<!-- page: 144 -->

| < Airflow |  |
|---|---|
| General |  |
| Airflow Solver | Fluent |
| Reference Conditions |  |
| Characteristic Length [m] | 5.54 |
| Speed [m/s] | 241.625 |
| Temperature [K] | 258.46 |
| Pressure [Pa] | 57173.2 |
| Mach Number | 0.7497 |
| Reynolds Number | 6.275e+7 |
| Total Temperature [K] | 287.515 |
| ©Direction |  |
| Vector Mode | Cartesian compone |
| X Velocity [m/s] | 241.625 |
| Y Velocity [m/s] | 0 |
| Z Velocity [m/s] | 0 |

• In the General section, retain the following setting:

– Fluent for Airflow Solver.

• In the Reference Conditions section, retain the following settings:

– 5.54 for Characteristic Length [m].

– 241.625 for Speed [m/s].

– 258.46 for Temperature [K].

– 57173.2 for Pressure [Pa].

• In the Direction section, retain the following settings:

– Cartesian components for Vector Mode.

– 241.625 for X Velocity [m/s].

– 0 for Y Velocity [m/s].

– 0 for Z Velocity [m/s].

8. Set the Solution properties of the simulation.

Solution → Airflow

<!-- page: 145 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p145_150.jpg)

• In the Time Integration section, retain the following setting:

– 200 for Number of Iterations.

– Case settings for Method.

• In the Initialization section, retain the following setting:

– Case settings for Method.

• In the Post-processing Output section, retain the following setting:

– Disabled for Write Post-processing Files.

9. Launch the simulation.

Solution → Airflow → Calculate

A New run window will appear. Set the Name of the new run to airflow.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p145_151.jpg)

OK

Cancel

Once the computation is complete, the Airflow solution file will be written inside the new run directory, dlr/airflow.

10. Set the Particles properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p145_152.jpg)

Setup → Particles

<!-- page: 146 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p146_153.jpg)

Particle Thermal Equation

Particle Reinjection

Enable Droplets under Type.

11. Set the Droplets properties of the simulation.

**Setup → Particles → Droplets**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p146_154.jpg)

• In the Droplet Conditions section, retain the following settings:

– 0.001 for LWC [kg/m3].

– 80 for Droplet Diameter [microns].

– 1000 for Water Density [kg/m3].

– Disable SLD.

– Disabled for Appendix Conditions.

• In the Particles Distribution section, retain the following setting:

<!-- page: 147 -->

– Monodispersed for Particles Distribution.

• In the Model section, retain the following setting:

– Water for Droplet Drag Model.

12. Set the Boundary Conditions of the simulation.

Setup → Boundary Conditions → Inlets → pressure-far-field-4

The inlet boundary condition, pressure-far-field-4, is based on the initial droplet velocity and reference liquid water content which are both defined by enabling From Ref. Conditions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p147_155.jpg)

13. Set the Solution properties of the simulation.

Solution → Particles

<!-- page: 148 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p148_156.jpg)

Solution Type

Calculate

• In the Run Settings section, retain the following setting:

– 120 for Number of Iterations.

• In the Solver section, retain the following settings:

– 20 for CFL.

– 1e-5 for Artificial Viscosity Coef.

– 1e-8 for Residual Cut-Off.

– 1e-10 for Change in Total Beta.

• In the Initialization section, retain the following settings:

– The Velocity settings will be set to From Airflow conditions. The settings imported under the Airflow panel will be used.

– Disable Dry Initialization.

• In the Monitors section, retain the following settings:

<!-- page: 149 -->

– Enable Total Beta.

– Enable Change in Total Beta.

– Disable Mass Deficit.

14. Launch the simulation.

**Solution → Particles → Calculate**

A New run window will appear. Set the Name of the new run to particles.

particles

Name of the new run

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p149_157.jpg)

Once the computation is complete, the Particles solution file will be written inside the new run directory, dlr/particles.

#### 1.2.1.3.3. Solution

1. In this example, Fluent Icing will calculate for 120 iterations. Once the simulation finishes, you can view the collection efficiency distribution on the DLR-F6 aircraft.

Results → Quick-View → Contour → Collection Efficiency (Walls)

<!-- page: 150 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p150_158.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.50%20DLR-F6%20Collection%20Efficiency%20Contours.jpg)

Figure 1.50: DLR-F6 Collection Efficiency Contours

**2. You can also use Viewmerical to view the collection efficiency plot.**

Results → Quick-View → Contour → View With Viewmerical

<!-- page: 151 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.51%20Collection%20Efficiency%20Plots%20on%20the%20Wing%20Using%20Viewmeri.jpg)

Figure 1.51: Collection Efficiency Plots on the Wing Using Viewmerical: Root(Z=4m), Middle(Z=15m), Tip( Z=22.5m)

The peak in the collection efficiency increases towards the tip of the wing, due to the decrease in the thickness of the leading edge as the wing gets tapered. As mentioned in Langmuir-D Distribution (p. 28), the droplets of same size are pushed away more by thicker sections of the aircraft, while thinner sections receive more of the same size droplets.

#### 1.2.1.4. Summary

This tutorial demonstrated the droplet impingement computation over a complete aircraft geometry with no yaw angle and using symmetry allowed on only half of the aircraft to be modeled.

#### 1.2.2. Splashing and Bouncing by Post-processing on a NACA23012 Airfoil

This tutorial is divided into the following sections:

1.2.2.1. Introduction

1.2.2.2. Problem Description

1.2.2.3. Setup and Solution

1.2.2.4. Summary

#### 1.2.2.1. Introduction

This tutorial illustrates how to compute droplet impingement over a NACA23012 airfoil using the splashing and bouncing by post-processing model developed for Supercooled Large Droplets (SLD).

#### 1.2.2.2. Problem Description

When the supercooled droplets are larger than 40 microns, they start to exhibit complex phenomena. They deform and break up into smaller droplets as they get close to aircraft surfaces, splash into smaller droplets upon impact that can be lost from the collection efficiency, and bounce off the

<!-- page: 152 -->

surface if the local impingement angle is too shallow. To properly calculate collection efficiency for SLD, these phenomena should be accounted for.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p152_161.jpg)

#### 1.2.2.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

1.2.2.3.1. Preparation

1.2.2.3.2. Setup

1.2.2.3.3. Solution

#### 1.2.2.3.1. Preparation

To prepare for running this tutorial:

1. Download the fluent_icing_droplet_impingement.zip file .

2. Unzip fluent_icing_droplet_impingement.zip to your working directory.

3. The files, naca23012.cas.h5 and naca23012.dat.h5, can be found in the folder.

4. Use the Fluent Launcher to start Ansys Fluent.

5. In the Fluent Launcher, set the Capability Level to Enterprise, then select Icing.

6. Set Solver Processes between 4 and 16.

7. Click Start.

Alternatively, Fluent Icing can be opened using the icing (on Linux) or icing.bat (on Windows) file inside the fluent/bin/ folder.

8. Uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

<!-- page: 153 -->

**Project → Workspaces → Options**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p153_162.jpg)

#### 1.2.2.3.2. Setup

1. Create a new project file.

File → New Project...

2. Enter Splashing_Bouncing_Postprocessing_NACA23012 as the Project file name within the Select File dialog.

3. Select and import the naca23012.cas.h5 input grid.

Project → Simulation → Import Case

A New Simulation window will appear. Enter the Name of the New Simulation as naca23012,and check to enable Load in Solver and Import Airflow Solution (.dat). Click OK.

New Simulation

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p153_163.jpg)

✓Load in Solver

✓Import Airflow Solution (.dat)

Use Custom Solver Launch Settings

OK

Cancel

A new simulation folder will be created in the Project View, and the naca23012.cas.h5 file will be imported.

<!-- page: 154 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.52%20Fluent%20Icing%20Workspace.jpg)

Figure 1.52: Fluent Icing Workspace

4. After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under naca23012 (loaded).

<!-- page: 155 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p155_165.jpg)

5. The mesh is now displayed in the Graphics window to the right.

<!-- page: 156 -->

Setup

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.53%20NACA23012%20Mesh%20Display.jpg)

Figure 1.53: NACA23012 Mesh Display

**6. Define the Simulation Type.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p156_167.jpg)

Enable Airflow and Particles and disable Ice under Simulation Type.

7. Set the Airflow properties of the simulation.

<!-- page: 157 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p157_168.jpg)

**Setup → Airflow**

**Note:**

In this tutorial, all airflow properties are automatically imported when loading the provided Fluent airflow solution input files, naca23012.cas.h5 and naca23012.dat.h5.

| < Airflow |  |
|---|---|
| General |  |
| Airflow Solver | Fluent |
| ΘReference Conditions |  |
| Characteristic Length [m] | 0.9144 |
| Speed [m/s] | 78.2315 |
| Temperature [K] | 299 |
| Pressure [Pa] | 101325 |
| Mach Number | 0.2257 |
| Reynolds Number | 4.583e+6 |
| Total Temperature [K] | 302.046 |
| Direction |  |
| Vector Mode | Cartesian components |
| X Velocity [m/s] | 78.2315 |
| Y Velocity [m/s] | 0 |
| Z Velocity [m/s] | 0 |

8. Set the Particles properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p157_169.jpg)

Setup → Particles

<!-- page: 158 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p158_170.jpg)

Enable Droplets under Type.

9. Set the Droplets properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p158_171.jpg)

Setup → Particles → Droplets

• In the Droplet Conditions section, retain the following settings:

– 0.0005 for LWC [kg/m3].

– 111.106 for Droplet Diameter [microns].

– 1000 for Water Density [kg/m3].

<!-- page: 159 -->

– Enable SLD.

– Disabled for Appendix Conditions.

• In the Particles Distribution section, retain the following setting:

– Monodispersed for Particles Distribution.

• In the Model section, retain the following settings:

– Water for Droplet Drag Model.

– None for Break-Up Model.

– By post-processing for Splashing and Bouncing.

– Mundo for Splashing Model.

– Disabled for Terminal Velocity.

**10. Set the Boundary Conditions of the simulation.**

**Setup → Boundary Conditions → Inlets → pressure-far-field-4**

The inlet boundary condition, pressure-far-field-4, is based on the initial droplet velocity and reference liquid water content which are both defined by enabling From Ref. Conditions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p159_172.jpg)

**11. Set the Solution properties of the simulation.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p159_173.jpg)

**Solution → Particles**

<!-- page: 160 -->

**Particles**

**Run Settings**

Number of Iterations

300

**©Solver**

CFL

Artificial Viscosity Coef.

20

Residual Cut-Off

Change in Total Beta

**©Initialization**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p160_174.jpg)

Velocity

Dry Initialization

**©Monitors**

Total Beta

√

Change in Total Beta

√

Mass Deficit

**©Input**

Solution Type

• In the Run Settings section, retain the following setting:

– 300 for Number of Iterations.

• In the Solver section, retain the following settings:

– 20 for CFL.

– 1e-5 for Artificial Viscosity Coef.

– 1e-8 for Residual Cut-Off.

– 1e-10 for Change in Total Beta.

• In the Initialization section, retain the following settings:

– The Velocity settings will be set to From Airflow conditions. The settings imported under the Airflow panel will be used.

– Disable Dry Initialization.

• In the Monitors section, retain the following settings:

– Enable Total Beta.

– Enable Change in Total Beta.

<!-- page: 161 -->

– Disable Mass Deficit.

**12. Launch the simulation.**

**Solution → Particles → Calculate**

A New run window will appear. Set the Name of the new run to particles-splashingand-bouncing-on.

New run

Name of the new run

particles-splashing-and-bouncing-on

OK

Cancel

Once the computation is complete, the Particles solution file will be written inside the new run directory particles-splashing-and-bouncing-on/Droplets.

#### 1.2.2.3.3. Solution

1. In this example, Fluent Icing will calculate for 300 iterations. Once the simulation finishes, you can view the collection efficiency distribution on the NACA23012.

一 Results → Quick-View → Contour → Collection Efficiency (Walls)

<!-- page: 162 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p162_175.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.54%20NACA23012%20Collection%20Efficiency%20Contours.jpg)

Figure 1.54: NACA23012 Collection Efficiency Contours

**2. You can also use Viewmerical to view the collection efficiency plot.**

**Results → Quick-View → Contour → View With Viewmerical**

• In the Data section:

– Set Data to Collection efficiency-Droplet.

• In the Query section:

– Set 2D Plot to Enabled.

<!-- page: 163 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p163_177.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p163_178.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p163_179.jpg)

– Set Target to Walls.

– Set Cutting plane to Z.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.55%20SLD%20Clipping%20Effect%20of%20Splashing%20·Red·%20And%20Bouncing%20·B.jpg)

Figure 1.55: SLD Clipping Effect of Splashing (Red) And Bouncing (Blue) On the Collection Efficiency

The graph above shows the difference in collection efficiency when splashing and bouncing are enabled by post processing. Splashing effects remove some collection at the stagnation point while bouncing removes collection past a certain chord-wise limit on the upper and lower surfaces.

**Note:**

To obtain the curve without splashing and bouncing, a separate particles run should be performed by changing Splashing and Bouncing to None.

Setup → Particles → Droplets

Project View

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p163_181.jpg)

Name

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p163_182.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p163_183.jpg)

naca23012 (loaded)

naca23012.cas.h5

naca23012.dat.h5

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p163_184.jpg)

particles-splashing-and-bouncing-on

Droplets

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p163_185.jpg)

particles-splashing-and-bouncing-off (current)

Droplets

<!-- page: 164 -->

#### 1.2.2.4. Summary

This tutorial demonstrated how to compute droplet impingement over a NACA23012 airfoil using the splashing and bouncing by post-processing model developed for Supercooled Large Droplets (SLD).

#### 1.2.3. Splashing and Bouncing with Reinjection on a Three-Element Airfoil

This tutorial is divided into the following sections:

1.2.3.1. Introduction

1.2.3.2. Problem Description

1.2.3.3. Setup and Solution

1.2.3.4. Summary

#### 1.2.3.1. Introduction

This tutorial illustrates how to compute droplet primary impingement and re-impingement over the different components of a three-element airfoil using the splashing and bouncing model with external reinjection developed for Supercooled Large Droplets (SLD).

#### 1.2.3.2. Problem Description

When supercooled droplets reach a size of 40 microns, they begin to display complicated behaviors. As they approach aircraft surfaces, they distort and break up into smaller droplets, splash into smaller droplets upon impact, which can reduce collecting efficiency, and bounce off the surface if the local impingement angle is too shallow. Small ejecta from splashing are reinjected into the airflow and can hit the surface again, enhancing collecting efficiency at this new site. A slat element (on the left), a main wing (in the middle), and a flap element (on the right) make up the three-element airfoil. Large droplets will strike the slat element, while the main and flap components will gather more droplets from the reinjection.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p164_186.jpg)

#### 1.2.3.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

#### 1.2.3.3.1. Preparation

<!-- page: 165 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p165_187.jpg)

1.2.3.3.2. Setup

1.2.3.3.3. Solution

#### 1.2.3.3.1. Preparation

To prepare for running this tutorial:

1. Download the fluent_icing_droplet_reinjection.zip file .

2. Unzip fluent_icing_droplet_reinjection.zip to your working directory.

3. The files, 3element_airfoil_2.cas.h5, 3element_airfoil_2.dat.h5 and distri.csv can be found in the folder.

4. Use the Fluent Launcher to start Ansys Fluent.

5. In the Fluent Launcher, set the Capability Level to Enterprise, then select Icing.

6. Set Solver Processes between 4 and 16.

7. Click Start.

Alternatively, Fluent Icing can be opened using the icing (on Linux) or icing.bat (on Windows) file inside the fluent/bin/ folder.

8. Uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

Project → Workspaces → Options

Workspaces

Options

Use Custom Solver Launch Settings

Show Solution Workspace on Launch Enable Solution Workspace Graphics

#### 1.2.3.3.2. Setup

1. Create a new project file.

File → New Project...

2. Enter Reinjection_Three_Element_Airfoil as the Project file name within the Select File dialog.

<!-- page: 166 -->

3. Select and import the 3element_airfoil_2.cas.h5 input grid.

0100 Project → Simulation → Import Case

A New Simulation window will appear. Enter the Name of the New Simulation as 3element_airfoil_2,and check to enable Load in Solver and Import Airflow Solution (.dat). Click OK.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p166_188.jpg)

A dialog will open asking you to set the operating pressure to 0 Pa. Press No to not accept this change.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p166_189.jpg)

A new simulation folder will be created in the Project View, and the 3element_airfoil_2.cas.h5 file will be imported.

<!-- page: 167 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.56%20Fluent%20Icing%20Workspace.jpg)

Figure 1.56: Fluent Icing Workspace

4. After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under naca23012 (loaded).

<!-- page: 168 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p168_191.jpg)

5. The mesh is now displayed in the Graphics window to the right.

<!-- page: 169 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.57%20Three-Element%20Airfoil%20Mesh%20Display.jpg)

Figure 1.57: Three-Element Airfoil Mesh Display

**6. Define the Simulation Type.**

Setup

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p169_193.jpg)

Enable Airflow and Particles and disable Ice under Simulation Type.

7. Set the Airflow properties of the simulation.

<!-- page: 170 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p170_194.jpg)

**Setup → Airflow**

**Note:**

In this tutorial, all airflow properties are automatically imported when loading the provided Fluent airflow solution input files, 3element_airfoil_2.cas.h5 and 3element_airfoil_2.dat.h5.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p170_195.jpg)

8. Set the Particles properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p170_196.jpg)

Setup → Particles

<!-- page: 171 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p171_197.jpg)

**Particles**

**©Type**

Vapor

**©Model**

Particle Thermal Equation

Particle Reinjection

Enable Droplets under Type.

9. Set the Droplets properties of the simulation.

**Setup → Particles → Droplets**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p171_198.jpg)

• In the Droplet Conditions section, retain the following settings:

– 0.001 for LWC [kg/m3].

– 20 for Droplet Diameter [microns].

– 1000 for Water Density [kg/m3].

– Disable SLD.

– Disabled for Appendix Conditions.

• In the Particles Distribution section, retain the following setting:

<!-- page: 172 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p172_199.jpg)

**– Custom for Particles Distribution.**

Beside Custom, click View followed by Import and import the distri.csv file.

• In the Model section, retain the following setting:

– Water for Droplet Drag Model.

10. Set the Boundary Conditions of the simulation.

Setup → Boundary Conditions → Inlets → pressure-far-field-4

The inlet boundary condition, pressure-far-field-4, is based on the initial droplet velocity and reference liquid water content which are both defined by enabling From Ref. Conditions.

<!-- page: 173 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p173_200.jpg)

**11. Set the Solution properties of the simulation.**

**Solution → Particles**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p173_201.jpg)

<!-- page: 174 -->

• In the Run Settings section, retain the following setting:

– 200 for Number of Iterations.

• In the Solver section, retain the following settings:

– 20 for CFL.

– 1e-5 for Artificial Viscosity Coef.

– 1e-8 for Residual Cut-Off.

– 1e-10 for Change in Total Beta.

• In the Initialization section, retain the following settings:

– The Velocity settings will be set to From Airflow conditions. The settings imported under the Airflow panel will be used.

– Disable Dry Initialization.

• In the Output section, retain the following settings:

– Restart from Previous Diameter for Distribution Restart Mode.

– Enable Save Distribution Solutions.

• In the Monitors section, retain the following settings:

– Enable Total Beta.

– Enable Change in Total Beta.

– Disable Mass Deficit.

**12. Launch the simulation.**

Solution → Particles → Calculate

A New run window will appear. Set the Name of the new run to droplets-no-sld.

New run

Name of the new run

droplets-no-sld

OK

Cancel

<!-- page: 175 -->

Once the computation is complete, the Particles solution file will be written inside the new run directory droplets-no-sld/Droplets and the Project View will be updated.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p175_202.jpg)

**13. Go back to the Particles panel.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p175_203.jpg)

Setup → Particles

<!-- page: 176 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p176_204.jpg)

| Particles |  |
|---|---|
| ©Type |  |
| Droplets | V |
| Crystals |  |
| Vapor |  |
| ©Model |  |
| Particle Thermal Equation |  |
| Particle Reinjection |  |
| Number of subdivisions | 5 |
| Maximum reinjection loops | 2 |

• In the Model section, retain the following settings:

– Enable Particle Reinjection.

– 5 for Number of subdivisions.

– 2 Maximum reinjection loops.

14. Update the Droplets properties of the simulation.

**Solution → Particles → Droplets**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p176_205.jpg)

<!-- page: 177 -->

• In the Model section, retain the following setting:

– Wright for Splashing Model.

15. Set the Boundary Conditions of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p177_206.jpg)

Setup → Boundary Conditions → Inlets → wall-5

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p177_207.jpg)

• In the Particles section, retain the following setting:

– Enable Reinjection.

Note:

Repeat this step for all walls (wall-6 through wall-15).

16. Update the Solution properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p177_208.jpg)

Solution → Particles

<!-- page: 178 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p178_209.jpg)

• In the Run Settings section, retain the following setting:

– 200 for Number of Iterations.

– 100 for Reinj. Number of Iterations.

**17. Launch the simulation.**

Solution → Particles → Calculate

A New run window will appear. Set the Name of the new run to droplets-reinjection.

<!-- page: 179 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p179_210.jpg)

Once the computation is complete, the Particles solution file will be written inside the new run directory droplets-reinjection/Droplets and the Project View will be updated with both Primary-Droplets and Droplets files.

<!-- page: 180 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p180_211.jpg)

#### 1.2.3.3.3. Solution

1. Compare the results of both combined solutions using Viewmerical.

<!-- page: 181 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p181_212.jpg)

droplets-reinjection (current) d-01-241.4 + d-02-196.3 + d-03-157.8 + d-04-126.7 d-05-98.2中 d-06-69.2 d-07-43.8 + d-08-31.8 d-09-21.8 d-10-10.9 Droplets

Right-click both Droplets file and select Project View → 3element_airfoil_2 → Droplets View Results With... → Viewmerical

Pick the two imported objects in Viewmerical's Objects panel and choose Horizontal-Left under Split screen.

<!-- page: 182 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p182_213.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p182_214.jpg)

In the Data panel, select Droplet LWC (kg/m^3) for Data, Spectrum 2 - 64 for Color range. Click on the Shared icon and change the maximum value to 0.0025 kg/m3.

<!-- page: 183 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p183_215.jpg)

The image above shows the difference in LWC caused by considering (right) or without considering (left) droplet reinjection based on Wright's splashing model. When reinjection is considered, the droplet concentration on the pressure side of the flap element and the main wing increases.

2. In the Objects section, enable only the wall boundary conditions corresponding to the slat element (BC_2009, BC_2014) and keep both solutions selected.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p183_216.jpg)

3. Plot the collection efficiency by by heading to the Data panel and selecting Collection efficiency-Droplet. In the Query panel, set 2D Plot to Enabled, Target to Walls, Cutting plane to Z and Distance in the drop-down list for the abscissa.

<!-- page: 184 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p184_217.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p184_218.jpg)

Adjust the color of the curves under Curve Settings (green for the full primary collection case and black for the reinjection case):

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p184_219.jpg)

Repeat the same for the flap (BC_2006, BC_2007, BC_2008, BC_2013, ).

<!-- page: 185 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p185_220.jpg)

You can examine the outcomes on the slat, main, and flap elements from top to bottom. It emphasizes the differences between collecting all of the SLD at the wall and using a splashing model with reinjection. We can discern a peak displaying the mass collected after reinjection, especially on the major wing.

#### 1.2.3.4. Summary

This tutorial illustrated how to compute droplet primary impingement and re-impingement over the different components of a three-element airfoil using the splashing and bouncing model with external reinjection developed for Supercooled Large Droplets (SLD).

### 1.3. Ice Accretion Using Fluent Icing

The following sections of this tutorial are:

1.3.1. Ice Accretion at High Speed

1.3.2. Ice Shedding on an Engine Fan Blade

#### 1.3.1. Ice Accretion at High Speed

This tutorial is divided into the following sections:

1.3.1.1. Introduction

1.3.1.2. Problem Description

1.3.1.3. Setup and Solution

1.3.1.4. Summary

#### 1.3.1.1. Introduction

Icing calculations at high air speeds require special treatment when the total temperature of the flow is very close or above freezing temperature. This condition may arise when the icing temperature is low but the Mach number is in the mid- to transonic range. For these cases, an additional feature called Extended Icing Data (EID) will be used, where Fluent Icing performs additional pre-processing of the flow to improve the icing thermodynamics for this regime.

<!-- page: 186 -->

#### 1.3.1.2. Problem Description

The problem considers the icing computations around a NACA0012 airfoil at an angle of attack of 7° and a free-stream Mach number of 0.5912 at low icing temperature. The ice shapes encountered in this flow regime, typically referred to as beak ice, are usually characterized by well-defined small horns growing at a short distance from the stagnation point on a mostly uncontaminated surface. This is a type of ice shape that is usually observed on the outboard sections of helicopter main rotor blades.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.58%20NACA0012%20Mesh.jpg)

Figure 1.58: NACA0012 Mesh

#### 1.3.1.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

1.3.1.3.1. Preparation

1.3.1.3.2. Setup

1.3.1.3.3. Solution

#### 1.3.1.3.1. Preparation

To prepare for running this tutorial:

1. Download the fluent_icing_ice_accretion.zip file .

2. Unzip fluent_icing_ice_accretion.zip to your working directory.

3. The file, naca0012.cas.h5, can be found in the folder.

4. Use the Fluent Launcher to start Ansys Fluent.

5. In the Fluent Launcher, set the Capability Level to Enterprise, then select Icing.

6. Set Solver Processes between 4 and 16.

7. Click Start.

<!-- page: 187 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p187_222.jpg)

Alternatively, Fluent Icing can be opened using the icing (on Linux) or icing.bat (on Windows) file inside the fluent/bin/ folder.

8. Uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

Project → Workspaces → Options

Workspaces

Options

Use Custom Solver Launch Settings

Show Solution Workspace on Launch Enable Solution Workspace Graphics

#### 1.3.1.3.2. Setup

1. Create a new project file.

File → New...

2. Enter Ice_Accretion_High_Speed as the Project file name within the Select File dialog.

3. Select and import the naca0012.cas.h5 input grid.

Project → Simulation → Import Case

A New Simulation window will appear. Enter the Name of the New Simulation as naca0012, and check to enable Load in Solver. Click OK.

New Simulation

Name of the New Simulation

naca0012

Load in Solver

Use Custom Solver Launch Settings

OK

Cancel

<!-- page: 188 -->

A new simulation folder will be created in the Project View, and the naca0012.cas.h5 file will be imported.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p188_223.jpg)

4. After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under naca0012 (loaded).

<!-- page: 189 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p189_224.jpg)

5. The mesh is now displayed in the Graphics window to the right.

<!-- page: 190 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p190_225.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.60%20NACA0012%20Mesh%20Display.jpg)

Figure 1.60: NACA0012 Mesh Display

6. Define the Simulation Type.

Setup

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p190_227.jpg)

Enable Airflow and Particles and Ice under Simulation Type.

7. Set the Airflow properties of the simulation.

Setup → Airflow

<!-- page: 191 -->

| Airflow |  |
|---|---|
| General |  |
| Airflow Solver | Fluent |
| ΘReference Conditions |  |
| Characteristic Length [m] | 0.1524 |
| Speed [m/s] | 190 |
| Temperature [K] | 257 |
| Pressure [Pa] | 80800 |
| Mach Number | 0.5912 |
| Reynolds Number | 1.938e+6 |
| Total Temperature [K] | 274.966 |
| ©Direction |  |
| Vector Mode | Angle of attack |
| Lift Direction | Y+ |
| Drag Direction | X+ |
| AoA [deg.] | 7 |
| Yaw [deg.] | 0 |
| Velocity Magnitude [m/s] | 190 |

• In the General section, retain the following setting:

– Fluent for Airflow Solver.

• In the Reference Conditions section, retain the following settings:

– 0.1524 for Characteristic Length [m].

– 190 for Speed [m/s].

– 257 for Temperature [K].

– 80800 for Pressure [Pa].

• In the Direction section, retain the following settings:

– Angle of attack for Vector Mode.

– Y+ for Lift Direction.

– X+ for Drag Direction.

– 7 for AoA [deg.].

<!-- page: 192 -->

– 0 for Yaw [deg.].

– 190 for Velocity Magnitude [m/s].

8. Set the Fluent properties of the simulation.

**Setup → Fluent**

| Fluent |  |
|---|---|
| ©Solver |  |
| Type | Pressure-based w |
| ©Models |  |
| Energy |  |
| Turbulence | K-Omega 2-eqn 4 |
| k-omega Model | SST 4 |
| Transition Model | Disabled |
| Viscous Heating | V |
| Turb. Production Limiter | V |
| Turb. Production Kato-Launder |  |
| Materials |  |
| Fluid | Air |
| Density - Option | Ideal gas 4 |
| Cp - Option | Constant 4 |
| Cp [J/kg-K] | 1004.69 |
| Thermal Conductivity - Option | Constant 4 |
| Thermal Conductivity [W/m-K] | 0.0228 |
| Dynamic Viscosity - Option | Constant |
| Dynamic Viscosity [kg/m-s] | 1.6364e-5 |

• In the Solver section, retain the following setting:

– Pressure-based for Type.

• In the Models section, retain the following settings:

– Enable Energy.

– K-Omega 2-eqn for Turbulence.

– SST for k-omega Model.

<!-- page: 193 -->

– Disabled for Transition Model.

– Enable Viscous Heating.

– Enable Turb. Production Limiter.

• In the Materials section, retain the following settings:

– Air for Fluid.

– Ideal gas for Density - Option.

– Constant for Cp - Option.

– 1004.69 for Cp [J/kg-K].

– Constant for Thermal Conductivity - Option.

– 0.0228 for Thermal Conductivity [W/m-K].

– Constant for Dynamic Viscosity - Option.

– 1.6364e-5 for Dynamic Viscosity [kg/m-s].

9. Set the Particles properties of the simulation.

Setup → Particles

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p193_228.jpg)

Enable Droplets under Type.

10. Set the Droplets properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p193_229.jpg)

Setup → Particles → Droplets

<!-- page: 194 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p194_230.jpg)

• In the Droplet Conditions section, retain the following settings: – 0.0002 for LWC [kg/m3].

– 20 for Droplet Diameter [microns].

– 1000 for Water Density [kg/m3].

– Disable SLD.

– Disabled for Appendix Conditions.

• In the Particles Distribution section, retain the following setting:

– Monodispersed for Particles Distribution.

• In the Model section, retain the following setting:

– Water for Droplet Drag Model.

11. Set the Ice properties of the simulation.

Setup → Ice

<!-- page: 195 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p195_231.jpg)

**©Ice Accretion Conditions**

Recovery Factor

Specify Icing Air Temperature

Relative Humidity [%]

**©Model**

Icing Model

Beading

Ice Shedding

**©Ice Properties**

Ice Density Type

Constant Ice Density [kg/m3]

• In the Ice Accretion Conditions section, retain the following settings:

– 0.9 for Recovery Factor.

– Disable Specify Icing Air Temperature.

– 100 for Relative Humidity.

• In the Model section, retain the following settings:

– Glaze for Icing Model.

– Disable Beading.

– Disabled for Ice Shedding.

• In the Ice Properties section, retain the following settings:

– Constant for Ice Density Type.

– 917 for Constant Ice Density [kg/m3].

12. Set the Boundary Conditions of the simulation.

**Setup → Boundary Conditions → Inlets → pressure-far-field-4**

The inlet boundary condition, pressure-far-field-4, is based on the initial droplet velocity and reference liquid water content which are both defined by enabling From Ref. Conditions.

<!-- page: 196 -->

**pressure-far-field-4**

**Particles**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p196_232.jpg)

**©Airflow**

Display

Import Ref. Conditions

Copy...

Press on Import Ref. Conditions to import the reference conditions of the case file. All reference conditions are now imported to your boundary condition.

• In the Particles section, retain the following settings:

– Enable From Ref. Conditions.

– Disable Droplet Velocity Vector.

• In the Airflow section, retain the following settings:

– 257 for Temperature [K].

– 80800 for Pressure [Pa].

– Mach for Velocity Mode.

<!-- page: 197 -->

– 0.591209 for Mach Number.

– Vector components for Direction.

– 0.992546 for Flow Direction X.

– 0.121869 for Flow Direction Y.

– 0 for Flow Direction Z.

– Intensity and Viscosity Ratio for Turbulence Specification.

– 0.08 for Turbulent Intensity [%].

– 1e-5 for Turbulent Viscosity Ratio.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p197_233.jpg)

Setup → Boundary Conditions → Walls → wall-5

• In the Ice section, retain the following setting:

– Enabled for Icing.

• In the Airflow section, retain the following settings:

– Heat Flux for Thermal Conditions.

– 0 for Heat Flux [W/m2].

For the EID calculations, icing walls need to be set as adiabatic walls. Heat transfer coefficients will be extracted later on as part of EID solution.

– High roughness for Icing for Wall Roughness.

<!-- page: 198 -->

– 0.0005 for Roughness Height [m].

– Repeat the steps above for wall-6 and wall-7.

**Setup → Boundary Conditions → Walls → wall-8**

• In the Ice section, retain the following setting:

– Sink for Icing.

**Note:**

Sink boundaries eliminate impingement and runback while also preventing ice formation. In this case, you'll use it to keep runback water from reaching the lower side's trailing edge.

13. Set the Solution properties of the simulation.

**Solution → Airflow**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p198_234.jpg)

• In the Time Integration section, retain the following settings:

– 500 for Number of Iterations.

– Pseudo Time for Method.

– 0.1 for Time Scale Factor.

Note:

Time Scale Factor is a case specific setting and may need to be reduced for stability or increased for computational efficiency.

<!-- page: 199 -->

• In the Initialization section, retain the following setting:

– Hybrid for Method.

• In the Post-processing Output section, retain the following setting:

– Disabled for Write Post-processing Files.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p199_235.jpg)

• In the Run Settings section, retain the following setting:

– 150 for Number of Iterations.

• In the Solver section, retain the following settings:

– 20 for CFL.

– 1e-5 for Artificial Viscosity Coef.

– 1e-8 for Residual Cut-Off.

– 1e-10 for Change in Total Beta.

<!-- page: 200 -->

• In the Initialization section, retain the following settings:

– The Velocity settings will be set to From Airflow conditions. The settings imported under the Airflow panel will be used.

– Disable Dry Initialization.

• In the Monitors section, retain the following settings:

– Enable Total Beta.

– Enable Change in Total Beta.

– Disable Mass Deficit.

Solution → Ice

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p200_236.jpg)

Calculate

Reset

Set-Up Remeshing

• In the Time section, retain the following setting:

– 60 for Total Time of Ice Accretion [s].

– Enable Automatic Time Step.

14. Launch the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p200_237.jpg)

Solution → Airflow → Calculate

A New run window will appear. Set the Name of the new run to flow.

<!-- page: 201 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p201_238.jpg)

Once flow is complete, follow the steps below.

Solution → Particles → Calculate

A New run window will appear. Set the Name of the new run to particles.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p201_239.jpg)

Once particles is complete, follow the steps below.

Solution → Ice → Calculate

A New run window will appear. Set the Name of the new run to ice.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p201_240.jpg)

Once the computation is complete, the solution files will be written inside the new run directory:

• naca0012

– flow

<!-- page: 202 -->

**– particles**

– ice

#### 1.3.1.3.3. Solution

1. In this example, Fluent Icing will calculate the airflow, particles and ice simulation. Once the simulation finishes, you can view the liquid water content on the NACA0012 airfoil.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p202_241.jpg)

H Results → Quick-View → Contour → LWC

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.61%20NACA0012%20LWC%20Contours.jpg)

Figure 1.61: NACA0012 LWC Contours

2. You can also use Viewmerical to view the ice cover.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p202_243.jpg)

一 Results → Quick-View → Ice Cover → Ice Cover - Viewmerical

<!-- page: 203 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p203_244.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p203_245.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.62%20Beak%20Ice%20on%20the%20NACA0012%20Airfoil.jpg)

Figure 1.62: Beak Ice on the NACA0012 Airfoil

<!-- page: 204 -->

#### 1.3.1.4. Summary

This tutorial demonstrated the ice accretion at high-speed over a NACA0012 airfoil, which encountered a beak ice shape in this flow regime. In addition, EID feature was used to improve icing thermodynamics.

#### 1.3.2. Ice Shedding on an Engine Fan Blade

This tutorial is divided into the following sections:

1.3.2.1. Introduction

1.3.2.2. Limitations

1.3.2.3. Problem Description

1.3.2.4. Setup and Solution

1.3.2.5. Summary

#### 1.3.2.1. Introduction

Ice that accretes on rotating components like helicopter rotors, propellers, and engine fan blades can shed due to breakup under centrifugal forces. When shedding happens asymmetrically, rotors experience vibrations which can be severe. Estimating when and how much ice will shed from a rotor blade can help establish part of the parameters needed to analyze rotor vibrations and structural analysis. The ice shedding feature is designed for the purpose of reporting the amount of ice mass that shed during icing under the influence of rotational forces.

To compute ice delamination from the substrate and ice cracking, the ice volume is meshed internally by ICE3D using the same surface mesh topology as the substrate. A stress analysis is then performed. This operation takes place at a user-specified frequency which coincides with the solution output of ICE3D. The stress analysis may reveal that multiple ice fragments delaminate and crack. These fragments are reported in the log and the lost ice mass is removed from the solution. Icing time steps for engine fans usually range between 1e-7 to 1e-4 seconds, while the stress analysis interval can be set much higher, around 0.5 – 2 seconds.

For more details on the ice shedding model, consult Fluent User's Guide and Ansys FENSAP-ICE User Manual.

#### 1.3.2.2. Limitations

In this version, the stress analysis of the ice is done using a single CPU only. Large surface grids of helicopter rotors and turbo-prop blades may take a long time to complete a single stress analysis. Engine fan and rotor blades are more suited for use with the current version of the ice shedding implementation.

Non-conformal rotational periodicity is not supported in Fluent Icing. The periodic boundaries on either side need to be perfectly node-to-node matching.

Ice stress analysis is done on single shot ice shapes, with the ice volume mesh created as a single layer between the starting surface and the final ice shape. Multi-shot ice shapes and multi-shot workflows in general are not yet supported.

<!-- page: 205 -->

#### 1.3.2.3. Problem Description

In this tutorial, the ice shedding feature uses a simple fan blade shown in the figure below. The structured computational mesh is 10-degree rotationally periodic. There is a tip gap between the shroud and the fan blade. The exit is split into two sections, one for the bypass flow and one for the engine core flow. The solution process will begin with airflow, followed with a particle solution for droplets, and finally with an ice solution to compute ice accumulation and shedding.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.63%2010-Degree%20Rotationally%20Periodic%20Section%20for%20a%20Simple%20E.jpg)

Figure 1.63: 10-Degree Rotationally Periodic Section for a Simple Engine Fan Blade

#### 1.3.2.4. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

1.3.2.4.1. Preparation

1.3.2.4.2. Setup

1.3.2.4.3. Solution

#### 1.3.2.4.1. Preparation

To prepare for running this tutorial:

<!-- page: 206 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p206_248.jpg)

1. Download the fluent_icing_ice_accretion.zip file .

2. Unzip fluent_icing_ice_accretion.zip to your working directory.

3. The file, fan.cas.h5, can be found in the folder.

4. Use the Fluent Launcher to start Ansys Fluent.

5. In the Fluent Launcher, set the Capability Level to Enterprise, then select Icing.

6. Set Solver Processes between 4 and 16.

**7. Click Start.**

Alternatively, Fluent Icing can be opened using the icing (on Linux) or icing.bat (on Windows) file inside the fluent/bin/ folder.

8. Uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

Project → Workspaces → Options

Workspaces

Options

Use Custom Solver Launch Settings

Show Solution Workspace on Launch Enable Solution Workspace Graphics

#### 1.3.2.4.2. Setup

1. Create a new project file.

File → New...

2. Enter Ice_Shedding_on_Fan as the Project file name within the Select File dialog.

3. Select and import the fan.cas.h5 input grid.

Project → Simulation → Import Case

A New Simulation window will appear. Enter the Name of the New Simulation as fan, and check to enable Load in Solver. Click OK.

<!-- page: 207 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p207_249.jpg)

A new simulation folder will be created in the Project View, and the fan.cas.h5 file will be imported.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.64%20Fluent%20Icing%20Workspace.jpg)

Figure 1.64: Fluent Icing Workspace

4. Enable Advanced Settings to expose advanced features.

File → Preferences... → Icing → Advanced Settings

<!-- page: 208 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p208_251.jpg)

5. After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under fan (loaded).

<!-- page: 209 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p209_252.jpg)

6. The mesh is now displayed in the Graphics window to the right.

<!-- page: 210 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.65%20NACA0012%20Mesh%20Display.jpg)

Figure 1.65: NACA0012 Mesh Display

7. Define the Simulation Type.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p210_254.jpg)

<!-- page: 211 -->

| Setup | @< |
|---|---|
| ©Simulation Type |  |
| Airflow | V |
| Particles | V |
| Ice | V |
| CHT |  |
| ©Icing Domain |  |
| Reference Frame (Single Domain) | Rotating |
| Speed [rev/min] | 1800 |
| Axis Direction X | 1 |
| Axis Direction Y | 0 |
| Axis Direction Z | 0 |

Enable Airflow and Particles and Ice under Simulation Type.

8. In the Icing Domain section, retain the following setting:

• Rotating for Reference Frame (Single Domain).

• 1800 for Speed [rev/min].

• 1 for Axis Direction X.

• 0 for Axis Direction Y.

• 0 for Axis Direction Z.

9. Set the Airflow properties of the simulation.

Setup → Airflow

<!-- page: 212 -->

| < Airflow |  |
|---|---|
| OGeneral |  |
| Airflow Solver | Fluent |
| ⑦Reference Conditions |  |
| Characteristic Length [m] | 0.1 |
| Speed [m/s] | 77 |
| Temperature [K] | 260 |
| Pressure [Pa] | 65000 |
| Mach Number | 0.2382 |
| Reynolds Number | 4.06e+5 |
| Total Temperature [K] | 262.951 |
| ©Direction |  |
| Vector Mode | Cartesian componer |
| X Velocity [m/s] | 77 |
| Y Velocity [m/s] | 0 |
| Z Velocity [m/s] | 0 |

• In the General section, retain the following setting:

– Fluent for Airflow Solver.

• In the Reference Conditions section, retain the following settings:

– 0.1 for Characteristic Length [m].

– 77 for Speed [m/s].

– 260 for Temperature [K].

– 65000 for Pressure [Pa].

• In the Direction section, retain the following settings:

– Cartesian components for Vector Mode.

– 77 for X Velocity [m/s].

– 0 for Y Velocity [m/s].

– 0 for Z Velocity [m/s].

10. Set the Fluent properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p212_255.jpg)

<!-- page: 213 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p213_256.jpg)

• In the Solver section, retain the following setting:

– Pressure-based for Type.

• In the Models section, retain the following settings:

– Enable Energy.

– K-Omega 2-eqn for Turbulence.

– SST for k-omega Model.

– Disabled for Transition Model.

– Enable Viscous Heating.

– Enable Turb. Production Limiter.

• In the Materials section, retain the following settings:

– Air for Fluid.

– Ideal gas for Density - Option.

<!-- page: 214 -->

– Constant for Cp - Option.

– 1004.5 for Cp [J/kg-K].

– Case settings for Thermal Conductivity - Option.

– Case settings for Dynamic Viscosity - Option.

11. Set the Particles properties of the simulation.

**Setup → Particles**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p214_257.jpg)

Enable Droplets and Vapor under Type.

12. Set the Droplets properties of the simulation.

**Setup → Particles → Droplets**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p214_258.jpg)

• In the Droplet Conditions section, retain the following settings:

<!-- page: 215 -->

– 0.0001 for LWC [kg/m3].

– 20 for Droplet Diameter [microns].

– 1000 for Water Density [kg/m3].

– Disable SLD.

– Disabled for Appendix Conditions.

• In the Particles Distribution section, retain the following setting:

– Monodispersed for Particles Distribution.

• In the Model section, retain the following setting:

– Water for Droplet Drag Model.

13. Set the Vapor properties of the simulation.

Setup → Particles → Vapor

| Vapor |  |
|---|---|
| ©Conditions |  |
| Vapor Initialization | Relative Humidity 4 |
| Relative Humidity [%] | 100 |
| ©Model |  |
| Turbulent Schmidt Number | 0.7 |

• In the Conditions section, retain the following settings:

– Relative Humidity for Vapor Initialization.

– 100 for Relative Humidity [%].

• In the Model section, retain the following setting:

– 0.7 for Turbulent Schmidt Number.

14. Set the Ice properties of the simulation.

Setup → Ice

<!-- page: 216 -->

| < Ice |  |
|---|---|
| ©Ice Accretion Conditions |  |
| Recovery Factor | 0.9 |
| Specify Icing Air Temperature |  |
| Relative Humidity [%] | 100 |
| ©Model |  |
| Icing Model | Glaze |
| Beading | V |
| Ice Shedding | Enabled 4 |
| ⑦Ice Properties |  |
| Ice Density Type | Constant |
| Constant Ice Density [kg/m3] | 917 |
| Ice - Surface Interface | A Ice-Aluminium |
| Crack Detection Criteria | Principal Stress 4 |
| Cohesive Tensile Strength [Pa] | 40000 |
| Fracture Toughness [Pa.m^0.5] Young's Modulus [Pa] | 100000 |
| 8.5e+9 |  |
| Poisson's Ratio | 0.33 |

• In the Ice Accretion Conditions section, retain the following settings:

– 0.9 for Recovery Factor.

– Disable Specify Icing Air Temperature.

– 100 for Relative Humidity.

• In the Model section, retain the following settings:

– Glaze for Icing Model.

– Enable Beading.

– Enabled for Ice Shedding.

• In the Ice Properties section, retain the following settings:

– Constant for Ice Density Type.

– 917 for Constant Ice Density [kg/m3].

– Ice-Aluminum for Ice - Surface Interface.

<!-- page: 217 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p217_259.jpg)

– Principal Stress for Crack Detection Criteria.

– 40000 for Cohesive Tensile Strength [Pa].

– 100000 for Fracture Toughness [Pa.m^0.5].

– 8.5e+9 for Young's Modulus [Pa].

– 0.33 for Poisson's Ratio.

**Note:**

The Relative Humidity setting here is ineffective when vapor model is activated as part of the particles simulation. The locally variable humidity on the wall will instead be provided by the vapor transport solution.

The Icing Model is set to Glaze as there will be increased aerodynamic heating from the root to the tip of the blade and conditions can change from rime to glaze towards the tip.

Beading is enabled to find out the resulting ice surface roughness during ice accretion.

Ice shedding is enabled to compute ice stress and crack propagation as part of the simulation. Enabling this option will bring up a list of parameters that are used in the ice stress analysis. Currently only two options are supported for Ice – Surface Interface: Ice-Aluminum and Ice-Steel. This choice affects the normal and shear adhesive strength between the ice and the substrate.

Crack Detection Criteria can be set to either Principle Stress or Fracture Toughness. Fracture Toughnessis usually used for ductile materials, while Principle Stress is better suited for brittle materials like ice. When Principle Stress is chosen, the critical stress for crack initiation and propagation will be the Cohesive Tensile Stress set in this panel.

15. Set the Boundary Conditions of the simulation.

Setup → Boundary Conditions → Inlets → zone1004

<!-- page: 218 -->

**zone1004**

Name

Type

**©Particles**

From Ref. Conditions Droplet Velocity Vector Vapor Condition Mode Relative Humidity [%]

**Airflow**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p218_260.jpg)

Conditions Temperature [K] Reference Frame Velocity Mode Speed [m/s] Mach Number Normal to the Boundary Direction Flow Direction X Flow Direction Y Flow Direction Z Turbulence Specification Turbulent Intensity [%] Turbulent Viscosity Ratio

Display

Import Ref. Conditions

• In the Particles section, retain the following settings:

– Enable From Ref. Conditions.

**Note:**

When From Ref. Conditions is checked, the LWC and droplet diameter values will be taken from the conditions defined in Droplets. Water vapor boundary condition at the inlet is set to 100% relative humidity which will apply the vapor saturation pressure at the air temperature set for this boundary.

<!-- page: 219 -->

– Disable Droplet Velocity Vector.

– Relative Humidity for Vapor Condition Mode.

– 100 for Relative Humidity [%].

• In the Airflow section, retain the following settings:

– Edit for Conditions.

– 260 for Temperature [K].

– Absolute for Reference Frame.

**Note:**

The Reference Frame determines if the velocity components are declared in absolute or rotating frame of reference. In this case, the air is flowing straight in the X direction onto the fan, while the fan is rotating as part of the domain with it’s rotation set earlier in the Setup window. On the other hand, if you had an inlet attached to a rotating assembly with the air coming out of this inlet rotating with the same rate as the domain, then you would need to set the reference frame to relative.

– Speed for Velocity Mode.

– 77 for Speed [m/s].

– Vector components for Direction.

– 1 for Flow Direction X.

– 0 for Flow Direction Y.

– 0 for Flow Direction Z.

– Intensity and Viscosity Ratio for Turbulence Specification.

– 1 for Turbulent Intensity [%].

– 1 for Turbulent Viscosity Ratio.

**Note:**

Turbulent intensity and viscosity ratio are set to 1 instead of quiescent flow since this is a fan domain and incoming flow could already have some turbulence in an actual situation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p219_261.jpg)

Setup → Boundary Conditions → Walls → zone2005

<!-- page: 220 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p220_262.jpg)

**Note:**

All walls are to be set as adiabatic (heat flux = 0) with zero roughness. In turbomachinery icing problems, it is preferable to have zero surface roughness, allowing it to be built up with the beading model. Otherwise, this artificial roughness setting applied to all walls can strongly change flow dynamics.

• In the Particles section, retain the following setting:

– Disable Vapor Wet Wall.

• In the Ice section, retain the following setting:

**Note:**

To simplify the problem, only the fan blade and the splitter will be enabled for icing, while hub and shroud will be disabled. Since the blade is connected to the hub and the ice needs to grow at this intersection, the robust method is to set the hub to Disabled-Sliding. This will allow blade ice to follow the hub surface at the hub/blade intersection as it grows outward from the blade.

– Disabled-Sliding for Icing.

<!-- page: 221 -->

• In the Airflow section, retain the following settings:

– Heat Flux for Thermal Conditions.

– 0 for Heat Flux [W/m2].

– High roughness for Icing for Wall Roughness.

– 0 for Roughness Height [m].

Setup → Boundary Conditions → Walls → zone2006

<!-- page: 222 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p222_263.jpg)

**Note:**

Zone2006 corresponds to the shroud, which is not needed for icing computations and can be disabled. This is a static wall which does not rotate with the fan, and needs to be set as counter rotating to the cell zone. This is set by enabling Rotating Wall and applying the opposite rotation speed. Alternatively you could set it to zero rotation in the absolute reference frame. The axis origin and direction will be locked to the same values used for the cell zone.

• In the Particles section, retain the following setting:

– Disable Vapor Wet Wall.

<!-- page: 223 -->

• In the Ice section, retain the following setting:

– Disabled for Icing.

• In the Airflow section, retain the following settings:

– Heat Flux for Thermal Conditions.

– 0 for Heat Flux [W/m2].

– High roughness for Icing for Wall Roughness.

– 0 for Roughness Height [m].

– Enable Rotating Wall.

– Relative to Cell Zone for Reference Frame.

– -1800 for Speed [rev/min]

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p223_264.jpg)

Setup → Boundary Conditions → Walls → zone2007

**Note:**

The fan blade is zone2007. Icing will be enabled for this zone, with no additional rotational settings.

• In the Particles section, retain the following setting:

<!-- page: 224 -->

– Disable Vapor Wet Wall.

• In the Ice section, retain the following setting:

– Enabled for Icing.

• In the Airflow section, retain the following settings:

– Heat Flux for Thermal Conditions.

– 0 for Heat Flux [W/m2].

– High roughness for Icing for Wall Roughness.

– 0 for Roughness Height [m].

– Disable Rotating Wall.

Setup → Boundary Conditions → Walls → zone2008

<!-- page: 225 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p225_265.jpg)

Display

Temp. Adiabatic+10

**Note:**

The bypass/core splitter is zone2008 and is set as counter rotating since it's a static component similar to zone2006. Icing is also enabled for this zone to visualize the amount of ice that will accumulate on this boundary.

• In the Particles section, retain the following setting:

– Disable Vapor Wet Wall.

• In the Ice section, retain the following setting:

<!-- page: 226 -->

– Enabled for Icing.

• In the Airflow section, retain the following settings:

– Heat Flux for Thermal Conditions.

– 0 for Heat Flux [W/m2].

– Case settings for Wall Roughness.

– 0 for Roughness Height [m].

– Enable Rotating Wall.

– Relative to Cell Zone for Reference Frame.

– -1800 for Speed [rev/min]

**Note:**

On counter rotating walls, the icing results will be circumferentially averaged akin to the mixing plane approach. This modeling approach accounts for many instances of blades rotating past this splitter section through the course of icing computed for a much longer period than the passage of a single blade across the periodic section.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p226_266.jpg)

Setup → Boundary Conditions → Walls → zone2009

<!-- page: 227 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p227_267.jpg)

**Note:**

Zone2009 is comprised of the trailing edge and the tip sections of the blade. Select this boundary, then press Display to show it in the Graphics window:

<!-- page: 228 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p228_268.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p228_269.jpg)

**Note:**

The tip and the trailing edge have been separated on purpose to apply Sink boundary conditions and prevent ice from accumulating on these parts. The mesh elements part of the structured grid are extremely thin with very high aspect ratios. This severely decreases the solver performance of the stress analysis module used for ice cracking. Water film flow requires extremely low time steps should there be any runback reaching these elements. The loss in ice-shedding modeling accuracy is negligible, while the gain in solver performance is quite significant. Therefore, it is highly recommended preparing your grids in a similar way for icing and ice shedding analysis on rotor blades.

• In the Particles section, retain the following setting:

– Disable Vapor Wet Wall.

• In the Ice section, retain the following setting:

– Sink for Icing.

<!-- page: 229 -->

• In the Airflow section, retain the following settings:

– Heat Flux for Thermal Conditions.

– 0 for Heat Flux [W/m2].

– High roughness for Icing for Wall Roughness.

– 0 for Roughness Height [m].

– Disable Rotating Wall.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p229_270.jpg)

Setup → Boundary Conditions → Outlets → zone3010

• In the Airflow section, retain the following settings:

– Relative to Cell Zone for Reference Frame.

– 300 for Backflow Total Temperature [K].

– 66456 for Pressure [Pa].

16. Reset Conditions to Case settings.

**Note:**

The Reference Frame is not used for outlet boundary conditions, therefore it can remain as Relative to Cell Zone. The only other options currently available are Backflow Total Temperature, in cases of flow reversal, and Pressure [Pa]. In rotating flows, there will be a radial pressure increase in the fluid due to centrifugal forces. The increase in pressure counters the centrifugal force on the fluid (radial equilibrium). In engine aerodynamic simulations, it is important to include this effect in the modeling process. Since this option is not present in Fluent Icing at this time, it will have to be set in the Fluent Solution workspace instead.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p229_271.jpg)

Setup → Boundary Conditions → Outlets zone3010 → Reset to Custom Settings

<!-- page: 230 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p230_272.jpg)

**17. Open the Fluent Workspace.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p230_273.jpg)

**Project → Workspaces → Solution**

A dialog will open advising you that the Fluent Solution Workspace will appear in another window. Press OK to proceed.

**Question**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p230_274.jpg)

The Fluent Solution Workspace will now appear in another window. From there, advanced users can apply settings that are not available from the current workspace.

Note: some settings available in the Fluent Solution Workspace may not be supported when connected to the current workspace. Please refer to the manual for more information.

**18. Set the Boundary Conditions of the simulation.**

**Setup → Boundary Conditions → Outlet → zone3010 (pressure-outlet, id=10)**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p230_275.jpg)

<!-- page: 231 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p231_276.jpg)

• In the Momentum section, retain the following settings:

– 66456 for Gauge Pressure [Pa].

– 1 for Pressure Profile Multiplier.

– Enable Prevent Reverse Flow.

– Enable Radial Equilibrium Pressure Distribution.

Press OK to close this window.

**Note:**

Apply the same settings for zone3011 (pressure-outlet, id=11).

Periodicity has already been set in the case, with one-to-one matching periodic boundaries with a 10-degree angle. Refer to Setting Up Periodic Boundaries for more information on setting periodicity for your domains.

**19. Set the Solution properties of the simulation.**

Solution

<!-- page: 232 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p232_277.jpg)

• In the Multi-Shot section, retain the following settings:

– 1 for Number of Shots.

– Enable Save File at Each Shot.

– Reinitialize for Airflow Restart.

– Uniform for Settings.

• In the Global Settings section, retain the following settings:

– Complete for Log Verbosity.

– Default for Plotting.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p232_278.jpg)

Solution → Airflow

<!-- page: 233 -->

• In the Time Integration section, retain the following settings:

– 100 for Number of Iterations.

– Select CFL under the Method drop-down list.

– 200 for Courant Number.

**Note:**

Time Scale Factor is a case specific setting and may need to be reduced for stability or increased for computational efficiency.

• In the Initialization section:

– Select Hybrid under the Method drop-down list.

• In the Post-processing Output section:

– Retain the default selection of Disabled for Write Post-processing Files.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p233_279.jpg)

Solution → Particles

• In the Run Settings section, retain the following setting:

<!-- page: 234 -->

– 40 for Number of Iterations.

• In the Solver section, retain the following settings:

– 20 for CFL.

– 1e-5 for Artificial Viscosity Coef.

– 1e-8 for Residual Cut-Off.

– 1e-10 for Change in Total Beta.

• In the Initialization section, retain the following settings:

– The Velocity settings will be set to From Airflow conditions. The settings imported under the Airflow panel will be used.

– Disable Dry Initialization.

• In the Monitors section, retain the following settings:

– Enable Total Beta.

– Enable Change in Total Beta.

– Disable Mass Deficit.

– Disable Vapor Condensation.

**Note:**

This is a relatively simple case and 40 iterations will suffice to reach convergence. For more complex flows and meshes with thinner elements, the Number of Iterations should be increased. The best indicator in deciding whether your turbomachinery problem has converged lies is the Mass Deficit. Collection efficiency will converge before total mass balance since the shadow zones may not have completely formed. It is important to converge the exit boundaries as well since in multi-row turbo simulations these exit rows will dictate the inflow conditions for subsequent rows.

**Solution → Ice**

<!-- page: 235 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p235_280.jpg)

• In the Time section, retain the following setting:

– 60 for Total Time of Ice Accretion [s].

– Enable Automatic Time Step.

• In the Shedding Outputs section, retain the following settings:

– 2 for Shedding Interval [s].

**Note:**

The Shedding Interval [s] sets the frequency of ice stress and crack propagation analysis. Since this is a relatively expensive operation, it should not be set at every local time step. You can experiment with smaller and larger time intervals to explore how it affects the overall ice shedding properties like maximum shed-ice mass and the frequency of large shed events.

– Yes for Numbered Output Files.

20. Save the current simulation state.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p235_281.jpg)

Project → Simulation → Save Case

Simulation

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p235_282.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p235_283.jpg)

Close Simulation

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p235_284.jpg)

Duplicate Simulation

Import Case

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p235_285.jpg)

Save Case

<!-- page: 236 -->

**21. Launch the simulation.**

**Solution → Airflow → Calculate**

A New run window will appear. Set the Name of the new run to flow.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p236_286.jpg)

Once flow is complete, follow the steps below.

Solution → Particles → Calculate

A New run window will appear. Set the Name of the new run to particles.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p236_287.jpg)

Once particles is complete, follow the steps below.

Solution → Ice → Calculate

A New run window will appear. Set the Name of the new run to ice.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p236_288.jpg)

<!-- page: 237 -->

Once the computation is complete, the solution files will be written inside the new run directory:

• fan – flow – particles – ice

#### 1.3.2.4.3. Solution

1. Take a look at the convergence history of this simulation in the Plots window located at the right of your screen.

The following three figures show the convergence of residuals of the Airflow, Particles and Ice runs.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.66%20Air%20Residuals.jpg)

Figure 1.66: Air Residuals

**Note:**

You can navigate to Results within the Outline View to display contour plots. Static pressure and temperature plots are already included under Contours.

<!-- page: 238 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p238_290.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.67%20Particles%20Residuals.jpg)

Figure 1.67: Particles Residuals

**HOO Results → Quick-View → Contour → Collection Efficiency (Walls)**

You can also open the results in Viewmerical from the Project View. Right-click the Droplets solution and select View Results With… → Viewmerical. A Viewmerical window will appear allowing you to further post-process the Droplets results.

<!-- page: 239 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p239_292.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.68%20Collection%20Efficiency%20on%20the%20Blade%20and%20Splitter.jpg)

Figure 1.68: Collection Efficiency on the Blade and Splitter

<!-- page: 240 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.69%20Ice%20Residuals.jpg)

Figure 1.69: Ice Residuals

The image above shows the total ice mass history, and includes the ice accreting on the spinner as well. The drops in value indicate some ice loss due to shedding. The largest shed event occurs at t = 32s. The mass loss can be determined by clicking the curve at the two ends of the discontinuity and comparing the values of ice mass:

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p240_295.jpg)

More information is available in a log file, fan.iceshed.log, located in the run directory on disk.

<!-- page: 241 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p241_296.jpg)

The Ice shedding summary log file shows 9 ice fragments were shed, with the total shed mass close to 50% of the total before shedding.

You can view the ice accumulation history as a sequence of results by right-clicking Ice under ice (current) in the Project View and selecting Surface Grid → View With Viewmerical to load the ice solution. Select New Instance if asked to append this solution to an existing Viewmerical window.

<!-- page: 242 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p242_297.jpg)

Using the – and + buttons in the top right corner, first remove this grid by clicking –, then click + to load a new dataset.

Under Grid file, click the browse button , navigate to the ice directory, and select fan.ice.grid.shed.00000001. Enable the File sequence option. For Solution file (optional), click the browse button and select fan.swimsol.shed.00000001. When a numbered solution file similar to this is chosen, enable the additional File Sequence option that appears.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p242_298.jpg)

Press Load. You should now see the ice solution with Mass Caught displayed. Switch to the Data tab on the right panel and select Ice Growth (kg/m^2) from its drop-down. Set the Color range to Grayscale – 128 and set the maximum range to 0.3.

<!-- page: 243 -->

By moving the slider bar back and forth, you will be able to visualize the ice accumulation and mass loss due to shedding. The numbered files are saved at every 2 seconds of icing, coinciding with the shedding analysis frequency.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p243_299.jpg)

#### 1.3.2.5. Summary

This tutorial demonstrated ice that accretes on rotating components like helicopter rotors, propellers, and engine fan blades which can shed due to breakup under centrifugal forces.

### 1.4. Multishot Icing with Automatic Remeshing Tutorial

The following sections of this tutorial are:

1.4.1. Limitations

1.4.2. Multishot Glaze Ice with Automatic Remeshing Using Fluent Meshing

1.4.3. Multishot Icing with Automatic Remeshing - Run in Batch Mode

1.4.4. Multishot Glaze Ice with Automatic Remeshing - Postprocessing Using CFD-Post

#### 1.4.1. Limitations

For a list of limitations related to multi-shot, see Known Limitations in Fluent Icing 2024 R2.

#### 1.4.2. Multishot Glaze Ice with Automatic Remeshing Using Fluent Meshing

This tutorial is divided into the following sections:

1.4.2.1. Introduction

1.4.2.2. Problem Description

<!-- page: 244 -->

#### 1.4.2.3. Setup and Solution

1.4.2.4. Summary

#### 1.4.2.1. Introduction

This tutorial demonstrates Fluent Icing's capabilities in conducting a multi-shot ice accretion simulation on the 3D Onera M6 swept wing under glaze icing conditions using automatic remeshing with Fluent Meshing. Automatic remeshing will maintain and/or improve the mesh resolution over the ice shape as it evolves at each shot. Therefore, it will enhance convergence, precision and accuracy of the entire simulation process.

Through this tutorial, you will learn how Fluent Icing can be set up to perform an 18-minute multi-shot ice accretion calculation divided into 6 quasi-steady shots of 3 minutes each. The automatic remeshing approach uses Fluent Meshing to entirely remesh the new iced surface as well as the volumetric mesh. It maintains a high level of mesh quality and precisely captures complex features such as ice horns.

**Note:**

The automatic remeshing approach shown is different than the automatic mesh displacement (ALE) method. In the ALE method, only the ice surface and cells around the ice shape are displaced. This method maintains the same number of nodes and cells during the entire multi-shot simulation. The disadvantage of the ALE method is the deterioration of the mesh quality (coarsening, increase in aspect ratio of cells, etc.). This is especially true for longer ice accretion times where the possibility of complex ice shapes such as horns can develop.

You should have at least 64GB of RAM to run this multi-shot icing simulation since the mesh size increases with the number of shots.

Multishot Icing with Automatic Remeshing - Run in Batch Mode (p. 251) shows how to run a multi-shot icing simulation in Fluent Icing using batch mode and a journal file.

#### 1.4.2.2. Problem Description

The problem considers the multishot ice accretion on the 3D Onera M6 swept wing under glaze icing conditions using automatic remeshing with Fluent Meshing.

<!-- page: 245 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.70%20ONERA%20M6%20Swept%20Wing%20Geometry%20and%20Mesh.jpg)

Figure 1.70: ONERA M6 Swept Wing Geometry and Mesh

Table 1.1: Simulation In-Flight Icing Conditions

| Characteristic Length | 0.65 m |
|---|---|
| Speed | 103 m/s |
| Angle of Attack | 4° |

<!-- page: 246 -->

| Pressure (Altitude = 5000 ft) | 84312.727 Pa |
|---|---|
| Temperature | 268 K (-5.15 °C) |
| MVD | 20 μm |
| LWC | Appendix C - Continuous Maximum |
| Ice Accretion Time | 18 minutes |

#### 1.4.2.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial: 1.4.2.3.1. Preparation 1.4.2.3.2. Setup 1.4.2.3.3. Solution 1.4.2.3.4. Post-processing

#### 1.4.2.3.1. Preparation

To prepare for running this tutorial:

1. Download the fluent_multishot.zip file .

2. Unzip fluent_multishot.zip to your working directory.

3. The file, oneram6-wing.cas.h5, can be found in the folder.

4. Use the Fluent Launcher to start Ansys Fluent.

5. In the Fluent Launcher, set the Capability Level to Enterprise, then select Icing.

6. Set Solver Processes between 2 and 4.

7. Click Start.

Alternatively, Fluent Icing can be opened using the icing (on Linux) or icing.bat (on Windows) file inside the fluent/bin/ folder.

8. Uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

Project → Workspaces → Options

<!-- page: 247 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p247_301.jpg)

Use Custom Solver Launch Settings

Show Solution Workspace on Launch Enable Solution Workspace Graphics

#### 1.4.2.3.2. Setup

1. Create a new project file.

File → New Project...

2. Enter Fluent_Icing_ONERAM6_Multishot as the Project file name within the Select File dialog.

3. Select and import the oneram6-wing.cas.h5 input grid.

Project → Simulation → Import Case

A New Simulation window will appear. Enter the Name of the New Simulation as oneram6_icing, and check to enable Load in Solver. Click OK.

New Simulation

Name of the New Simulation

oneram6_icingl

Load in Solver

Use Custom Solver Launch Settings

OK

Cancel

A new simulation folder will be created in the Project View, and the oneram6-wing.cas.h5 file will be imported.

<!-- page: 248 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p248_302.jpg)

4. After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under oneram6_icing (loaded).

<!-- page: 249 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p249_303.jpg)

**5. The mesh is now displayed in the Graphics window to the right.**

<!-- page: 250 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.72%20NACA0012%20Clean%20Mesh%20Display.jpg)

Figure 1.72: NACA0012 Clean Mesh Display

6. Define the Simulation Type.

**Setup**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p250_305.jpg)

The Airflow, Particles and Ice Simulation Type should automatically be enabled within the Setup panel.

7. Set the Airflow properties for the simulation.

<!-- page: 251 -->

Setup → Airflow

| Airflow |  |
|---|---|
| General |  |
| Airflow Solver | Fluent A |
| ©Reference Conditions |  |
| Characteristic Length [m] | 0.65 |
| Speed [m/s] | 103 |
| Temperature [K] | 268 |
| Pressure [Pa] | 84312.7 |
| Mach Number | 0.3139 |
| Reynolds Number | 4.337e+6 |
| Total Temperature [K] | 273.28 |
| ©Direction |  |
| Vector Mode | Angle of attack |
| Lift Direction | Y+ |
| Drag Direction | X+ |
| AoA [deg.] | 0 |
| Yaw [deg.] | 0 |
| Velocity Magnitude [m/s] | 0 |

• In the General section:

– Retain the default selection of Fluent for Airflow Solver.

• In the Reference Conditions section, retain the following settings:

– 0.65 for Characteristic Length [m].

– 103 for Speed [m/s].

– 268 for Temperature [K].

– 84312.7 for Pressure [Pa].

• In the Direction section, retain the following settings:

– Angle of attack for Vector Mode.

– Y+ for Lift Direction.

– X+ for Drag Direction.

<!-- page: 252 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p252_306.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p252_307.jpg)

– 4 for AoA [deg.].

– 0 for Yaw [deg.].

– 103 for Vector Magnitude [m/s].

8. Set the Fluent properties for the simulation.

A dialog will open. Click OK to accept the air properties computed from the current airflow temperature.

Question

This operation will compute air properties from the current airflow temperature (268 K)

**Note:**

This automatically sets the air properties, suggested for icing simulations, from the current reference air temperature. The values of air properties have been computed using the equations presented in Airflow.

For simplicity, thermal conductivity and viscosity equations are shown below.

$$ \begin{array} { r } { k _ { \infty } { = } C _ { 1 } \big ( \frac { T _ { \infty } \gamma _ { 2 } } { T _ { \infty } + 1 3 3 . 7 } \big ) } \end{array} $$

$$ \frac { \mu _ { \infty } } { \mu _ { r e f } }   { = }   \left( \frac { T _ { \infty } } { T _ { r e f } } \right) ^ { 3 \slash 2 }   \left( \frac { T _ { r e f }   { + } 1 1 0 } { T _ { \infty }   { + } 1 1 0 } \right) $$

where $T _ { \infty }$ refers to the ambient air static temperature, and $C _ { 1 } , T _ { r e f }$ and $\mu _ { r e f }$ are equal to $0 . 0 0 2 1 6 1 7 6 \: \mathsf { W } / \mathsf { m } / \mathsf { K } ^ { 3 / 2 }$ , 288 K and $1 7 . 9 ^ { * } { 1 0 } ^ { - 6 }$ Pa.s, respectively.

<!-- page: 253 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p253_308.jpg)

• In the Solver section:

– Retain the default selection of Pressure-based for Type.

• In the Models section, retain the following settings:

– Enable Energy.

– K-Omega 2-eqn for Turbulence.

– SST for k-omega Model.

– Disabled for Transition Model.

– Enable both Viscous Heating and Turb. Production Limiter.

• In the Materials section, retain the following settings:

– Select Air under the Fluid drop-down list.

– Ideal gas for Density - Option.

<!-- page: 254 -->

– Constant for Cp - Option.

– 1004.69 for Cp [J/kg-K].

– Constant for Thermal Conductivity - Option.

– 0.0236106 for Thermal Conductivity [W/m-K].

– Constant for Dynamic Viscosity - Option.

– 1.69183e-5 for Dynamic Viscosity [kg/m-s].

9. Open the Fluent Workspace.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p254_309.jpg)

A dialog will open advising you that the Fluent Solution Workspace will appear in another window. Press OK to proceed.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p254_310.jpg)

Question

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p254_311.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p254_312.jpg)

The Fluent Solution Workspace will now appear in another window. From there, advanced users can apply settings that are not available from the current workspace.

Note: some settings available in the Fluent Solution Workspace may not be supported when connected to the current workspace. Please refer to the manual for more information.

OK

Cancel

**10. Define the Viscous Model.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p254_313.jpg)

**Setup → Models → Viscous (SST k-omega)**

<!-- page: 255 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p255_314.jpg)

• In the Model Constants section, retain the following settings:

– 0.9 for Energy Prandtl Number.

<!-- page: 256 -->

**– 0.9 for Wall Prandtl Number.**

Press OK to close this window.

**11. Define the Reference Values.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p256_315.jpg)

**Setup → Reference Values**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p256_316.jpg)

• In the Reference Values section:

– Set Area [m2] to 0.76.

12. Define the Report Definitions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p256_317.jpg)

Solution → Report Definitions

<!-- page: 257 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p257_318.jpg)

• In the Report Definitions section:

– Select report-cd and press Edit... (To create a new drag report, you can select New → Force Report → Drag…)

– Retain the default values of 0.99756405, 0.069756474, and 0 for X, Y, and Z for Force Vector.

– Familiarize yourself with the selections in the Drag Report Definition dialog. Press Cancel to close this window.

– De-select report-cd, select report-cl, and press Edit... (To create a new lift report, you can select New → Force Report → Lift…)

– Retain the default values of -0.069756474, 0.99756405, and 0 for X, Y, and Z for Force Vector.

– Familiarize yourself with the selections in the Lift Report Definition dialog. Press Cancel to close this window.

<!-- page: 258 -->

Press Close to close the Report Definitions dialog.

13. Modify the Absolute Criteria for convergence.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p258_319.jpg)

Solution → Monitors → Residual

• In the Equations section, retain the following settings:

– Set 1e-10 for all Absolute Criteria entries.

– Monitor and Check Convergence.

– Enable Show Advanced Options.

– Enable Scale and Compute Local Scale.

– Set local scaling for Report Option.

<!-- page: 259 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p259_320.jpg)

Press OK to close this window.

14. Maximize the Fluent Icing graphical user interface and close the Fluent Workspace.

Project → Workspaces → Solution

15. Set the Particles properties for the simulation.

**Setup → Particles**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p259_321.jpg)

Enable Droplets under Type in the Particles panel.

16. Set the Droplets properties for the simulation.

**Setup → Particles → Droplets**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p259_322.jpg)

• In the Droplet Conditions section, retain the following settings:

– 20 for Droplet Diameter [microns].

<!-- page: 260 -->

– 1000 for Water Density [kg/m3].

– Select Appendix C under the Appendix Conditions drop-down list and press Edit....

→ Toggle on Continuous maximum (Stratiform clouds) in the Appendix C - Atmospheric Icing Conditions dialog and press OK.

The LWC [kg/m3] field automatically updates its value based on the previous selection.

• In the Particles Distribution section:

– Retain the default selection of Monodispersed for Particles Distribution.

• In the Model section:

– Retain the default selection of Water for Droplet Drag Model.

17. Set the Ice properties for the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p260_323.jpg)

• In the Ice Accretion Conditions section, retain the following settings:

– 0.9 for Recovery Factor.

– 100 for Relative Humidity [%].

• In the Model section:

– Retain the default selection of Glaze for Icing Model.

• In the Ice Properties section, retain the following settings:

<!-- page: 261 -->

– Constant for Ice Density Type.

– 917 for Constant Ice Density [kg/m3].

18. Set the Boundary Conditions for your simulation.

**Setup → Boundary Conditions → Inlets → pressure-far-field-4**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p261_324.jpg)

• In the Airflow section:

– Press on Import Ref. Conditions to import the reference conditions of the case file. All reference conditions are now imported to your boundary condition.

<!-- page: 262 -->

– Retain all default selections under the Airflow section.

**Note:**

From Ref. Conditions will apply the droplet conditions at the inlet of the pressure-far-field boundary, which in this case is the LWC and MVD. If Droplet Velocity Vector remains unchecked, the airflow velocity is imposed as the droplet velocity at the inlet. Therefore, the relative velocity between air and droplets is zero at farfield.

**Setup → Boundary Conditions → Walls → wall-5**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p262_325.jpg)

• In the Airflow section, retain the following settings:

– Temperature for Thermal Conditions.

– Click Temp. adiabatic+10 to enter 283.28 for Temperature [K].

– Select High roughness for Icing under the Wall Roughness drop-down list.

– Set Roughness Height [m] to 0.0005.

**Note:**

This is the initial roughness height applied to the first shot only. All other shots will have a roughness distribution applied over their iced surfaces since

Beading was enabled under Setup → Ice

<!-- page: 263 -->

– Repeat the steps above for wall-6 and wall-7.

**Setup → Boundary Conditions → pressure-outlet-8**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p263_326.jpg)

Display

Import Ref. Conditions

Copy...

• In the Airflow section:

– Select Absolute under the Reference Frame drop-down list.

Press on Import Ref. Conditions to import the reference conditions of the case file. All reference conditions are now imported to your boundary condition.

– Retain all default selections under the Airflow section.

19. Set the Solution properties of your simulation.

**Solution → Airflow**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p263_327.jpg)

• In the Time Integration section, retain the following settings:

<!-- page: 264 -->

– 300 for Number of Iterations.

– Select Pseudo Time under the Method drop-down list.

– 0.1 for Time Scale Factor.

**Note:**

Time Scale Factor is a case specific setting and may need to be reduced for stability or increased for computational efficiency.

• In the Initialization section:

– Select Hybrid under the Method drop-down list.

• In the Post-processing Output section:

– Retain the default selection of Disabled for Write Post-processing Files.

**Solution → Particles**

| Particles |  |
|---|---|
| Run Settings |  |
| Number of Iterations | 120 |
| ©Solver |  |
| CFL | 20 |
| Artificial Viscosity Coef. | 1e-5 |
| Residual Cut-Off | 1e-8 |
| Change in Total Beta | 1e-10 |
| Initialization |  |
| Monitors |  |
| Input |  |

• Retain all default selections under the Particles panel.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p264_328.jpg)

**Solution → Ice**

<!-- page: 265 -->

**©Time**

Total Time of Ice Accretion [s]

Automatic Time Step

**Advanced**

Disable EID Preprocessing

**Mesh**

Remeshing

**©Remeshing**

Fluent Meshing

Additional Options

Global Sizing - Min/Max

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p265_329.jpg)

Global Sizing - Growth Rate

Proximity Sizing - Min

Curvature Sizing - Min/Max

Curvature Sizing - Growth Rate

Prism - Number of Layers

Prism - First Cell Height

Material Point

Dimension

Rotational Periodic

Translational Periodic

Calculate

Reset

Set-Up Remeshing

• In the Time section:

– Retain the default value of 180 for Total Time of Ice Accretion [s].

– Press on Set-up Remeshing to gain access to all Remeshing options.

• In the Mesh section:

– Retain the default selection of Fluent Meshing for Remeshing.

• In the Remeshing section, retain the following settings:

– [0.002, 3] for Global Sizing - Min/Max.

– 1.2 for Global Sizing - Growth Rate.

<!-- page: 266 -->

– 0.003 for Proximity Sizing - Min.

– [0.002, 0.02] for Curvature Sizing - Min/Max.

– 1.2 for Curvature Sizing - Growth Rate.

– 20 for Prism - Number of Layers.

– 1e-6 for Prism - First Cell Height.

– [1, 1, 0.05] for Material Point.

– 3D for Dimension.

**Note:**

– Large grids/meshes with small mesh sizing may run into memory problems at the solver to meshing switch.

A remesh_run.jou file is automatically created in the simulation folder. This file contains the automatic remeshing steps used by Fluent Meshing to create a new mesh at each shot. For advanced users of Fluent Meshing who have specific needs, you can modify this script as needed, by going to the Project View tab, right-clicking it and selecting Edit in Text Editor. This provides more flexibility and allows you to adapt the journal file to your specific needs.

**20. Launch the simulation.**

**Solution**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p266_330.jpg)

<!-- page: 267 -->

• In the Multi-shot section, retain the following settings:

– 6 for Number of Shots.

– Enable Save Files at Each Shot.

– Reinitialize for Airflow Restart.

– Uniform for Settings.

• In the Global Settings section, retain the following settings:

– Minimal for Log Verbosity.

– Default for Plotting.

Note:

The airflow solver can be reinitialized at each shot or continued from an interpolated solution originating from a previous shot. This can be done by either Reinitialize or Continue under Airflow Restart. For this tutorial, leave it to Reinitialize.

Launch the simulation by pressing Run Multi-Shot.

A New run window will appear. Set the Name of the new run to multishot_remeshing and press OK.

Name of the new run

multishot_remeshingl

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p267_331.jpg)

Cancel

**Note:**

Alternatively, you can launch the multi-shot calculation using Solution Run Multi-Shot

#### 1.4.2.3.3. Solution

1. View your convergence history for all shots.

<!-- page: 268 -->

**Project View → multishot_remeshing View Convergence**

2. You can look at the convergence history of this simulation in the Curve → Residuals window located to the right of your screen. Dataset → ##-Air, ##--Particles, ##--Ice provide a quick overview of the convergence history of all shots.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p268_332.jpg)

If your calculation stopped during the multishot simulation, you can resume it from a specific step within a shot. Go to the Project View, right-click the shot.xx folder, and select Set Restart Shot. Next, go to Solution. Inside its Solution panel, set the Step from where you would like to resume your multi-shot simulation, Airflow, Particles, Ice, and Mesh Update. Then, click Run Multi-Shot to relaunch your calculations. Click Yes to continue the current run.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p268_333.jpg)

Calculations will start at the beginning of the step that was selected.

<!-- page: 269 -->

If you would like to restart your calculations with new settings, click Interrupt followed by Reset Multi-Shot to reload the initial grid and reset all solutions. Make changes to your multishot calculation inside the Outline View and click Run Multi-Shot.

Do not close Fluent Icing if you would like to further post-process the multi-shot ice solution.

#### 1.4.2.3.4. Post-processing

**1. Post-process your icing solution.**

**Project → Project View**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p269_334.jpg)

<!-- page: 270 -->

2. Under the oneram6_icing (loaded) simulation, a new run named multishot_remeshing now appears. Expand the run by clicking the + icon to the left of multishot_remeshing to show the files associated with the run. Each shot is represented by a folder and includes a two digit number to specify the shot number. Each folder contains a mesh file (Case), and 3 solution files (Airflow, Droplets and Ice).

3. Once all calculations are complete, you can view the final ice shape by right-clicking Ice located under shot.06 within the Project View. Select View Results With... → Viewmerical. Choose Ice cover in the View Ice dialog.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.73%20Multishot%20Automatic%20Remeshing%20Ice%20Shape.jpg)

Figure 1.73: Multishot Automatic Remeshing Ice Shape

**Note:**

You are also invited to perform another icing simulation with the following finer mesh settings. These settings will allow you to obtain a smooth representation of the ice shape but will require more computing resources.

Within Solution → Ice, modify the following settings under Remeshing.

• Set Global Sizing - Min/Max to 0.001.

• Set Curvature Sizing - Min/Max to 0.001.

• Set Prism - Number of Layers to 25.

The figure below shows the ice shape obtained with these new conservative settings. These settings do a better job of capturing ice horns as well as the convective and viscous effects around the ice shape.

<!-- page: 271 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p271_336.jpg)

#### 1.4.2.4. Summary

This tutorial demonstrated how to obtain a multishot ice solution around a 3D Onera M6 swept wing using Fluent Icing.

#### 1.4.3. Multishot Icing with Automatic Remeshing - Run in Batch Mode

In this section, you will learn how to launch your icing simulation in Fluent Icing batch mode.

A python script that recorded all steps of the previous tutorial is used to demonstrate this capability.

**Note:**

The python script was generated following these steps:

1. Open Fluent Icing

2. Select File → Start Journal. In the Select File window, name your script oneram6- multishots-auto-run.py. Click OK to start the recording.

3. Repeat all the steps of the previous tutorial and wait until the simulation is completed.

4. File → Stop Journal to finish the recording.

5. Open the script. Add the following few extra command lines at the beginning of the script if you want to delete an old existing project. In this case, the old project name is Fluent_multishot_oneram6:

• Project.erase('Fluent_multishot_oneram6')

• preferences.PrjApp.UseLauncher.setState(False)

preferences.PrjApp.ShowFluentWindow.setState(False)

When running in batch mode, turn off the graphical user interface Launcher and the Fluent client.

<!-- page: 272 -->

1. Create a new working folder and name it FLUENT-ICING.

2. Download the fluent_multishot.zip file . Extract all the files and copy oneram6- wing.cas.h5 and oneram6-multishots-auto-run.py to the working folder ../FLUENT-ICING/.

3. Open a terminal and navigate to the working folder ../FLUENT-ICING/. Execute the following command to launch the run in batch mode within Fluent Icing on a Windows™ machine.

..\fluent\bin\icing.bat -R oneram6-multishots-auto-run.py -t 12 -N

To launch the run in batch mode on Linux machines, execute the following command:

../fluent/bin/icing -R oneram6-multishots-auto-run.py -t 12 -N

Replace the .. with the full path where the Ansys package is installed. The option -R in the command means that Fluent Icing will execute the python script oneram6-multishots-autorun.py then exit. The option of -t 12 is the number of CPU assigned to this run, 12 CPUs in this case. Use the -N option to set Fluent Icing in batch mode. See Python Console for more details and available options.

Once the script is executed, it will automatically create a project name/folder, set up the icing simulation, and launch the run. Fluent Icing will run in batch mode until the simulation completes.

**Note:**

You can also run the script to set up the icing simulation without launching the simulation. To do so,

• Open the script with any text editor.

• Go to the end of the script, and comment out the last line to skip the execution step of the command by adding # at the beginning of the line.

# Project.newRun('multishot','multishot_remeshing',-1)

• Save and close the script.

• Execute the script as mentioned in Step 3 above.

4. Launch Fluent Icing and go to File → Open Project..., or select Open... under the Project ribbon. Navigate to the working folder ../FLUENT-ICING, and select the file Fluent_multishot_oneram6.flprj to add the project to Fluent Icing’s Project Library.

<!-- page: 273 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p273_337.jpg)

**Note:**

Fluent Icing will not automatically add new projects to its Project Library that are run in batch mode. The new project can be accessed by using File → Open.

After the project is added, you will see it within the Project View:

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p273_338.jpg)

5. Verify that the results below are similar to those obtained in Multishot Glaze Ice with Automatic Remeshing Using Fluent Meshing (p. 223) by following the steps below:

• Right-click multishot_remeshing under Project View and select View Convergence to view the simulation’s convergence. The figures below show the 1st shot Residuals of the airflow simulations.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.74%20Residuals%20of%201st%20Shot’s%20Air%20Flow%20Simulation%20·Left·%20Scr.jpg)

Figure 1.74: Residuals of 1st Shot’s Air Flow Simulation (Left: Script Run; Right: Simulation from the Multishot Icing with Automatic Remeshing on the Onera M6 Wing Tutorial)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p273_340.jpg)

<!-- page: 274 -->

• Right-click Ice under the shot.01 folder under Project View. Select View Results With... → Viewmerical, and then click Ice solution from the View Ice dialog. The following shows the ice surface solution of the 1st shot.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.75%20Instant.%20Ice%20Growth%20of%201st%20Shot%20Surface%20Icing%20Solution.jpg)

Figure 1.75: Instant. Ice Growth of 1st Shot Surface Icing Solution (Red: Script Run; Black: Simulation from the Multishot Icing with Automatic Remeshing on the Onera M6 Wing Tutorial)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.76%20Water%20Film%20of%201st%20Shot%20Surface%20Icing%20Solution%20·Red·%20Sc.jpg)

Figure 1.76: Water Film of 1st Shot Surface Icing Solution (Red: Script Run; Black: Simulation from the Multishot Icing with Automatic Remeshing on the Onera M6 Wing Tutorial)

<!-- page: 275 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.77%20Wall%20Temperature%20of%201st%20Shot%20Surface%20Icing%20Solution%20·R.jpg)

Figure 1.77: Wall Temperature of 1st Shot Surface Icing Solution (Red: Script Run; Black: Simulation from the Multishot Icing with Automatic Remeshing on the Onera M6 Wing Tutorial)

To view the final ice shape, right-click the Ice icon located under shot.6 in the Project View. Select View Results With... → Viewmerical. Choose New Instance from the Information window to load the ice shape in a new Viewmerical window if you didn’t close the previous one. You will then choose Ice cover in the View Ice dialog.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p275_344.jpg)

You can now post-process these icing results with CFD-Post. Consult the next section for more information.

#### 1.4.4. Multishot Glaze Ice with Automatic Remeshing - Postprocessing Using CFD-Post

In this tutorial, you will learn how to postprocess and generate figures and animations of a 3D Multishot ice accretion calculation (ice shape and ice solution fields) using two dedicated CFD-Post macros: Ice Cover – 3D-View and Ice Cover – 2D-Plot. For this purpose, the Multishot icing solutions of the multishot_remeshing run are needed and, therefore, completion of Multishot Glaze Ice with Automatic Remeshing Using Fluent Meshing (p. 223) is required.

For more information regarding these macros, consult the CFD-Post Macros section within the FENSAP-ICE User Manual.

1. In your Fluent Icing window, go to the Project View and right-click multishot_remeshing. Select View Results With CFD-Post.

<!-- page: 276 -->

2. A dialog will open asking you to select the type of dataset. Press on Ice. A secondary window will then open asking you to select the type of Ice dataset. Press on Ice cover.

3. After opening CFD-Post, a Domain Selector window will request confirmation to load the following domains: ice swimsol, map grid, and map swimsol. Click OK to proceed.

Domain Selector

Domains to load

ice swimsol

map grid

map swimsol

□ Don't show this panel again

Note that you can enable this panel at any time from Edit->Options->Files

OK

Cancel

4. Go to the Calculators tab and double-click on Macro Calculator. The Macro Calculator’s interface panel will be activated and displayed.

| Outline | Variables | Expressions | Calculators | Turbo |  |
|---|---|---|---|---|---|
| Macro Calculator Mesh Calculator Function Calculator |  |  |  |  |  |

**Note:**

The Macro Calculator can also be accessed by selecting Tools → Macro Calculator from the CFD-Post’s main menu.

5. Select the Ice Cover – 3D-View macro script from the Macro drop-down list. This will bring up the user interface which contains all input parameters required to view ICE3D output solutions in the CFD-Post 3D Viewer.

<!-- page: 277 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p277_345.jpg)

6. The default settings inside the Macro Calculator panel will allow you to automatically output the ice shape of a first shot of the Multishot simulation. Output the ice shape at the end of the multi-shot simulation of Multishot Glaze Ice with Automatic Remeshing Using Fluent Meshing (p. 223), this corresponds to the ice shape of shot 6. Set Multi-shot # to 6.

7. Under Display Mode, enter 0.2 in Transparency to output a semi-transparent ice shape that will allow you to see the swept wing beneath the ice shape.

8. Leave the other settings unchanged. Click Calculate to execute the macro and view the ice shape in 3D Viewer.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.79%20Ice%20View%20in%20CFD-Post,%20Transparent%20Ice%20Cover%20of%20the%20Fin.jpg)

Figure 1.79: Ice View in CFD-Post, Transparent Ice Cover of the Final Ice Shape

**Note:**

To change the style of the ice shape display, go to Display Mode and select one of the following options: Ice Cover, Ice Cover – shaded, Ice Cover – No Orig, Ice Cover (only) or Ice Cover (only) - shaded. To output the surface mesh of the ice shape, go to Display Mesh and select Yes.

<!-- page: 278 -->

9. To output the solution fields of your icing simulation, you can either select Ice Solution – Overlay, Ice Solution or Surface Solution under Display Mode. In this case, you will output the ice accretion rate over the ice layer without transparency.

10. To do this, select Ice Solution – Overlay in Display Mode.

11. Set a Transparency value of 0 under Display Mode as this will provide a more solid view on the displayed surfaces.

12. Select Instant. Ice Growth (kg s^-1 m^-2) in the Display Variable drop-down list.

13. You will change the range and number of contours of the ice solution field. Under Display Variable,

• Set Number of Contours to 21.

• Change Range from Global to User Specified.

• Enter 0.03 and 0 in the (Usr. Specif.) Max and (Usr. Specif.) Min input boxes, respectively.

14. Click Calculate to view the instantaneous ice growth over the final ice shape.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.80%20Ice%20View%20in%20CFD-Post,%20Instantaneous%20Ice%20Growth%20over%20th.jpg)

Figure 1.80: Ice View in CFD-Post, Instantaneous Ice Growth over the Final Ice

15. Go to Save Figure to save this figure in a file,

• Select Yes beside Save Figure.

• Keep Screen Shot under By. If you select Size, you must specify width and height of the image.

• Keep the default Format. There are three types of format supported: PNG, JPEG, and BMP. The default format is PNG.

<!-- page: 279 -->

• Specify a Filename for the figure.

16. Click Calculate to generate and save the figure. A message will appear to notify the user of the location where the figure is saved.

**Note:**

If CFD-Post was opened through Fluent Icing, the figure will be saved in the run folder. If CFD-Post was opened in standalone mode, the figure will be saved in the Window’s system default folder.

17. You can also generate and save animations that highlight the ice shape evolution of your Multishot simulation while displaying an ice solution field over it. Follow these steps to create and save a custom animation.

• Go to Save Figure and select No.

• Go to Multi-shot # and set it to 1. The animation starts at the assigned shot number in Multi-shot # to the last shot of the simulation.

• Set (Multi-shot) Movie to On and click Calculate to see the animation on the 3D Viewer window.

• To save this animation, in (Multi-shot) Movie,

– Set Save to Yes.

– Keep the default Format. Two formats are supported, wmv and MPEG4. The default is wmv.

– Specify a Filename.

• Click Calculate to generate and save the animation. A message will appear to notify the user of the location where the animation is saved and at which shot the animation starts.

**Note:**

If CFD-Post was opened through Fluent Icing, the animation will be saved in the run folder. If CFD-Post was opened in standalone mode, the animation will be saved in the Window’s system default folder.

18. Select Ice Cover – 2D-Plot from the Macro drop-down list to create 2D-plots of the Multishot simulation. You will create 2D-Plots at various locations along the swept wing using a single shot solution or multiple shot solutions.

19. Set Multi-shot # to 3 since you will output the ice shape of the third shot.

20. Change the Plot’s Title to Multishot – Remeshing – Shot No.3.

21. Keep the default setting of 2D-Plot (with). The default setting is Single Shot. The other options of 2D-Plot (with) allow the creation of multiple shot results within the same 2D-Plot.

<!-- page: 280 -->

**22. Under 2D-Plot (with),**

• Keep the default setting of Mode. The default setting is Geometry to output the ice shape.

• Make sure Cutting Plane By is set to the default Z Plane.

• Set X/Y/Z Plane Point to 0.5. In this case, this corresponds to a Z=0.5 plane.

• Set the X-Axis to X and the Y-Axis to Y.

23. To center the 2D-Plot around the wing section at Z=0,

• Keep the (x)Range of the X-Axis to Global.

• Change the (y)Range of the Y-Axis from Global to User Specified. Specify values of 0.15 and -0.15 in the input boxes of (Usr.Specif.y)Max and (Usr.Specif.y)Min, respectively.

24. Leave the other default settings unchanged and click Calculate to create a 2D-Plot of the 3rd shot ice shape at Z=0.5 in ChartViewer. Adjust the output window’s size. The figure below shows the cutting plane location in the 3D Viewer window and the output of the macro in ChartViewer.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.81%202D-Plot%20in%20CFD-Post,%203rd%20Shot%20Ice%20Shape%20at%20Z=0.5.jpg)

Figure 1.81: 2D-Plot in CFD-Post, 3rd Shot Ice Shape at Z=0.5

<!-- page: 281 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p281_349.jpg)

25. You will now create a 2D-Plot of all the ice shapes of the multishot simulation using a user-defined cutting plane and save this image in a file. First, set Multi-shot # to 1.

26. Change the Plot’s Title to Multishot – Remeshing – All Shots.

27. Select Multi-Shots from the 2D-Plot (with) drop-down list. This will generate a series of 2D plot curves, starting from the assigned shot number in Multishot Num. to the last shot of the multishot simulation.

28. Under 2D-Plot (with),

• Keep the default setting of Mode. The default setting is Geometry to output the ice shape.

• Set the Cutting Plane By to Point and Normal to define an arbitrary cutting plane. The normal does not need to be a unit vector.

• Set the coordinate of the point (0.533646, -0.022681, 0.898708) inside (Pt. & Nml.)Pnt.X/Y/Z, respectively.

• Set the normal vector coordinates (0.5, 0, 0.866025) inside (Pt. & Nml.)Nml.X/Y/Z, respectively.

• Set the X-Axis to X and the Y-Axis to Y.

29. To center the 2D-Plot around the leading edge of the wing section defined by the arbitrary cutting plane,

• Change the (x)Range of the X-Axis from Global to User Specified. Specify values of 0.65 and 0.45 in the input boxes of (Usr.Specif.x)Max and (Usr.Specif.x)Min, respectively.

• Change the (y)Range of the Y-Axis from Global to User Specified. Specify values of 0.06 and -0.06 in the input boxes of (Usr.Specif.y)Max and (Usr.Specif.y)Min, respectively.

30. To simultaneously save this 2D-Plot as a figure, go to Save Figure,

<!-- page: 282 -->

• Select Yes beside Save Figure.

• Keep the default Format. There are three types of format supported: PNG, JPEG, and BMP. The default format is PNG.

• Specify a Filename for the figure.

31. Leave the other default settings unchanged and click Calculate to create a 2D-Plot of all the ice shapes at a user-defined cutting plane in ChartViewer. A message will appear to notify the user of the location where the figure is saved. Adjust the output window’s size. The figure below shows the cutting plane location in the 3D Viewer window and the output of the macro in ChartViewer.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.82%202D-Plot%20in%20CFD-Post,%20Multishot%20Ice%20Shapes%20at%20a%20User-De.jpg)

Figure 1.82: 2D-Plot in CFD-Post, Multishot Ice Shapes at a User-Defined Cutting Plane

<!-- page: 283 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p283_351.jpg)

### 1.5. Anti-Icing CHT Using Fluent Icing Tutorial

This chapter introduces Fluent Icing's Conjugate Heat transfer for anti-icing simulation. Anti-icing systems are vital for assuring aircraft safety and performance, especially in inclement weather where ice accumulation on critical surfaces such as wings, engine inlets, and sensors can compromise aerodynamic performance and represent a safety risk. These systems often use heated surfaces, pneumatic boots, or chemical de-icing to prevent or remove ice. This chapter provides a step-by-step lesson on a hot-air piccolo tube anti-icing system on an aircraft wing.

The physics and thermodynamics of in-flight icing involve:

• Strong heat convection in fluids

• Heat conduction through solids

• Droplet impingement

• Surface water film flow

• Water evaporation

• Change of phase

• Ice formation

Conjugate Heat Transfer (CHT) refers to the thermal transfer between fluid and solid domains. Anti-Icing CHT is a steady-state simulation in which a heat balance on the target surfaces is achieved at the end of convergence. This steady-state solution denotes the equilibrium condition in which the heat input from the anti-icing system equals the heat loss due to convective cooling and ice formation.

Fluent Icing's anti-icing CHT simulation includes the following steps:

• Fluent CHT in dry air condition

• Particle impingement

<!-- page: 284 -->

• Initial water film and ice accretion

• Wet air anti-icing

In Fluent, the dry air simulation can be configured in the same way as conventional intrinsic CHT. This step should be done in Fluent rather than Fluent Icingg. To test the convergence of CHT computation, proper heat transfer monitors can be established at fluid-solid interfaces. Once the dry air CHT has fully converged and the solution has been confirmed, it can be imported into Fluent Icing for the next steps. Wet air CHT computation requires particle impingement, an initial water film, and ice accretion. During the initial Ice run, an extra step called EID will be performed internally to extract surface convective heat transfer coefficients. You will then be able to evaluate the heat transfer coefficients and ensure that they are within the acceptable range.

This tutorial is divided into the following sections:

1.5.1. Introduction

1.5.2. Problem Description

1.5.3. Setup and Solution

1.5.4. Summary

#### 1.5.1. Introduction

This tutorial demonstrates how to simulate a hot air anti-icing system inside the leading edge of a wing using Fluent Icing CHT. The metal skin at the leading edge separates the cold wet air that flows over the external skin surface from the hot internal airflow. Hot air jet are discharged from the orifice of the piccolo tube heating the metal skin of the leading edge to prevent ice accretion on the external surface.

It is highly recommended that you study the relevant sections in Modeling Conductive and Convective Heat Transfer in the Fluent User's Guide prior to working on this tutorial.

#### 1.5.2. Problem Description

As an input to Fluent Icing CHT, an intrinsic Fluent CHT setup in dry air conditions should be configured and prepared. It is highly recommended to run dry air conditions before wet air computations as it is easier to adjust Fluent settings before moving on to Fluent Icing. In this tutorial, grids are separated for the external, internal, and solid domains. Follow Piccolo Tube Anti-Icing in Wet Air Using Fluent in the Ansys FENSAP-ICE Tutorial Guide for more information regarding the boundary conditions and the material qualities employed in this case.

<!-- page: 285 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p285_352.jpg)

#### 1.5.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

1.5.3.1. Preparation

1.5.3.2. Setup

1.5.3.3. Solution

#### 1.5.3.1. Preparation

To prepare for running this tutorial:

1. Download the fluent_icing_cht.zip file .

2. Unzip fluent_icing_cht.zip to your working directory.

3. The file, FLUENT-piccolo-ext.cas.h5, can be found in the folder.

4. Launch Fluent 2024 R2 on your computer.

5. Within the Fluent Launcher, select Solution.

6. Set Solver Processes to 8 or more under Parallel (Local Machine).

7. Click Start.

#### 1.5.3.2. Setup

1. Load the external flow case file.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p285_353.jpg)

File → Read → Case...

<!-- page: 286 -->

Select FLUENT-piccolo-ext.cas.h5 as the Case File within the Select File dialog and press OK.

2. Append the internal flow file FLUENT-piccolo-int.cas.h5.

Domain → Zones → Append → Append Case File...

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p286_354.jpg)

A Warning dialog will appear regarding zone id changes due to the case file being appended. Click OK to close this dialog.

**Warning**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p286_355.jpg)

Some zone ids have changed. Check the case setup to ensure the settings are correct before proceeding with the calculation.

OK

Next, append the solid case file FLUENT-piccolo-solid.cas.h5. Fluid, solid cell zones and their corresponding materials are now available in the Outline View.

<!-- page: 287 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p287_356.jpg)

**Note:**

Model parameters such as operating pressure, boundary conditions and material properties are already set in the .cas.h5 files as they are part of Piccolo Tube Anti-Icing in Wet Air Using Fluent in the Ansys FENSAP-ICE Tutorial Guide. You can review these settings to learn more about the simulation conditions.

3. Create the mesh interfaces between fluid and solid domains.

**Setup → Mesh Interfaces**

The thermal conditions will be exchanged between the three domains via non-conformal mesh connections formed by pairing the overlapping wall boundaries. Fluent can automatically select a pairing from a list of wall zones. The interfacing boundary zone names are prefixed with chtto facilitate this selection process. There are no constraints on what can be used as a prefix, and there is no necessity to use one. It is recommended that you use a similar naming strategy so that you can easily identify interfaced borders in your own simulations. Industrial scale simulations will almost certainly contain dozens of boundary zones where a naming approach like this can be useful.

Select all fluid-solid interface boundaries from the Wall list of Boundary Zones using the prefix cht- and click Create. Fluent will automatically pair and generate mesh interfaces. There are three Mesh Interfaces in this example:

<!-- page: 288 -->

• intf:01:cht-1-solid::cht-1-ext - Interface between external fluid and solid.

• intf:02:cht-2-solid::cht-2-int - First interface between internal fluid and solid.

• intf:03:cht-3-solid::cht-3-int - Second interface between internal fluid and solid.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p288_357.jpg)

<!-- page: 289 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p289_358.jpg)

The Console displays the percentage of matching area from both sides of the mesh interface. A decent mesh interface pair will show an exact or almost 100% area percentage.

Press Close to proceed to the next step.

**Note:**

If the original grid contains conformal coupled walls between fluid and solid domains, it is required to slit them into uncoupled walls first, then create non-conformal interfaces for Fluent Icing CHT simulation. This additional step can be done in Fluent console with TUI command: /mesh/modify-zones/slit-face-zone.

**4. Update the Reference Values.**

Physics → Reference Values

<!-- page: 290 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p290_359.jpg)

• In the Reference Values section, retain the following settings:

– pressure-far-field-ext-1 for Compute from.

– 1 for Area [m2].

– 1.341427 for Density [kg/m3].

– -33862.12 for Enthalpy [J/kg].

– 0.1603 for Length [m].

– 101325 for Pressure [Pa].

– 263.15 for Temperature [K].

– 51.02861 for Velocity [m/s].

– 1.667512e-05 for Viscosity [kg/(m s)].

– 1.4 for Ratio of Specific Heats.

– 300 for Yplus for Heat Tran. Coef.

– fluid-external for Reference Zone.

5. Specify the Solution Methods.

<!-- page: 291 -->

**Solution → Methods**

Solution Methods

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p291_360.jpg)

Pressure-Velocity Coupling

Scheme

Coupled

Flux Type

Rhie-Chow: distance based

Auto Select

**Spatial Discretization**

Gradient

Green-Gauss Cell Based

Pressure

Second Order

Density

Second Order Upwind

Momentum

Second Order Upwind

Turbulent Kinetic Energy

Second Order Upwind

Specific Dissipation Rate

Second Order Upwind

Energy

Second Order Upwind

**Pseudo Time Method**

Global Time Step

Warped-Face Gradient Correction

✓High Order Term Relaxation

Options...

Default

<!-- page: 292 -->

Select Global Time Step under Pseudo Time Method.

**Note:**

The CFL method can also be used for the air flow calculations and could lead to better convergence, depending on the case. When you apply this CHT setup on a different case, study both time integration methods to find out which leads to better and more stable convergence. You should look at the convergence of total heat flux monitors on boundaries of interest to gauge the performance of either method.

Although it is advised that Green-Gauss Node Based gradients be used in aero computations, Green-Gauss Cell Based gradients are employed in this case to avoid some oscillations in heat flow at the wall/symmetry plane intersection.

6. Create a new Flux Report at the CHT interfaces.

Solution → Report Definitions New → Flux Report → Total Heat Transfer Rate...

<!-- page: 293 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p293_361.jpg)

• In the Flux Report Definition dialog, retain the following settings:

– total-heat-transfer-rate for Name.

– intf:01:cht-1-solid::cht-1-ext-shadow for Boundaries.

**Note:**

This boundary will experience droplet impingement and runback water film outside of the wall surface while also experiencing strong conductive heating through solid metal. The heat exchange in this case becomes very intense. Therefore, it is more important to monitor this interface rather than others. The total heat transfer rate at the interface will be used to verify the convergence of CHT calculation. You are also encouraged to create your own reports that cater to your own simulation.

Retain all other default values and settings and press OK.

<!-- page: 294 -->

**7. Initialize the solution.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p294_362.jpg)

**Solution → Initialization → Hybrid Initialization**

Solution Initialization

Initialization Methods

Hybrid Initialization

Standard Initialization

More Settings...

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p294_363.jpg)

Initialize

• Select Hybrid Initialization under Initialization Methods.

• Click More Settings... to change Number of Iterations to 20.

8. Set your Run Parameters.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p294_364.jpg)

Solution → Run Calculation

<!-- page: 295 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p295_365.jpg)

Options

Loosely Coupled Conjugate Heat Transfer

Solution Processing

Data Sampling for Steady Statistics

Solution Advancement

Calculate

• In the Solid Time Scale section, retain the following setting:

**– 1 for Time Scale Factor**

Note:

Time Scale Factor can remain at 1 for the fastest rate of convergence but may need to be reduced as low as 0.01 for some cases that have a difficult time converging the air flow.

<!-- page: 296 -->

• In the Parameters section, retain the following setting:

– 600 for Number of Iterations.

Launch the run by clicking Calculate.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p296_366.jpg)

**Important:**

Verify the dry air solution before moving onto the wet air simulation. If needed, make any adjustments and re-calculate the solution until you are satisfied with the results.

**9. Save your solution.**

File → Write → Case & Data...

Save and name both case and data files as piccolo-dry-air and close Fluent.

Creating a Fluent Icing Project and Simulation

After validating results calculated in Fluent, the .cas/.dat files can both be imported into Fluent Icing for calculating wet air conditions.

1. Use the Fluent Launcher to start Ansys Fluent.

2. In the Fluent Launcher, set the Capability Level to Enterprise, then select Icing.

3. Set Parallel Processing Options to 8.

4. Click Start.

<!-- page: 297 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p297_367.jpg)

Alternatively, Fluent Icing can be opened using the icing (on Linux) or icing.bat (on Windows) file inside the fluent/bin/ folder.

5. Uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

Project → Workspaces → Options

Workspaces

Options

Use Custom Solver Launch Settings

Show Solution Workspace on Launch Enable Solution Workspace Graphics

**6. Create a new project file.**

File → New Project...

7. Enter piccolo-wet-air as the Project file name within the Select File dialog.

8. Select and import the piccolo-dry-air.cas.h5 input grid saved in the previous steps.

Project → Simulation → Import Case.

A New Simulation window will appear. Enter the Name of the New Simulation as piccolowet-air-cht, and check to enable Load in Solver. Click OK.

New Simulation

Name of the New Simulation

piccolo-wet-air-cht

Load in Solver

Import Airflow Solution (.dat)

Use Custom Solver Launch Settings

OK

Cancel

<!-- page: 298 -->

A new simulation folder will be created in the Project View, and the piccolo-dryair.cas.h5 file will be imported.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p298_368.jpg)

9. After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under piccolo-wet-air-cht (loaded).

<!-- page: 299 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p299_369.jpg)

10. The mesh is now displayed in the Graphics window to the right.

<!-- page: 300 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p300_370.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.84%20Piccolo%20CHT%20Mesh%20Display.jpg)

Figure 1.84: Piccolo CHT Mesh Display

11. Define the Simulation Type.

Setup

<!-- page: 301 -->

**Setup**

**©Simulation Type**

Airflow

√

Particles

√

Ice

√

CHT

Mesh Adaptation (Beta)

**©Icing Domain**

Fluid Cell Zones

1 selected [flui...

Reference Frame (Single Domain)

Case Settings

**©Global Settings**

CFF Output Files (Beta)

Plot Update Interval

1

Load Domain

Check Case

• In the Simulation Type section, retain the following setting:

Enable Airflow, Particles, Ice and CHT under Simulation Type.

• In the Icing Domain section, retain the following setting:

– fluid-external for Fluid Cell Zones.

**Note:**

Particle impingement and water film calculations are computed on the external domain only.

**– Case Settings for Reference Frame (Single Domain).**

• Click Load Domain to load the icing domain into the icing solver. Save your case.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p301_372.jpg)

Project → Simulation → Save Case

**Note:**

Only after pressing Load Domain can the solver identify the icing domain. A window will appear informing you that the current grid has a changed topology. Icing computations will be performed on the chosen subdomain. Click OK. It's also a

<!-- page: 302 -->

good idea to save the case after choosing an icing domain so that this information is saved in the Fluent case file.

12. Set the Airflow properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p302_373.jpg)

**Setup → Airflow**

| 回< Airflow |  |
|---|---|
| OGeneral |  |
| Airflow Solver | Fluent |
| Reference Conditions |  |
| Characteristic Length [m] | 0.1603 |
| Speed [m/s] | 51.03 |
| Temperature [K] | 263.15 |
| Pressure [Pa] | 101325 |
| Mach Number | 0.1569 |
| Reynolds Number | 6.58e+5 |
| Total Temperature [K] | 264.446 |
| ©Direction |  |
| Vector Mode | Cartesian components |
| X Velocity [m/s] | 51 |
| Y Velocity [m/s] | 0 |
| Z Velocity [m/s] | 0 |

• In the General section, retain the following setting:

– Fluent for Airflow Solver.

• In the Reference Conditions section, retain the following settings:

– 0.1603 for Characteristic Length [m].

– 51 for Speed [m/s].

– 263.15 for Temperature [K].

– 101325 for Pressure [Pa].

• In the Direction section, retain the following settings:

– Cartesian components for Vector Mode.

<!-- page: 303 -->

– 51 for X Velocity [m/s].

– 0 for Y Velocity [m/s].

– 0 for Z Velocity [m/s].

13. Set the Fluent properties of the simulation.

**Setup → Fluent**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p303_374.jpg)

• In the Solver section, retain the following setting:

– Pressure-based for Type.

• In the Models section, retain the following settings:

– Enable Energy.

– K-Omega 2-eqn for Turbulence.

– SST for k-omega Model.

– Enable Viscous Heating.

– Enable Turb. Production Limiter.

• In the Materials section, retain the following setting:

– Case settings for Fluid.

14. Set the Particles properties of the simulation.

<!-- page: 304 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p304_375.jpg)

Setup → Particles

• In the General section, retain the following settings:

– Continuous for Particles Solver.

• In the Type section, retain the following settings:

– Enable Droplets and Vapor.

Note:

It is highly recommended to enable vapor for more accurate computation of local vapor pressure. Vapor pressure is critical to evaporative heat flux calculation, which is an important term in water film transport equations.

**15. Set the Droplets properties of the simulation.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p304_376.jpg)

Setup → Particles → Droplets

<!-- page: 305 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p305_377.jpg)

• In the Droplet Conditions section, retain the following settings:

– 0.001 for LWC [kg/m3].

– 20 for Droplet Diameter [microns].

– 1000 for Water Density [kg/m3].

– Disable SLD.

– Disabled for Appendix Conditions.

• In the Particles Distribution section, retain the following setting:

– Monodispersed for Particles Distribution.

• In the Model section, retain the following setting:

– Water for Droplet Drag Model.

16. Set the Vapor properties of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p305_378.jpg)

Setup → Particles → Vapor

Relative Humidity [%]

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p305_379.jpg)

Relative Humidity

100

Turbulent Schmidt Number

0.7

<!-- page: 306 -->

• In the Conditions section, retain the following settings:

– Relative Humidity for Vapor Initialization.

– 100 for Relative Humidity [%]

• In the Model section, retain the following setting:

– 0.7 for Turbulent Schmidt Number.

17. Set the Ice properties of the simulation.

**Setup → Ice**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p306_380.jpg)

• In the Ice Accretion Conditions section, retain the following settings:

– 0.9 for Recovery Factor.

– Disable Specify Icing Air Temperature.

– 100 for Relative Humidity.

• In the Model section, retain the following settings:

– Glaze for Icing Model.

– Disable Beading.

• In the Conditions section, retain the following settings:

– Constant for Ice Density Type.

– 917 for Constant Ice Density [kg/m3].

<!-- page: 307 -->

**18. Set the Boundary Conditions of the simulation.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p307_381.jpg)

**Setup → Boundary Conditions → Inlets**

**Note:**

The inlet boundary conditions are the same as the initial conditions. Therefore, no changes are required here.

19. Set the Solution properties of the simulation.

**Solution → Particles**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p307_382.jpg)

Calculate

Reset

• In the Run Settings section, retain the following setting:

– 120 for Number of Iterations.

• In the Solver section, retain the following settings:

<!-- page: 308 -->

– 50 for CFL.

– 1e-5 for Artificial Viscosity Coef.

– 1e-6 for Residual Cut-Off.

– 1e-6 for Change in Total Beta.

• In the Initialization section, retain the following settings:

– The Velocity settings will be set to From Airflow conditions. The settings imported under the Airflow panel will be used.

– Disable Dry Initialization.

• In the Monitors section, retain the following settings:

– Enable Total Beta.

– Enable Change in Total Beta.

– Disable Mass Deficit.

– Disable Vapor Condensation.

Solution → Ice

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p308_383.jpg)

– In the Time section, retain the following setting:

→ 30 for Total Time of Ice Accretion [s].

<!-- page: 309 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p309_384.jpg)

**→ Enable Automatic Time Step.**

**Note:**

The icing total time entered here is not the anti-icing CHT simulation total time. Anti-icing simulations are steady-state calculations that aim to achieve thermal equilibrium. Because ICE3D is a transient solver, it takes some time to build the water film distribution for each CHT iteration. The total icing duration entered here is intended to assist ICE3D in reaching a steady-state solution within each CHT iteration.

**20. Launch the simulation.**

**Solution → Particles → Calculate**

A New run window will appear. Set the Name of the new run to droplets-vapor.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p309_385.jpg)

Once droplets-vapor is complete, follow the steps below.

**Solution → Ice → Calculate**

A New run window will appear. Set the Name of the new run to ice.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p309_386.jpg)

Once ice is complete, follow the steps below.

<!-- page: 310 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p310_387.jpg)

**Solution → CHT**

**Note:**

Before running CHT, ensure that the Airflow, Particles, and Ice have completed successfully.

©Control

Equations Number of CHT Loops Iterations per CHT Loop

Full Navier-Stokes

©Output Output Interval

5

Calculate

Reset

• In the Control section, retain the following settings:

– Full Navier-Stokes for Equations.

– 30 for Number of CHT Loops.

– 10 for Iterations per CHT Loop.

• In the Output section, retain the following setting:

– 5 for Output Interval.

Solution → CHT → Calculate

A New run window will appear. Set the Name of the new run to cht-wet-air.

New run

2

×

Name of the new run

cht-wet-air

OK

Cancel

Once the computation is complete, the solution files will be written inside the new run directory:

<!-- page: 311 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p311_388.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p311_389.jpg)

**• piccolo-wet-air-cht**

– droplet-vapor

– ice

– cht-wet-air

#### 1.5.3.3. Solution

1. Verify droplet and vapor solutions within Viewmerical

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.85%20Liquid%20Water%20Content%20and%20Vapor%20Pressure.jpg)

Figure 1.85: Liquid Water Content and Vapor Pressure

2. You can also use Viewmerical to view the ice cover.

Project View → ice → Ice View Results With... → Viewmerical

When prompted, click Ice solution to view the ice solution on the walls.

View Ice

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p311_391.jpg)

Select the view type

Ice solution

Ice cover

Cancel

<!-- page: 312 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.86%20CH.jpg)

Figure 1.86: CH

3. The convergence of the CHT computation can be analyzed using convergence and monitor plots. The residual curves show periodic rise in the convergence history, which indicates the starting of each CHT loop. Once the CHT computation completes, the convergence curves gradually becomes flat. The total heat transfer rate, maximum and minimum temperature at CHT interfaces are all stabilized approaching the end of computation. From the Project View on the left of the panel, each saved intermediate solution is available and can be viewed by right-clicking the object.

<!-- page: 313 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.87%20CHT%20Convergence%20and%20Monitor%20Plots.jpg)

Figure 1.87: CHT Convergence and Monitor Plots

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p313_394.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p313_395.jpg)

4. View the final ice solution.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p313_396.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图1.88%20Final%20ice%20Solution.jpg)

Figure 1.88: Final ice Solution

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p313_398.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p313_399.jpg)

<!-- page: 314 -->

Verify the film thickness, instantaneous ice growth rate, and wall temperature. The anti-icing power has led to a running wet condition at the leading edge. Some ice residual is seen at the unprotected zone due to frozen of runback water.

#### 1.5.4. Summary

This tutorial demonstrated Fluent Icing's CHT anti-icing capability on an aircraft wing’s hot-air piccolo tube system.

<!-- page: 315 -->

## Chapter 2: Fluent Aero Tutorials

The following sections of this chapter are:

2.1. Computing Aerodynamic Coefficients on an ONERA M6 Wing at a Range of Angles of Attack

2.2. Computing Aerodynamic Coefficients and Wall Heat Flux on a Re- Entry Capsule at Different Altitudes in Earth and Mars Atmospheres Using Mixtures

2.3. Introduction to Aircraft Component Groups and Computing Aerodynamic Coefficients on an Aircraft at Different Flight Altitudes and Engine Regimes

2.4. Computing Aerodynamic Coefficients on an Aircraft Horizontal Tail Wing in a Wind Tunnel Domain at Different Mass Flow Rates

2.5. Fluent Aero AET – Creating a VBM Input File for Blade Sections

### 2.1. Computing Aerodynamic Coefficients on an ONERA M6 Wing at a Range of Angles of Attack

#### 2.1.1. Part 1: Using the Fluent Aero GUI and Post Processing

#### 2.1.1.1. Introduction

The objective of this tutorial is to use Fluent Aero to obtain lift, drag and moment coefficients on an ONERA M6 swept wing geometry at a range of angles of attack. This part of the tutorial will focus on using the Fluent Aero GUI to complete the setup, calculation and post processing of the multiple design points in the simulation.

Download the fluent_aero_tutorial.zip file .

Unzip fluent_aero_tutorial.zip to your working directory.

Extract the oneram6-wing.msh.h5 file and the reference_data folder for this tutorial. The reference_data folder contains several .csv formatted text files. Their content will be compared to the CFD results of the current calculation. The reference data files are provided for demonstration purposes only.

The oneram6-wing.msh.h5 file contains a grid of an ONERA-M6 swept wing that is an all-poly mesh and consists of 478,848 nodes, and 114,219 cells. This is a very coarse grid. Its purpose is to ease calculation time and resources while demonstrating the most common features of Fluent Aero. Four layers of prisms are grown off the wing’s wall boundaries and are used to capture the boundary layer. This number is insufficient if the goal is to obtain precise and accurate solutions. The limits of the computational domain are defined by a hemispherical boundary that acts as a pressure-farfield, and a flat circular boundary defined as a symmetry plane in the Z direction. This mesh follows the Freestream domain type requirements of a Fluent Aero simulation. For a Freestream domain type, the external boundary of the domain should be defined with a pressure-

<!-- page: 316 -->

far-field zone, and can optionally include a connected pressure-outlet zone. Refer Freestream or WindTunnel Domain Type Requirements for more information.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.2%20Boundary%20Surface%20Mesh%20of%20the%20ONERA%20M6%20Domain.jpg)

Figure 2.2: Boundary Surface Mesh of the ONERA M6 Domain

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p316_401.jpg)

#### 2.1.1.2. Launching Fluent Aero and setting up the simulation

1. Launch Fluent 2024 R2 on your computer. On the Fluent Launcher panel, set the Capacity Level to Enterprise. Then select Aero. Set the number of Solver Processes to 4-8. Click Start.

Alternatively, Fluent Aero can be opened using the aero (on Linux) or aero.bat (on Windows) file inside the fluent/bin/ folder.

2. In the Fluent Aero workspace, go to the Project ribbon. Click Workspaces → Options, and make sure to uncheck Use Custom Solver Launch Settings, Show Solution Workspace on Launch, and Enable Solution Workspace Graphics.

<!-- page: 317 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p317_402.jpg)

3. In the Project ribbon panel, select Project → New… and enter Fluent_Aero_Tutorial_01 to create a new project folder.

4. In the Project ribbon, select Simulation → New Aero Workflow, and browse to and select the oneram6-wing.msh.h5 file. A New Simulation window will appear. Enter the Name of the New Simulation as oneram6-aoa-exploration, and check Load in Solver. Click OK.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p317_403.jpg)

The case file will open and a background solver session will load. A new simulation folder will be created in your project folder. Fluent Aero will convert the .msh.h5 grid file to a .cas.h5 format case file and the latter will be imported in the simulation folder as oneram6- wing.cas.h5.

After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under oneram6_aoa_exploration (loaded).

<!-- page: 318 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p318_404.jpg)

While importing, Fluent Aero will search for and find the pressure-far-field zone that defines the external boundary of the domain. If present, this will cause Fluent Aero to determine that this case is using a Freestream domain type, and the following message will be reported in the Console.

5. In the Outline View window, click Geometric Properties. A Properties - Geometric Properties window appears below the Outline View window. At the top of this new properties window, notice that the Domain Type has been automatically set to Freestream.

Define the orientation of the geometry within the computational domain, which will be used to compute the aerodynamic forces.

<!-- page: 319 -->

| < Properties - Geometric Properties |  |
|---|---|
| Domain Type | Freestream |
| Domain Dimension | 3D |
| Lift Direction at AoA = 0 Degrees | Y+ |
| Drag Direction at AoA = 0 Degrees | X+ |
| Pitching Moment Direction | Z- |
| Moment Center: X Position [m] | 0.2 |
| Moment Center: Y Position [m] | 0 |
| Moment Center: Z Position [m] | 0 |
| Reference Length [m] | 0.646 |
| Reference Area [m^2] | 0.748827 |
| Compute Projected Area | √ |

• Set Domain Dimension to 3D.

• Set Lift Direction at AoA = 0 Degrees to Y+.

• Set Drag Direction at AoA = 0 Degrees to X+.

• Set the Moment Center X, Y and Z Position [m] to 0.2, 0, and 0, respectively.

• Set the Reference Length [m] to 0.646, which corresponds to the mean chord length.

• Set the Reference Area [m^2] to 0.748827.

Alternatively, the reference area can be computed by enabling the Compute Projected Area option. A Projected Surface Areas dialog will appear. Set the Projection Direction to Y and select all wall surfaces. Click the Compute button and then click the Use as Ref. Area button to copy the computed area to the Reference Area [m^2] box.

<!-- page: 320 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p320_405.jpg)

6. In the Setup tree, go to Airflow Physics. A Properties – Airflow Physics window appears below the Outline View window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p320_406.jpg)

• In the Solver section:

– Set Type to Density based.

• In the Models section:

– Set Viscous to K-Omega SST.

– Set Reactions to Disabled.

– Set Two Temperature to Disabled.

– Set Knudsen Number Criterion to Disabled.

<!-- page: 321 -->

• In the Materials section:

– Set Air Properties to Air default.

7. In the Setup tree, go to Simulation Conditions. In the Properties – Simulation Conditions window, go to Flight Conditions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p321_407.jpg)

• In the Flow Speed section,

<!-- page: 322 -->

– Set Parameter to Mach.

– Set Distribution to Constant.

– Set the Mach Number to 0.65.

• In the Flow Direction section,

– Set Parameter to AoA.

– Set Distribution: Angle of Attack to Uniform.

– Set the Minimum Angle of Attack [deg] to 0.

– Set the Maximum Angle of Attack [deg] to 15.

– Set the Number of Points to 7.

• In the Pressure and Temperature section,

– Set Parameter to Static.

– Set Distribution: Pressure to Constant.

– Set the Atmospheric Static Pressure [Pa] to 80000.

– Set Distribution: Temperature to Constant.

– Set the Atmospheric Static Temperature [K] to 275.

• In the Turbulence section:

– Set Parameter to Intensity and Viscosity Ratio.

– Set both Distribution: Turbulent Intensity and Distribution: Turbulent Viscosity Ratio to Constant.

– Set Turbulent Intensity [%] to 0.08.

– Set Turbulent Viscosity Ratio to 1e-5.

• In the Wall Conditions section:

– Enable Apply to All Walls.

– In the Thermal Conditions section:

→ Set Parameter to Heat Flux.

→ Set Distribution to Constant.

→ Set Heat Flux [W/m2] to 0.

An Input:Design Points table will be created in the Graphics window on the right-hand side of the user interface. This table shows all the design points that will be simulated. The initial

<!-- page: 323 -->

status of each design points (DP) has been set as Needs Update. The status can be set as Do Not Update if you decide not to update one or several design points. In this tutorial, you will keep all design points as Needs Update.

Figure 2.3: Initial Input:Design Points Table

| Input:Design PointsFilter Filter Text |  |  |
|---|---|---|
| DP | Angle of Attack [deg] | Status |
| 1 | 0 | Needs Update 4 |
| 2 | 2.5 | Needs Update 4 |
| 3 | 5 | Needs Update 4 |
| 4 | 7.5 | Needs Update 4 |
| 5 | 10 | Needs Update 4 |
| 6 | 12.5 | Needs Update 4 |
| 7 | 15 | Needs Update 4 |

8. Go to Component Groups. Two default Component Groups have been created after the simulation is loaded.

• The Freestream group contains the pressure-far-field zone that defines the external boundary of the domain and is where the freestream atmospheric flight conditions for each design point are defined as boundary conditions.

• The Other group contains the remainder of the boundary zones which are the walls of the oneram6 wing geometry and the symmetry plane of the simulation domain.

| Component Groups Freestream farfield Other symmetry wing_bot |
|---|

9. In the Outline View, go to Solution → Files. This step allows you to control the output files written per design point. Keep the default options.

<!-- page: 324 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p324_408.jpg)

10. Under Solve, keep the default number of Iterations of 1000. Keep both Convergence Settings and Convergence Criteria as Default.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p324_409.jpg)

11. Click the Update button at the bottom of the Properties - Solve panel.

The calculation will start, and the first design point, DP-1, featuring the minimum Angle of Attack, will be simulated. A Convergence window will appear in place of the Graphics window and display the residuals and monitors for DP-1.

Design point DP-1 will calculate until the total Iterations (1000) or the Residuals Convergence Cutoff (1e-5) and Aero Coeff Conv. Cutoff (2e-5) are reached, whichever comes first. In this example, DP-1 will calculate for about 350 iterations. At that point, the Angle of Attack will be updated for the next design point and the calculation will resume. This process repeats until all design points are simulated.

Moreover, in the Project View, a Results folder will be created after the calculation starts. A folder for each design point along with an associated case file, data file, and convergence file will appear inside the Results folder.

12. Examine the simulation's convergence history in the Convergence window, which is located on the right side of your screen. Set the Dataset to DP-1 and the Curve to Residuals, to view

<!-- page: 325 -->

the continuity, x-, y-, z-velocity, energy, and turbulence residuals for the first design point. You can left-click a residual curve to show the iteration number and the corresponding residual value. Here, the residual y-velocity at iteration 1000 is shown and equals to 5.90306e-8. The calculation has ended after reaching the maximum number of iterations.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.4%20Convergence%20of%20Residuals%20for%20Design%20Point%201.jpg)

Figure 2.4: Convergence of Residuals for Design Point 1

**Note:**

While all residuals in the image above meet the residual convergence cutoff criterion of 1e-5, it is still recommended for you to investigate your solutions to ensure that appropriate convergence levels have been achieved and that convergence remains stable. A residual convergence cutoff of 1e-5 may be appropriate for some cases, but not for others, and therefore care should be taken when selecting this value. If a stricter convergence criterion is required, you can go to Solve, change Convergence Criteria to Custom and set a lower value (1e-6 for example) next to Residuals Convergence Cutoff.

In the Convergence window, set Curve to drag-coefficient. The evolution of the drag coefficient for DP-1 will be displayed. Left-click the last iteration of the drag-coefficient plot, to show the drag coefficient value.

<!-- page: 326 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.5%20Convergence%20History%20of%20the%20Drag%20Coefficient%20for%20Design.jpg)

Figure 2.5: Convergence History of the Drag Coefficient for Design Point 1

When the calculation of DP-1 is complete, the status column in row 1 of the Input:Design Points table will be set to Updated, and the calculation of DP-2 will begin.

13. After all the design points have been updated, the status of the Input:Design Points table will be set to Updated for all the design points.

Figure 2.6: Input:Design Points Table after Calculation

| Input:Design PointsFilter Filter Text |  |  |
|---|---|---|
| DP | Angle of Attack [deg] | Status |
| 1 | 0 | Updated 4 |
| 2 | 2.5 | Updated 4 |
| 3 | 5 | Updated 4 |
| 4 | 7.5 | Updated 4 |
| 5 | 10 | Updated 4 |
| 6 | 12.5 | Updated 4 |
| 7 | 15 | Updated 4 |

<!-- page: 327 -->

#### 2.1.1.3. Post Processing

1. A Results node will be displayed in the Outline View tree after the simulation starts. The Results node contains a Simulation and a Design Point sub-components.This allows you to quickly post-process design point solutions, by obtaining aerodynamic coefficient plots, creating contour plots of solution fields, comparing solution fields to experimental data, and more.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p327_412.jpg)

2. Go to the Simulation node. This node provides a comprehensive view of aerodynamic coefficients across all design points. The first element in the Simulation node is Tables. In the current tutorial, 4 different Tables will be created automatically in the Graphics window area when the calculation is complete.

Click the Table:Summary, Table:Coefficients, Table:Forces and Table:Residuals tabs at the bottom of the Graphics window to reveal each table.

<!-- page: 328 -->

• Table:Summary summarizes the flight conditions and convergence information for each design point. In the current simulation, most design points have met or partially met the convergence criteria.

**Note:**

Depending on the number of CPUs used to calculate the design points, there may be some differences in the convergence achieved.

Figure 2.7: Summary Table of the Flight Conditions and Convergence Information

| Table:Summary @<Filter Filter Text |  |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|---|
| DP | Mach | AoA [deg] | AoS [deg] | P [Pa] | T[K] | Reynolds | Avg Coeff Conv | Avg Residual | Conv Criteria Met? |
| 1 | 0.65 | 0.0 | 0.0 | 80000.0 | 275.0 | 8.1975e+06 | 1.1938e-10 | 2.6700e-08 | yes |
| 2 | 0.65 | 2.5 | 0.0 | 80000.0 | 275.0 | 8.1975e+06 | 1.6338e-05 | 1.6503e-07 | yes |
| m | 0.65 | 5.0 | 0.0 | 80000.0 | 275.0 | 8.1975e+06 | 1.8096e-05 | 4.4116e-07 | yes |
| 4 | 0.65 | 7.5 | 0.0 | 80000.0 | 275.0 | 8.1975e+06 | 1.0210e-05 | 1.7202e-06 | yes |
| 5 | 0.65 | 10.0 | 0.0 | 80000.0 | 275.0 | 8.1975e+06 | 9.0850e-06 | 1.7630e-06 | yes |
| 6 | 0.65 | 12.5 | 0.0 | 80000.0 | 275.0 | 8.1975e+06 | 1.4563e-06 | 1.7380e-05 | partially |
| 7 | 0.65 | 15.0 | 0.0 | 80000.0 | 275.0 | 8.1975e+06 | 6.9341e-06 | 4.6121e-05 | partially |

Table:Coefficients contains lift and drag coefficients calculated in wind-fixed coordinate systems, as well as yaw, pitching, and rolling moment coefficients calculated in body-fixed coordinate systems, which are highlighted in gray. Display Aero Forces in the Properties - Tables panel can also be changed to show forces and moments in the body-fixed, wind-fixed, or both coordinate systems at the same time. The convergence of the lift and drag coefficients is measured by the Cl Conv. and Cd Conv. columns. These are used to determine whether or not the convergence criteria have been met. The maximum value of the convergence of the yaw, pitching, and rolling moments is shown in the last column, Max. Cm Conv..

Figure 2.8: Results Table of Aerodynamic Coefficients

| Table:Coefficients <Filter Filter Text |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|
| DP | Cl | Cd | Cm-y | Cm-p | Cm-r | Cl Conv. | Cd Conv. | Max. Cm Conv. |
| 1 | -1.3094e-07 | 1.0042e-02 | -1.4603e-03 | -9.1243e-06 | 2.5324e-05 | 5.8379e-12 | 2.3292e-10 | 2.2516e-07 |
| 2 | 1.8070e·01 | 1.3071e-02 | 5.3917e·03 | -7.3312e-02 | 1.4832e-01 | 1.2720e·05 | 1.9957e·05 | 1.9212e·05 |
| 3 | 3.4938e-01 | 2.3934e-02 | 2.0877e-02 | -1.3641e-01 | 2.8279e·01 | 1.7005e-05 | 1.9187e-05 | 3.3084e-05 |
| 4 | 4.9575e-01 | 4.9224e-02 | 2.8124e-02 | -1.9176e-01 | 3.9596e-01 | 2.1204e·06 | 1.8300e·05 | 1.0880e·04 |
| 5 | 6.1077e·01 | 9.3045e-02 | 1.8947e-02 | -2.4473e-01 | 4.6614e-01 | 1.6182e-05 | 1.9876e·06 | 8.8092e·05 |
| 6 | 6.7818e-01 | 1.4221e-01 | 1.2321e-02 | -2.8406e-01 | 4.9120e-01 | 2.7424e-07 | 2.6384e-06 | 5.6587e-05 |
| 7 | 7.2081e-01 | 1.8982e-01 | 9.9334e-03 | -3.1819e-01 | 5.1802e·01 | 2.7861e-06 | 1.1082e-05 | 4.0637e-04 |

• Table:Forces contains the lift, drag and moment forces. Coefficients, lift, and drag forces are computed in the wind-fixed coordinate system, while moment forces are computed in the body-fixed coordinate system.

<!-- page: 329 -->

Figure 2.9: Results Table of Aerodynamic Forces

| Table:ForcesFilter 4 Filter Text |  |  |  |  |  |
|---|---|---|---|---|---|
| DP | Lift [N] | Drag [N] | Mom. Yaw [N m] | Mom. Pitch [N m] | Mom. Roll [N m] |
| 1 | -2.3188e-03 | 1.7782e+02 | -1.6705e+01 | -1.0438e-01 | 2.8970e-01 |
| 2 | 3.2000e+03 | 2.3146e+02 | 6.1680e+01 | -8.3868e+02 | 1.6968e+03 |
| 3 | 6.1870e+03 | 4.2385e+02 | 2.3883e+02 | -1.5605e+03 | 3.2350e+03 |
| 4 | 8.7791e+03 | 8.7170c+02 | 3.2173e+02 | -2.1937e+03 | 4.5297e+03 |
| 5 | 1.0816e+04 | 1.6477c+03 | 2.1674e+02 | -2.7996e+03 | 5.3326e+03 |
| 6 | 1.2010e+04 | 2.5184e+03 | 1.4095e+02 | -3.2496e+03 | 5.6193e+03 |
| 7 | 1.2765e+04 | 3.3615e+03 | 1.1364e+02 | -3.6400e+03 | 5.9260e+03 |

• Table:Residuals shows the final residuals as well as the number of iterations run for each design point.

Figure 2.10: Results Table of Final Residuals

| Table:Residuals @<Filter Filter Text |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|
| DP | iteration | continuity | x-velocity | y-velocity | z-velocity | energy | k | omega |
| 1 | 1000 | 3.8048e-08 | 3.9980e-08 | 5.9631e-08 | 1.2226e-08 | 3.6494e-08 | 3.9928e-10 | 1.2373e-10 |
| 2 | 303 | 1.1216e-07 | 2.0469e-07 | 2.1913e-07 | 1.7912e-07 | 1.1416e-07 | 2.8425e-07 | 4.1699e-08 |
| m | 262 | 2.4607e-07 | 5.0572e-07 | 7.1942e-07 | 4.0485e-07 | 2.6075e-07 | 8.4718e-07 | 1.0412e-07 |
| 4 | 330 | 2.5027e-07 | 7.4572e-07 | 3.4702e-07 | 2.6421e-07 | 2.5117e-07 | 9.5258e-06 | 6.5702e-07 |
| 5 | 945 | 2.0923e-07 | 6.7777e·07 | 3.4126e-07 | 2.5062e-07 | 2.1135e-07 | 9.9507e·06 | 7.0035e-07 |
| 6 | 1000 | 1.7889e-08 | 3.6063e-08 | 2.0353e-08 | 8.3445e-09 | 1.7663e-08 | 9.7713e-05 | 2.3847e-05 |
| 7 | 1000 | 7.3626e-07 | 2.2482e-06 | 8.7408e-07 | 8.1373e-07 | 7.5130e-07 | 2.5775e·04 | 5.9675e-05 |

3. Based on the convergence status, you can continue to calculate selected design points from the current results. Although the convergence criteria have been partially met for design points 6 and 7, which have high angle of attacks, the average residual and the residual of aerodynamic coefficients are very low. The aerodynamic forces plateaued after 600 iterations, as shown in Figure 2.11: Convergence History of the Lift Coefficient for Design Point 7 (p. 310) and Figure 2.12: Convergence History of the Drag Coefficient for Design Point 7 (p. 310).

<!-- page: 330 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.11%20Convergence%20History%20of%20the%20Lift%20Coefficient%20for%20Design.jpg)

Figure 2.11: Convergence History of the Lift Coefficient for Design Point 7

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.12%20Convergence%20History%20of%20the%20Drag%20Coefficient%20for%20Design.jpg)

Figure 2.12: Convergence History of the Drag Coefficient for Design Point 7

<!-- page: 331 -->

4. Click Graphs in the Outline View to show the plots of the aerodynamic coefficients defined in Fluent Aero. At the bottom of the Properties - Graphs window, click Plot Coefficients.

An X- Y plot of lift coefficient (Cl) vs. design point (DP) will appear in the Graphics window. The drag and moment coefficients can be shown by selecting Cd and Cm-r/y/p from the Curve selection drop-down list.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.13%20Lift%20Coefficient%20vs.%20Design%20Point.jpg)

Figure 2.13: Lift Coefficient vs. Design Point

| Graphics | Convergence | Input:Design Points | Table:Summary | Table:Coefficients | Table:Forces | Table:Residuals | Table:Custom Outputs | Graphs |
|---|---|---|---|---|---|---|---|---|
|  |  |  |  |  |  |  |  |  |

<!-- page: 332 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.14%20Drag%20Coefficient%20vs.%20Design%20Point.jpg)

Figure 2.14: Drag Coefficient vs. Design Point

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.15%20Pitching%20Moment%20Coefficient%20vs.%20Design%20Point.jpg)

Figure 2.15: Pitching Moment Coefficient vs. Design Point

<!-- page: 333 -->

Click the Plot Drag Polar button. An X-Y plot of Lift Coefficient (Cl) vs. Drag Coefficient (Cd) will appear in the Graphics window. Alternatively, you can simply change Dataset to Drag Polar from the Graphics window to show the drag polar plot.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.16%20Lift%20Coefficient%20vs.%20Drag%20Coefficient.jpg)

Figure 2.16: Lift Coefficient vs. Drag Coefficient

5. Click the Plot Other Variables button. An X-Y plot AoA vs. DP will appear in the Graphics window. Select Cl from the Curve drop-down. There is an […] option button located on the right of the Dataset All Variables drop-down. This button can be used to modify some of the plot settings and export the plot to the disk. Click […] the option button and select Plot settings → X Axis → Plot by specified variable... to change the x variable to AoA. The plot of the lift coefficient vs the angle of attack will be shown.

Figure 2.17: Option to Modify Plot Settings

| Dataset | All Variables 4 |  |  |  |
|---|---|---|---|---|
| Plot settings | Y Axis |  |  |  |
| a Curve |  | Reload | X Axis | Auto range |
|  |  | Save to PNG | Add File | Custom range |
|  |  |  |  |  |
|  |  | Save to PDF | Add to plot | Gridlines... |
|  |  | Save to SVG | Set curve type... | Label format... |
|  |  |  |  |  |
|  |  |  | Set curve color... | Plot by specified variable... |
|  |  |  | Set Title |  |

<!-- page: 334 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.18%20Lift%20Coefficient%20vs%20Angle%20of%20Attack.jpg)

Figure 2.18: Lift Coefficient vs Angle of Attack

6. In the Properties – Graphs window, you can load and plot a reference dataset to compare with the simulation results by using the Plot Ref. Data function. To compare the Cl vs AoA curve from simulation with a reference data, set Dataset to All Variables and Curve to Cl from the Graphs plot window. Ensure that AoA is the x-axis variable. Click Plot Ref. Data. A file browser will appear. For this tutorial, you will use the results from a finer mesh to demonstrate this functionality. Browse to the reference_data folder inside the tutorial folder and select the ref-onera-wing-Cl-vs-AoA.csv file. The reference data will be loaded to the Cl curve.

**Note:**

The reference file should contain row data separated by commas. The first line contains the x- and y- axis names of the plot that you want to compare to. The remaining lines contain the data values you would like to plot. The format of the file used here is shown in the image below:

<!-- page: 335 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.19%20Comparing%20a%20Reference%20Dataset%20to%20the%20Lift%20Coefficient.jpg)

Figure 2.19: Comparing a Reference Dataset to the Lift Coefficient Curve

7. You will now go to the Design Point (DP-# Loaded) section. This section is used to visualize graphics results such as contours, vectors, pathlines, XY plots and scenes for a specific design point in the graphics window. After creating these graphics objects, you can easily replicate them for the remaining design points with a single click. From the Properties – Design Point (DP-# Loaded) panel,

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p335_421.jpg)

• Set Design Point to Load to 4

• Click Load Design Point command to load the solution file of design point 4.

<!-- page: 336 -->

8. Go to Surfaces node to create lines located upstream of the wing tip to be used for creating pathlines in a later step.

Create a new line.

Results → Design Point → Surfaces → New → Line

A line type object line-1 appears under Surfaces.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p336_422.jpg)

Set the following settings for line-1 in the Properties – line-1 panel.

• In the First Point section:

– Set X [m] to -0.2.

– Set Y [m] to 0.2.

– Set Z [m] to 1.

• In the Second Point section:

– Set X [m] to -0.2.

– Set Y [m] to -0.5.

– Set Z [m] to 1.

<!-- page: 337 -->

| Properties - line-1 |  |
|---|---|
| Name | line-1 |
| Save Image |  |
| ©Line Settings |  |
| ©First Point |  |
| X[m] | -0.2 |
| Y[m] | 0.2 |
| Z [m] | 1 |
| Second Point |  |
| X [m] | -0.2 |
| Y [m] | -0.5 |
| Z [m] | 1 |

Create another new line. A line type object line-2 appears under surfaces. When creating line-2, follow the same steps as above using the settings in the following image.

| 回< Properties - line-2 |  |
|---|---|
| Name | line-2 |
| Save Image |  |
| ©Line Settings ©First Point |  |
| X [m] | -0.2 |
| γ [m] | 0.2 |
| Z [m] | 1.1 |
| ©Second Point |  |
| X [m] | -0.2 |
| Y [m] | -0.5 |
| Z [m] | 1.1 |
|  |  |

9. Create two wing crossing planes which will be used to create contours.

Results → Design Point → Surfaces → Create Multiple Planes

<!-- page: 338 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p338_423.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p338_424.jpg)

In the Create Multiple Planes dialog box:

• Set Name Format to plane-z={z:+.2f}.

• Set Number of Planes to 2.

• Set Option to Point and Normal.

• Set Normal Specification to Normal to Z-Axis.

• Set Spacing [m] to 0.5.

• In the Point on First Plane section:

→ Set X [m] to 0.

→ Set Y [m] to 0.

→ Set Z [m] to 0.05.

When you're finished, click Create. Two planes now appear under Surfaces. The first plane is located near the wing root and the other closer to the mid span of the wing.

<!-- page: 339 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p339_425.jpg)

10. Select Contours under Graphics. There are two methods to create a contour. One way is to right-click on Contours, select New… and then specify the contour properties. Alternatively, you can predefine the properties from the Properties - Contours panel before creating the contour:

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p339_426.jpg)

Results → Design Point → Graphics → Contours

• Set Surfaces to Selected Surfaces.

• Set Select Surfaces to plane-z=+0.05.

• Set Field to Mach Number.

• Disable Auto-Compute Range.

• Set Minimum Value and Maximum Value to 0.3 and 1 respectively.

• In the Color Map section:

<!-- page: 340 -->

– Enable Visible.

– Set Color Map to split-bgr-modern-white.

– Disable Automatically Skip Labels.

– Set Skip to 15.

• Click Plot to create and display the contour in the Graphics window. A contour-1 node now appears under Contours.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p340_427.jpg)

Contours

contour-1

• You will further adjust certain settings of contour-1. Select contour-1 under Contours and from the properties panel that appears:

<!-- page: 341 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p341_428.jpg)

**– Change Name to mach-z005.**

Enable the Save Image option to save the current contour image when executing the Save Current DP Images or Save All DPs Images command.

Go to the Graphics window and adjust the perspective view and position of the contour to your preference. From the Outline View, right click on mach-z005 and select Save View command. This will save the current view as aero-view-mach-z005 under the View option in the properties panel.

<!-- page: 342 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p342_429.jpg)

You can further adjust the remaining contour settings for mach-z005 in the properties panel. In the current example, we will keep the remaining settings on the properties panel.

• Click Display to update the contour in the Graphics window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p342_430.jpg)

**Note:**

The mesh used in this tutorial is very coarse. Its purpose is to quickly demonstrate a typical workflow in Fluent Aero and should not be relied upon for precise and/or accurate simulations. This mesh will not capture well viscous effects (such as viscous drag) or complex flow features (such as separation or wake).

11. You will now use the Copy… function to create a contour of Mach number on plane-z=+0.55.

<!-- page: 343 -->

• Right-click on contour mach-z005 and select Copy….

|  | Contours |  |
|---|---|---|
|  | mach-z005 |  |
|  | Copy... |  |
| Display |  |  |
| Save Image... |  |  |

• From the properties panel of the new contour that appears,

| Properties - mach-z055 |  |
|---|---|
| Name | mach-z055 |
| Field | Mach Number |
| Surfaces | 1 selected [plane-z=...] |

– Change Name to mach-z055.

– Set Surfaces to plane-z=+0.55.

– Keep the remaining settings, including the View that you previously saved.

– Click Display to show the contour in the Graphics window.

12. You will now create a contour of wall shear stress. Right-click on Contours and select New…. From the properties panel of the new contour that appears:

<!-- page: 344 -->

Name

wall-shear-stress

Field

Wall Shear Stress

Surfaces

3 selected [wing_bot...]

Use Node Values

V

Use Boundary Values

V

Display Filled Contour V

Contour Lines

V

Coloring

smooth

Draw Mesh

View

Save Image

aero-view-wall-shear-stress

**Range**

Auto-Compute Range

Clip to Range

Minimum Value

Maximum Value

2.5

**©Color Map**

150

Visible

Size

V

Color Map

30

Use Log Scale

flow-features-1-bright-peak

Position

Type

left

exponential

Precision

▼

2

Automatically Skip Labels

Skip

5

Text Behavior

Fixed Font Size

Fixed Size

12

Display

Save Image...

Delete

• Change Name to wall-shear-stress.

• Set Field to Wall Shear Stress which is under Wall Fluxes….

<!-- page: 345 -->

• Select wing_bot, wing_te and wing_top for Surfaces.

• Enable Use Node Values and Use Boundary Values.

• Enable Display Filled Contour and Contour Lines.

• Set Coloring to smooth.

• Disable Draw Mesh.

• Click Display to show the wall-shear stress contour.

• Adjust the view from the Graphics window. Right-click on wall-shear-stress and then select Save View to save the view as aero-view-wall-shear-stress under View

| Contours mach-z005 mach-z055 |  |
|---|---|
| wall-shear-stress Copy... Vectors Pathlines Display |  |
| Plots Scene |  |
| Save Image... Save View Views... |  |

Enable Save Image option to save the current contour image when executing the Save Current DP Images or Save All DPs Images command.

• In the Range section:

– Disable Auto-Compute Range and Clip to Range.

– Set Minimum Value and Maximum Value to 2.5 and 150 respectively.

• In the Color Map section:

– Enable Visible.

– Set Size to 30.

– Set Color Map to flow-features-1-bright-peak.

– Disable Automatically Skip Labels.

– Set Skip to 5.

– For the remaining settings, keep the default options.

• Click Display to update the contour in the Graphics window.

<!-- page: 346 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p346_431.jpg)

13. Create a vector plot.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p346_432.jpg)

Results → Design Point → Graphics → Vectors New... $\bigcup ^ { \frac { 1 } { 2 } }$

<!-- page: 347 -->

**Properties - velocity-vector**

Name

velocity-vector

Vector Field

velocity

Field

Mach Number

Surfaces

1 selected [plane-z=..]

Skip

Style

View

Save Image

**©Range**

Auto-Compute Range

Clip to Range

Minimum Value

0.3

Maximum Value

**©Color Map**

Visible

Size

Color Map

100

Use Log Scale

field-velocity

Position

Type

left

Precision

exponential

2

Automatically Skip Labels

Skip

Text Behavior

14

Fixed Size

Fixed Font Size

18

**④Vector Options**

Scale

Display

Save Image...

Delete

• Set Name to velocity-vector.

<!-- page: 348 -->

• Set Vector Field to velocity.

• Set Field to Mach Number.

• Set Surfaces to plane-z=+0.55.

• Set View to aero-view-mach-z005.

• In the Range section:

– Disable Auto-Compute Range and Clip to Range.

– Set Minimum Value and Maximum Value to 0.3 and 1 respectively.

• In the Color Map section:

– Disable Automatically Skip Labels.

– Set Skip to 14.

– Set Fixed Font Size to 18.

– For the remaining settings, keep the default options.

• Keep the default Vector Options and Scale options.

• Click Display.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p348_433.jpg)

14. Create a pathline object to show the flow near the wing tip.

<!-- page: 349 -->

**Results → Design Point → Graphics → Pathlines New...**

Name

pathlines-wing-tip

Steps

500

Path Skip

Path Coarsen

0

On Zone

1

Color by

0 selected []

Release from Surfaces

Mach Number

2 selected [line-1, ...]

View

aero-view-pathlines-wing-tip

Save Image

**Options**

**Range**

Auto-Compute Range

Minimum Value

Maximum Value

0.3

**Style**

Style

Line Width

line

**©Accuracy Control**

3

Accuracy Control On

Step Size

Tolerance

V

0.01

**©Plot**

0.0001

Enabled

**Color Map**

Visible

Size

Color Map

100

split-bgr-modern-white

Use Log Scale

Text Behavior

Fixed Size

Fixed Font Size

12

Display

Save Image...

Delete

<!-- page: 350 -->

• Set Name to pathlines-wing-tip.

• Set Color by to Mach Number.

• Set Release from Surfaces to line-1 and line-2.

• Enable Save Image.

• In the Range section:

– Disable Auto-Compute Range.

– Set Minimum Value and Maximum Value to 0.3 and 1 respectively.

• In the Style section:

– Set Style to line.

– Set Line Width to 3.

• In the Accuracy Control section:

– Enable Accuracy Control On.

– Set Tolerance to 0.0001.

• In the Color Map section:

– Disable Visible.

– Change Color Map to split-bgr-modern-white.

• Keep all other settings to their default values.

• Click Display. Keep in mind that the coarse mesh allows us to see only a few details in the complex wing tip flow.

• Adjust the view for your plot of pathlines around the wing tip from the Graphics window.

• Right click on pathlines-wing-tip from the Outline View and select the Save View command. The view will be saved as aero-view-pathlines-wing-tip under View.

<!-- page: 351 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p351_434.jpg)

15. Create a pathline object to show the wall shear stress lines.

Results → Design Point → Graphics → Pathlines New...

<!-- page: 352 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p352_435.jpg)

Save Image...

• Set Name to pathlines-wall-shear.

• Set Steps to 1500.

<!-- page: 353 -->

• Set Path Skip to 10.

• Under Options, enable Oil Flow.

• Set On Zone to wing_bot, wing_te, and wing_top.

• Set Color by to Wall Shear Stress.

• Set Release from Surfaces to wing_bot, wing_te, and wing_top.

• In the Range section:

– Disable Auto-Compute Range.

– Set Minimum Value and Maximum Value to 2.5 and 150 respectively.

• In the Style section:

– Set Style to line.

– Set Line Width to 3.

• In the Color Map section, set Position to bottom.

• Keep all other settings to their default values.

• Click Display.

• Adjust the view for your plot of pathlines on the wing surfaces from the Graphics window.

Right click on pathlines-wall-shear from the Outline View and select the Save View command. The view will be saved as aero-view-pathlines-wall-shear under View.

<!-- page: 354 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p354_436.jpg)

16. Click Design Point (DP-4 Loaded) → Plots in the Outline View. The Plots options can be used to quickly display simple 2D plots of selected design points and solution variables. The Properties - Plots window will be displayed.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p354_437.jpg)

Plot Ref. Data

• Set Surfaces to Walls.

• Set Surface Cut Normal Direction to Z.

<!-- page: 355 -->

• Set Surface Cut Position [m] to 0.25.

• Set Field to Pressure Coefficient.

• Click Plot.

The pressure coefficient on the walls of DP-4 at Z=0.25m will be plotted in the Plots window.

A Plot Options panel will appear after clicking the Plot button. You can use this panel to customize plot settings for both axes. Press Plot to apply these settings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p355_438.jpg)

A .csv file will be saved in the Results folder after clicking the Plot button, which is visible within the DP-4/Data folder in the Project View.

<!-- page: 356 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.20%20Distribution%20of%20the%20Wall%20Pressure%20Coefficient%20at%20Z=0.2.jpg)

Figure 2.20: Distribution of the Wall Pressure Coefficient at Z=0.25m for DP-4

Click the Plot Ref. Data button to load and plot a reference dataset in the current plot. In the dialog window that appears, browse to the reference file ref-onera-wing-Cp-7.5degsection-0.25m.csv in the reference_data folder, and click OK. You can use the Save Plot button to export the current plot to a .png file on disk. The reference data will be imported in the DP-4/Data folder in the Project View.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.21%20Load%20a%20Reference%20Data%20to%20the%20Pressure%20Coefficient%20Plot.jpg)

Figure 2.21: Load a Reference Data to the Pressure Coefficient Plot of DP-4 at Z=0.25m

<!-- page: 357 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.22%20Data%20Folder%20in%20the%20Project%20View%20After%20Creating%20a%20Cut%20P.jpg)

Figure 2.22: Data Folder in the Project View After Creating a Cut Plot and Plotting Reference Results

17. Create a scene object.

Results → Design Point → Scene New...

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p357_442.jpg)

**• Open the Scene dialog box by pressing inside the Graphics Objects field. From the dialog box,**

<!-- page: 358 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p358_443.jpg)

– Enable Contour:mach-z005, Contour:mach-z055, Contour:wall-shear-stress and Pathlines:pathlines-wing-tip

– Set Transparency of Contour:mach-z055 to 50.

– Click OK to close the window.

• Click Display and adjust the colormap positions and the view of your result figure.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p358_444.jpg)

• Right click on scene-1 from the Outline View and select the Save View command. The view will be saved as aero-view-scene-1 under View.

<!-- page: 359 -->

18. After generating all the graphics objects for design point 4, you can load a different design point and re-use these graphics objects. You also have the option to save the images of the graphics objects you created for the current design point or for all the updated design points.

• Navigate to the properties panel of the graphics objects that you want to save the image and activate the Save Image flag. You will check the Save Image option for pathlines-wallshear among other results that you want to save.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p359_445.jpg)

• You can also click on the Save Image... button from the properties panel of a graphics object and customize the settings for saving your image. Click Apply to save these settings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p359_446.jpg)

To save all graphics objects with the Save Image flag enabled for DP-4, click Save Current DP Images from the Properties – Design Point (DP-4 Loaded) panel. Fluent Aero will iterate over all the graphics objects with the Save Image flag activated and save the images in the Results folder.

<!-- page: 360 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p360_447.jpg)

• To display the graphics objects for a different design point, change Design Point To Load to that design point and click Load Design Point. You can also load the results from the Project View by right-clicking on the solution file of the design point of interest and then selecting Load.

• If you want to save images that have the Save Image option enabled for all the updated design points, click Save All DPs Images. The settings from the properties panel, including the specified view and save image options will be applied.

19. You will now create an animation using the images of pathlines-wall-shear saved in the previous step.

• Click the New Animation from Files… button located in the Results -> Animation section of the ribbon.

Animation

New Animation from Files...

• In the Animation Options dialog box that appears, do the following:

<!-- page: 361 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p361_448.jpg)

Navigate to the Results folder of the current simulation and select all the pathlineswall-shear*.png files. The order in which you select the images determines the order in which they appear in the animation.

– In the Animation Settings section:

→ Set Frames Per Second (FPS) to 2.

→ Enable Infinite Loops.

– In the Title on Image section:

→ Enable Add Title on Image

→ Set Position to Top Center

→ Set Font Size to 12

→ Set Title -Leading Text to AoA =

→ Set Title – Trailing Tags (Comma-Separated) to 0,2.5,5.0,7.5,10.0,12.5,15.0.

<!-- page: 362 -->

– Under File Options, specify the Save Pathand Name for your animation.

– Click Apply to create and save the animation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p362_449.jpg)

20. It is also possible to post-process Fluent Aero simulation results using an external post processing tool such as CFD-Post and EnSight. By right-clicking a .dat.h5 file in the Project View, a View Results With... menu appears with several post-processing options such as CFD-Post – Fluent Solution and EnSight – Fluent Solution.

In this tutorial, you will use CFD-Post. Right-click out.0002.dat.h5 and select View Results With... → CFD-Post – Fluent Solution to view the result file in CFD-Post. A CFD-Post window will appear where the data file can be further post-processed.

Results

④DP-1

DP-2

DP-3

Geometric Properties

DP-4

cut.0004.Z_0.2500_X_PressureCoe...

≈ Airflow Physics

ref-onera-wing-Cp-7.5deg-sectio...

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p362_450.jpg)

Solution

Simulation Conditions

out.0004.cas.h5

Component Groups

Files

out.0004.fconverg

DP-5

View Results - Fluent Solution

DP-6

View Results With...

CFD-Post - Fluent Solution

DP-7

Summary

Delete

EnSight - Fluent Solution

Edit Notes

Properties

<!-- page: 363 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.23%20Solution%20of%20Design%20Point%204%20in%20CFD-Post.jpg)

Figure 2.23: Solution of Design Point 4 in CFD-Post

21. After completing the post-processing of the current simulation, right-click oneram6_aoa_exploration from the Outline View and then select Close Solver. An information panel will appear to ask you if you want to save the case file or not. Click Yes to save the case file.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p363_452.jpg)

If you would like to create a new simulation, select Simulation → New Aero Workflow from the Project ribbon. Browse and select a file to create a new simulation.

22. Once you have completed all your simulations, close the project and exit Fluent Aero by selecting Project → Close followed by File → Exit.

<!-- page: 364 -->

#### 2.1.2. Part 2: Using Python Scripting and Project Archiving

#### 2.1.2.1. Introduction

The objective of this part of the tutorial is to demonstrate the use of python journal scripting in Fluent Aero to complete the calculation of the design points. Specifically, this tutorial will demonstrate the following steps:

• Recoding a python journal while setting up a simulation

• Manually editing he python journal, including:

– Adding additional Fluent Aero python commands

– Adding external python modules commands

• Executing the python journal (including using Fluent Aero in batch mode on a cluster)

• Archiving the completed Fluent Aero project and deleting files to preserve disk space

#### 2.1.2.2. Recording a python journal while setting up a simulation

In the following steps, we will record a python journal while setting up a base simulation using the Fluent Aero GUI.

For this tutorial, we will again use the oneram6-wing.msh.h5 file from the fluent_aero_tutorial.zip, from Part 1 of this tutorial, or – .

1. Extract the oneram6-wing.msh.h5 file for this tutorial.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p364_453.jpg)

2. Launch Fluent 2024 R2 on your computer. On the Fluent Launcher panel, set the Capacity Level to Enterprise. Then select Aero. Set the number of Solver Processes to 4-8. Click Start.

3. From the dropdown menu, select File -> Start Journal… In the dialog, set the name for the journal file as wing-simulation-journal.py. Click OK. Any operation that you perform in Fluent Aero will now be recorded to this python journal file.

4. In the Project ribbon panel, select Project→New… and enter WingProject1 to create a new project folder.

<!-- page: 365 -->

5. In the Project ribbon, select Simulation→New Aero Workflow, and browse to and select the oneram6-wing.msh.h5 file. A New Simulation window will appear. Enter the Name of the New Simulation as oneram6-wing, and check Load in Solver. Click OK.

6. In the Outline View window, click Geometric Properties.

Define the orientation of the geometry within the computational domain, which will be used to compute the aerodynamic forces.

| < Properties - Geometric Properties |  |
|---|---|
| Domain Type | Freestream |
| Domain Dimension | 3D |
| Lift Direction at AoA = 0 Degrees | Y+ |
| Drag Direction at AoA = 0 Degrees | X+ |
| Pitching Moment Direction | Z- |
| Moment Center: X Position [m] | 0.2 |
| Moment Center: Y Position [m] | 0 |
| Moment Center: Z Position [m] | 0 |
| Reference Length [m] | 0.646 |
| Reference Area [m^2] | 0.748827 |
| Compute Projected Area |  |

• Set the Moment Center X, Y and Z Position [m] to 0.2, 0, and 0, respectively.

• Set the Reference Length [m] to 0.646, which corresponds to the mean chord length.

• Set the Reference Area [m^2] to 0.748827.

7. In the Setup tree, go to Airflow Physics. A Properties – Airflow Physics window appears below the Outline View window.

<!-- page: 366 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p366_454.jpg)

• In the Models section:

– Set Knudsen Number Criterion to Disabled.

8. In the Setup tree, go to Simulation Conditions. In the Properties – Simulation Conditions window, go to Flight Conditions.

| Properties – Simulation Conditions |  |
|---|---|
| ©Design Points |  |
| Number of Design Points 2 ©Flight Conditions |  |
| ©Flow Speed |  |
| Mach Parameter |  |
| Distribution |  |
| Constant |  |
| Mach Number 0.65 ©Flow Direction |  |
| Parameter |  |
| Distribution: Angle of Attack |  |
| AOA Custom |  |
| 0Pressure and Temperature |  |
| Altitude Parameter |  |
| Distribution Constant |  |
| 2000 Flight Altitude [m] |  |
| Atmospheric Static Pressure [Pa] 79495.2 |  |
| 275.15 Atmospheric Static Temperature[K] |  |

<!-- page: 367 -->

• Set the Number of Design Points to 2

• In the Flow Speed section,

• Set the Mach Number to 0.65.

– In the Flow Direction section,

• Set Parameter to AoA.

• Set Distribution: Angle of Attack to Custom.

– In the Pressure and Temperature section,

• Set Parameter to Altitude.

• Set the Altitude [m] to 2000.

9. An Input:Design Points table will be created in the Graphics window on the right-hand side of the user interface.

• In the Angle of Attack [deg] column,

– Set the Angle of Attack of DP 1 and 2 to 0 and 2.5, respectively.

| DP | Angle of Attack [deg] | Status |
|---|---|---|
| 1 | 0 | Needs Update |
| 2 | 2.5 | Needs Update |

10. Under Solve, keep the default number of Iterations of 100. Keep both Convergence Settings and Convergence Criteria as Default.

| 回< Properties – Solve |  |
|---|---|
| Iterations Convergence Settings | 100 |
| Default |  |
| Convergence Criteria | Default |

**11. Click the Update.**

The calculation will start, and DP-1 and DP-2 will be calculated sequentially for 100 iterations.

12. Click the Update. The calculation will start, and DP-1 and DP-2 will be calculated sequentially, each with 10 iterations.

<!-- page: 368 -->

13. From the dropdown menu, select File -> Stop Journal to stop recording any more lines to the python journal.

#### 2.1.2.3. Manually editing the python journal

In the following steps, we will use a tex editor to manually edit the python journal by adding additional Fluent Aero python commands and by including the use of an external python module.

1. Open the wing-simulation-journal.py that was recorded in a text editor, and view it’s contents. Take note that all of the operations performed in the above steps have been recorded to this journal.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p368_455.jpg)

2. Our next objective will be to modify this journal with additional settings. Modify this file in the following ways.

• Change the file paths associated with Project.new and Project.newAeroWorkflow so that they are relative paths. This will allow us to use these paths on other computers that don’t have the same directory structure.

Project.new('./WingProject1') Project.newAeroWorkflow('./oneram6-wing.msh.h5')

• Increase the Number of Design Points to 7, and define the Angle of Attack of each design point.

| csim().AeroWorkflow.Setup.SimulationConditions.DesignPoints.NumDPs.set_state(7)csimlocal().Table['InputDesignPoints'].SetTableValue(row=1,var='Angle of Attack[deg]',val=0) |  |  |  |
|---|---|---|---|
| .SetTableValue | (row=1,var='Angle of Attack |  |  |
| csimlocal().Table['InputDesignPoints&#x | 27;].SetTableValue | (row=2,var='Angle of Attack [ | [deg]',val-2.5) |
| csimlocal().Table['InputDesignPoints&#x | 27;].SetTableValue | (row=3,var='Angle of Attack [d | eg]',val-5)deg]',val-7.5) |
| csimlocal().Table['InputDesignPoints&#x | 27;].SetTableValue | (row=4,var='Angle of Attack [ |  |
| csimlocal().Table['InputDesignPoints&#x | 27;].SetTableValue | (row=5,var='Angle of Attack [d | eg]',val=10) |
| csimlocal().Table['InputDesignPoints&#x | 27;].SetTableValue | (row=6,var='Angle of Attack [d | eg]',val=12.5)eg]',val=15) |
| csimlocal().Table['InputDesignPoints | 7;].SetTableValue | (row=7,var='Angle of Attack [d |  |

<!-- page: 369 -->

• Increase the Number of Iterations to 1000, so sufficient iterations are performed for each design point.

3. Within the python script, it is also possible to import and use other python libraries. As an example, modify the script to add time printouts before and after the simulation, as follows

• At the top of the file, import the time library

import time

• Before and after the AeroCalculate step (which is equivalent to the Update button in Fluent Aero), use the time library to print the time to the transcript.

print(time.asctime()) csim().AeroWorkflow.Solution.Solve.AeroCalculate() waitFalse(csim().Solution.RunState.ClientProcessRunning) print(time.asctime())

• Note: the time module is only used as an example. You can expand your usage of python modules to do any number of python operations during the execution of your script, including file management, post processing, and more.

csim().AeroWorkflow.Solution.Solve.Iterations.set_state(1000)

**4. After the above modifications, our script looks like this:**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p369_456.jpg)

<!-- page: 370 -->

#### 2.1.2.4. Executing the python journal (including using Fluent Aero in batch mode on cluster)

In the following steps we will copy our input mesh file and python journal file to a compute machine, and use them to launch Fluent Aero in batch mode and to execute the required python journal operations.

1. Create a directory on your compute machine or cluster called PythonScriptingTutorial. Copy the oneram6-wing.msh.h5 file and the wing-simulation-journal.py file to this directory on a compute cluster where you would like to run your full simulation.

2. Open a terminal and navigate to the PythonScriptingTutorial directory that contains your files.

3. Launch Fluent Aero using the aero executable in batch mode and read your python journal script using the following command.

/path/to/ansys_inc/v242/fluent/bin/aero -R wing-simulation-journal.py -N

where -R specifies the journal to be read, and -N specifies to run in batch mode.

(Optional) If using a compute cluster with a queuing system, you must include the proper job scheduler arguments required by your machine. One way to do this is to include the scheduler arguments in the launch command. In the example below, we are using a slurm cluster, and the command line has been extended using the scheduler arguments.

/path/to/ansys_inc/v242/fluent/bin/aero -R wing-simulation-journal.py -N -t28 -scheduler=slurm - scheduler_queue=partition-name -scheduler_account=account-name -scheduler_headnode=visualization-node-name

**Note:**

In some instances, a cluster may require additional commands or a different approach to launch Fluent Aero. More information on these different approaches can be found in Launching Fluent Aero in Batch or on a Cluster using Job Scheduler.

4. Fluent Aero will launch in batch mode and read the wing-simulation-journal.py and execute the contents of the script. The console log of the actions performed by Fluent Aero should appear in the terminal. Once the python script has been fully executed, the Fluent Aero batch process will close.

**Note:**

While the simulation is running in batch mode, do not open the project using the Fluent Aero UI. If you would like to view the results in the UI, please wait until the batch run has completed.

<!-- page: 371 -->

#### 2.1.2.5. Archiving the Fluent Aero project and deleting files to save disk space

In the following steps, we will reduce the disk space used by the project by deleting unnecessary files, and subsequently archive the project using TAR.

1. After successful execution of the python script, two files will have been produced in the Python-ScriptingTutorial directory: 1) a WingProject1.flprj file, which is an XML format file that contains information about all files associated with the project (location, dependencies, metadata) and 2) a WingProject1.cffdb folder, which contains all the files associated with the project.

2. Option 1 - creating an archive of the complete project:

If there are no disk space limitations, we can archive the complete project by creating a single tar file of these two items, using the following command:

tar -czvf WingProject1-Complete.tar.gz WingProject1.flprj WingProject1.cffdb

Notice that this creates an archive of the project with a size of about 400Mb.

3. Option 2 – deleting unnecessary case and solution files before archiving the project, to preserve disk space:

If there are disk space limitations, we can delete some case and solution files before archiving the project.

Some files should never be deleted, as they are required for the integrity of the Fluent Aero project (i.e. without them the Fluent Aero project and Simulation will not load correctly). These include:

• The top level case file of a simulation (here: oneram6-wing/oneram6.cas.h5)

• The run settings of a simulation (here: oneram6-wing/Results/run.settings)

However, some files are not required for Fluent Aero to load correctly, and one can consider the possibilyt of deleting them to preserver space. These include:

The design point case files (here: oneram6-wing/Results/out.000#.cas.h5). These files are only used to allow a user to repeat the design point calculation inside a classic Fluent solution environment – they are not required by Fluent Aero. We can safely remove these files to preserve space without affecting the usefulness of our Fluent Aero project.

The design point solution files (here: oneram6-wing/Results/out.000#.dat.h5). These files contain the full CFD solution of the design point, and can be used to do detailed investigation and post processing of the design point, including contour and image creation. If we still want to do detailed post processing and create contour images, we must keep these files. However, if we only require the automatically tabulated post processed results (like lift and drag coefficients), which are provide by the Table-*.csv files and the WingProject1.flrpj file, we could decide to delete these files to preserve space in our archive.

Because we used the default Files settings, inside the completed simulation results folder (WingProject1.cffdb/oneram6-wing/Results), we have design point case and solution files for each of the 7 design points (out.000#.cas.h5, out.000#.dat.h5).

<!-- page: 372 -->

While this is entirely depended on the specific requirements of the project, a good intermediate approach might be to keep the case and solution files for a single design point (to allow detailed post processing of at least one design point condition), and to remove the case and data files for all other design point (to preserve space in our archive).

Additionally, you have a few options for how you would like to remove these files. You could either completely delete the files from the folder and then create an archive (using the previous tar command), or you can exclude these files from the archive from within the tar command.

To exclude all design point case and data files except for design point 1 from the archive, use the following command:

tar -czvf WingProject1-Reduced.tar.gz –exclude=’out.000[!1]*.*.h5’ WingProject1.flprj WingProject1.cffdb

Notice that this creates an archive of the project with a size of about 75Mb (which is about 20% of the size of the archive of the complete project).

Note: there are numerous ways to perform this cleanup (manual deletion, scripted deletion, etc), and numerous tools that can be used to create the archive (tar, zip, etc). The important thing to take away from this tutorial section is that, depending on the user requirements, they can optionally remove design point case and solution files without affecting the integrity of the project.

4. Now that we have a neatly packaged archive of the project, we can transport this file to any computer required, and unpackage it at a later time to do additional calculations or post processing.

### 2.2. Computing Aerodynamic Coefficients and Wall Heat Flux on a Re-Entry Capsule at Different Altitudes in Earth and Mars Atmospheres Using Mixtures

The main objective of this tutorial is to use Fluent Aero to compute the flow around an Earth re-entry capsule in a range of hypersonic flight conditions. The flight conditions used in this tutorial correspond to conditions experienced at different altitudes during an example flight path of a reference re-entry capsule, at altitudes ranging from approximately 50-70 [km] (Part I – Earth Re-Entry Simulation (p. 353)) and 80-92 [km] (Part II – Earth Re-Entry Simulation at High Altitudes (p. 383)). To improve accuracy, mixture representations of air are used in these simulations.

This tutorial also includes a demonstration case (Part III – Modeling the Flow Around an Entry Capsule in Martian Atmosphere (p. 395)) of a capsule entering the Mars atmosphere while considering air mixture properties and altitude conditions of the Martian atmosphere.

<!-- page: 373 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.24%20Re-entry%20Capsule%20Problem%20Specification.jpg)

Figure 2.24: Re-entry Capsule Problem Specification

**Note:**

In this tutorial, hypersonic flow conditions are simulated which make use of the Two Temperature model for improved accuracy. This model is only available with access to the cfd_hsf license increment and the hsf library. If you attempt to run this tutorial without this license increment or the hsf library, the Two Temperature model will be Disabled and the mixture representation of air cannot be used. Therefore, your results may differ from what is shown here. If either the required license increment or the library are unavailable, a message will be printed in your console log. Contact your Ansys representative to add these resources if needed.

# Part I – Earth Re-Entry Simulation

Download the fluent_aero_tutorial.zip file .

Unzip fluent_aero_tutorial.zip to your working directory.

1. Extract the Capsule.msh.h5 file for this tutorial. The grid is an all-poly mesh which consists of 620,000 nodes and 180,000 cells. The limits of the computational domain are defined by a pressurefar-field, pressure-outlet, and a symmetry plane in the Z direction.

<!-- page: 374 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.25%20View%20of%20the%20Mesh%20around%20the%20Capsule.jpg)

Figure 2.25: View of the Mesh around the Capsule

2. Launch Fluent 2024 R2 on your computer. On the Fluent Launcher panel that appears, set the Capacity Level to Enterprise. Then select Aero. Set the number of Solver Processes to 4-16. Click Start.

In the Fluent Aero workspace, go to the Project ribbon. Click Workspaces → Options, and make sure to uncheck Use Custom Solver Launch Settings, Show Solution Workspace and Enable Solution Workspace Graphics.

Workspaces

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p374_459.jpg)

Options

Use Custom Solver Launch Settings

Show Solution Workspace on Launch Enable Solution Workspace Graphics

3. When Fluent Aero first opens, the Project tab will be displayed by default. In the Project ribbon panel, select Project → New… and enter Fluent_Aero_Tutorial_02 to create a new project folder.

4. In the Project’ ribbon, select Simulations → New Aero Workflow, and browse to and select the Capsule.msh.h5 file. A New Simulation window will appear. Enter the Name of the New Simulation as Capsule_Custom_Exploration, and check Load in Solver.

5. The case file will open and a background solver session will load. A new simulation folder will be created in your project folder. Fluent Aero will convert the .msh.h5 grid file to a .cas.h5 format case file and the latter will be imported in the simulation folder as Capsule.cas.h5.

<!-- page: 375 -->

After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under Capsule_Custom_Exploration (loaded).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p375_460.jpg)

While importing, Fluent Aero will search for and find the pressure-far-field zone that defines the external boundary of the domain. Its presence will cause Fluent Aero to determine that this case is using a Freestream Domain Type, and the following message will be reported in the Console.

**6. From the Outline View window, go to Geometric Properties. At the top of the Properties – Geometric Properties window, notice that the Domain Type has been automatically set to Freestream.**

Define the orientation of the geometry within the computational domain. This is used to compute the aerodynamic forces.

<!-- page: 376 -->

| Properties - Geometric Properties |  |
|---|---|
| Domain Type | Freestream |
| Domain Dimension | 3D 4 |
| Lift Direction at AoA = 0 Degrees | Y+ 4 |
| Drag Direction at AoA = 0 Degrees | X+ |
| Pitching Moment Direction | Z- |
| Moment Center: X Position [m] | 0 |
| Moment Center: Y Position [m] | 0 |
| Moment Center: Z Position [m] | 0 |
| Reference Length [m] | 3.5 |
| Reference Area [m^2] | 3.0129 |
| Compute Projected Area |  |

• Set Domain Dimension to 3D.

• Set Lift Direction at AoA = 0 degree to Y+.

• Set Drag Direction at AoA = 0 degree to X+.

• The Pitching Moment Direction will be automatically set to Z-.

• Set the Moment Center X-, Y- and Z-Position [m] to 0, 0, and 0, respectively.

• Set the Reference Length [m] to 3.5.

• Set the Reference Area [m^2] to 3.0129.

7. In the Setup tree, go to Airflow Physics. A Properties – Airflow Physics window appears below the Outline View window.

<!-- page: 377 -->

| < Properties - Airflow Physics |  |
|---|---|
| OSolver |  |
| Type | Density based |
| ©Models |  |
| Viscous | Reynolds Number Based |
| Reactions | Enabled |
| Two Temperature | Enabled |
| Knudsen Number Criterion | Disabled 4 |
| ©Transition |  |
| Reynolds Number Threshold | 3e+05 |
| Viscous Model | K-Omega SST Intermittency Transition |
| ©Fully Turbulent |  |
| Reynolds Number Threshold | 5e+05 |
| Viscous Model | K-Omega SST |
| Materials |  |
| Air Properties | Air - 5 Species |
| Mass Fractions | Edit... [0, 0.233, 0, 0, 0.767] |

• In the Solver section:

– Set Type to Density Based.

• In the Models section:

Set Viscous to Reynolds Number Based.When selected, two sections, Transition and Fully Turbulent appear below, allowing you to define the Reynolds Number Threshold and Viscous Model to apply for each flow regime.

– Set Reactions to Enabled. When enabled, you will be able to use a mixture representation of air in the next step and the Two Temperature model will be automatically set to Enabled.

**Note:**

The Two-Temperature model is used to improve the accuracy of hypersonic flow simulations, like those used in this tutorial. It is only available if you have access to the cfd_hsf license increment and the hsf library. If you are unable to set the Two Temperature to Enabled, you may not have access to this license increment or the hsf library. Contact your Ansys representative to add these resources if needed.

<!-- page: 378 -->

– Set the Knudsen Number Criterion to Disabled.

• In the Transition section:

– Set the Reynolds Number Threshold that separates laminar and transition flows to 3e+05.

– Set the Viscous Model for design points within the transition flow regime to K-Omega SST Intermittency Transition.

• In the Fully Turbulent section:

– Set the Reynolds Number Threshold that separates transition and fully turbulent flows to 5e+05.

– Set the Viscous Model for design points within the fully turbulent flow regime to K-Omega SST.

• In the Materials section:

– Set the Air Properties to Air - 5 Species.

Set the Mass Fractions by clicking the Edit… button located on the right-hand side of the mass fractions display box to the species fractions shown below.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p378_461.jpg)

8. In the Setup tree, select Simulation Conditions. In the Properties – Simulation Conditions window.

<!-- page: 379 -->

**Design Points**

**Flight Conditions**

**Flow Direction**

Parameter Distribution: Angle of Attack Angle of Attack [deg]

**©Pressure and Temperature**

**Turbulence**

Parameter Distribution: Intermittency Intermittency Distribution: Turbulent Intensity Turbulent Intensity [%] Distribution: Turbulent Viscosity Ratio Turbulent Viscosity Ratio

Intensity and Viscosity Ratio 4 Constant P Constant 4 0.08 Constant 4 1e-05

**©Wall Conditions**

Apply to All Walls

Thermal Conditions Parameter Distribution Temperature [K]

**Custom Inputs and Outputs**

Use Custom Input Parameters

Use Custom Output Parameters

• Set the Number of Design Points to 3.

• In the Flow Speed section,

– Set Parameter to Mach.

– Set Distribution to Custom.

• For Flow Direction,

– Set Parameter to AoA.

– Set Distribution: Angle of Attack to Constant.

– Set Angle of Attack [degrees] to 18.4.

• In the Pressure and Temperature section,

– Set Parameter to Altitude.

– Set Distribution to Custom.

<!-- page: 380 -->

• In the Turbulence section,

– Set Parameter to Intensity and Viscosity Ratio.

– Set Distribution: Intermittency, Distribution: Turbulent Intensity and Distribution: Turbulent Viscosity Ratio to Constant.

– Set Intermittency to 1..

– Set Turbulent Intensity [%] to 0.08.

– Set Turbulent Viscosity Ratio to 1e-5.

• In the Wall Conditions section:

– Enable Apply to All Walls.

– In the Thermal Conditions section:

→ Set Parameter to Temperature.

→ Set Distribution to Constant.

→ Set Temperature [K] to 2000.

An empty Input:Design Points table will be created with 3 rows, one for each design point. You can manually fill the Input:Design Points table by clicking each entry cell and entering a value. Notice that there are 7 columns in the table. The first column specifies the Design Point number, and cannot be edited. The second and third columns are for specifying the variable inputs of Mach Number and Altitude [m], respectively. Since Altitude was selected under Pressure and Temperature, Pressure [Pa] and Temperature [K] are also shown in the table. These columns cannot be edited, as they will be automatically calculated and filled based on the Altitude input, which uses the International Standard Atmosphere. Since the Viscous Model is set to Reynolds Number Based, the next column shows the Reynolds Number. The final column lists the Status of each design point calculation.

Begin to manually fill the table by clicking the Mach Number cell of design point 1, and enter 20.65. Next, click the Altitude [m] cell and enter 67300. Notice that the Pressure [Pa], Temperature [K] and Reynolds Numbercells are automatically filled with 7.0319, 225.01 and 140617, respectively. The Reynolds number value is highlighted in blue, indicating that the flow is in the laminar regime.

Fill the remainder of the table by importing the data from a .csv file. Right-click the Simulation Conditions and select Import Data File to DP Table from the drop-down list of commands.

<!-- page: 381 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p381_462.jpg)

Navigate to and load the Capsule_Input_3_Design_Points.csv from the FLUENT_AERO_TU-TORIALS folder and the remainder of the Input:Design Points Table will be filled.

You will notice that the Reynolds number values for the second and third design points are displayed in green and gray color, indicating that they are in the transition and fully turbulent flow regimes respectively.

Figure 2.26: Input:Design Points Table of a Custom Exploration With 3 Design Points

| Input:Design Points ⑧<Filter Filter Text 三。 |  |  |  |  |  |  |
|---|---|---|---|---|---|---|
| Y DP | Mach Number | Altitude [m] | Pressure [Pa] | Temperature [K] | Reynolds Number | Status |
| 1 | 20.65 | 67300 | 7.03187 | 225.01 | 140617 | Needs Update |
| 2 | 17.71 | 58200 | 26.0318 | 250.49 | 398029 | Needs Update |
| 3 | 13.29 | 52400 | 56.0235 | 266.73 | 600815 | Needs Update |

**Note:**

The Status of each design point (DP) is currently set to Needs Update, because they have not yet been calculated.

**9. From the Properties - Simulation Conditions window, enable Use Custom Output Parameters.**

<!-- page: 382 -->

Custom Inputs and Outputs

Use Custom Input Parameters

Use Custom Output Parameters

A selection panel will appear which contains a list of pre-defined custom-output variables. Select dragPress (pressure induced drag force), and dragVisc (wall shear stress induced drag force) and click Update. Fluent Aero will create the selected variables in the solver and the results of these output parameters will be shown in a table at the end of the calculation. Refer to Fluent Aero for more details about the functionality of the custom input/output parameters.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.27%20Select%20Custom%20Outputs.jpg)

Figure 2.27: Select Custom Outputs

10. Go to Component Groups. Two default Component Groups have been created after the simulation is loaded. The Freestream group contains a pressure-far-field and a pressure-outlet zone that define the external boundary of the domain, and is where the freestream atmospheric flight conditions for each design point are defined as boundary conditions. The Other group contains the remainder of the boundary zones which are the walls of re-entry capsule and a symmetry plane of the simulation domain.

<!-- page: 383 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p383_464.jpg)

11. In the Outline View, go to Solution → Files. This step allows you to control the output files written per design point. Keep the default options.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p383_465.jpg)

12. Under Solve, set the number of Iterations to 1500. Keep both Convergence Settings and Convergence Criteria as Default.

13. Click the Update button at the bottom of the Properties - Solve panel. The simulation will first initialize using the flight conditions of DP-1 and then DP-1 will begin to iterate. The residuals plot of DP-1 will appear in the Convergence window located on the right of the screen.

<!-- page: 384 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.28%20Convergence%20of%20the%20Residuals%20for%20Design%20Point%201.jpg)

Figure 2.28: Convergence of the Residuals for Design Point 1

In the Convergence window, set Dataset to DP-1 and Curve to drag-coefficient. The evolution of the drag coefficient for DP-1 will be displayed. You can query the value of the drag coefficient by left-clicking the curve.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.29%20Convergence%20History%20of%20the%20Drag%20Coefficient%20for%20Design.jpg)

Figure 2.29: Convergence History of the Drag Coefficient for Design Point 1

<!-- page: 385 -->

In the Convergence window, set Dataset to DP-1 and Curve to Mixture Species. The residuals of species mass fractions for DP-1 will be displayed. You can query the value of a specific species by left-clicking the curve.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.30%20Convergence%20of%20Species%20Mass%20Fractions%20for%20Design%20Point.jpg)

Figure 2.30: Convergence of Species Mass Fractions for Design Point 1

After 1500 iterations, the DP-1 calculation is complete, the Status column in row 1 of the Input:Design Points table is set to Updated, the results data file (.dat[.h5]) is saved, and the DP-2 calculation begins.

14. After all the design points have been updated, the status of the Input:Design Points table will be set to Updated for all the design points.

Figure 2.31: Input:Design Points Table after Calculation

| Input:Design Points ©<Filter Filter Text FO |  |  |  |  |  |  |
|---|---|---|---|---|---|---|
| DP | Mach Number | Altitude [m] | Pressure [Pa] | Temperature [K] | Reynolds Number | Status |
| 1 | 20.65 | 67300 | 7.03187 | 225.01 | 140617 | Updated 4 |
| 2 | 17.71 | 58200 | 26.0318 | 250.49 | 398029 | Updated 4 |
| 3 | 13.29 | 52400 | 56.0235 | 266.73 | 600815 | Updated 4 |

15. A Results node will be displayed in the Outline View after the simulation starts. This allows you to quickly postprocess all design point solutions, by obtaining aerodynamic coefficient plots, creating contour plots of solution fields, comparing solution fields to experimental data, and more.

<!-- page: 386 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p386_469.jpg)

16. Go to the Simulation node which provides a comprehensive view of aerodynamic coefficients across all design points. The first element in the Simulation node is Tables. In the current tutorial, five different Tables will be automatically created in the Graphics window area once the calculation is completed.

**Note:**

You can also click Tables → Export Results Tables button and the results tables will be exported to the Results folder of the current simulation and they will be visible in the Project View under the Summary folder.

Click the Table:Summary, Table:Coefficients, Table:Forces, Table:Residuals, and Table:Custom Outputs tabs at the bottom of the Graphics window to reveal each table.

<!-- page: 387 -->

• Table:Summary summarizes the flight conditions and convergence information for each design point.

**Note:**

You can see from the convergence curves that lift and drag plateaued. However, you may notice in the final column of this table that all 3 design points have not fully met the default residuals convergence criteria of 1e-5. To have the Conv. Criteria Met? column set to yes, you could relax the convergence criteria by increasing the values of Residuals Convergence Cutoff or calculate for more iterations until the default convergence criteria is met. You can go to Solve, change Convergence Criteria to Custom and Residuals Convergence Cutoff will be available within the Properties – Solve panel.

Figure 2.32: Summary Table of the Flight Conditions and Convergence Information

| Table:Summary @<Filter 4 Filter Text |  |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|---|
| Y DP | Mach | AoA [deg] | AoS [deg] | P [Pa] | T [K] | Reynolds | Avg Coeff Conv | Avg Residual | Conv Criteria Met? |
| 1 | 20.65 | 18.4 | 0.0 | 7.031872 | 225.01 | 1.4062e+05 | 2.4503e-08 | 6.5103e-05 | partially |
| 2 | 17.71 | 18.4 | 0.0 | 26.031834 | 250.49 | 3.9803e+05 | 3.9686e-08 | 1.2469e-05 | partially |
| 3 | 13.29 | 18.4 | 0.0 | 56.023457 | 266.73 | 6.0082e+05 | 7.5772e-07 | 2.0640e-06 | yes |

When the Default option is selected from the Display Aero Forces dropdown list in the Properties - Tables panel, Table:Coefficients contains the lift, drag, and moment coefficients. Moments are typically calculated in the Body-Fixed Axes, therefore, body-fixed axes moments, in addition to the lift and drag coefficients, which are Wind-Fixed Axes coefficients, have been added to the default table. The body-fixed coefficients have been distinguished from the wind-fixed axes coefficients by the use of gray color. The final three columns show convergence data for the lift and drag coefficients, as well as the maximum convergence of the three moment coefficients.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p387_470.jpg)

Figure 2.33: Results Table of the Aerodynamic Coefficients When Default Is Selected

| Table:CoefficientsFilter w Filter Text |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|
| DP | Cl | Cd | Cm-y | Cm·p | Cm-r | Cl Conv. | Cd Conv. | Max. Cm Conv. |
| 1 | -4.2872e-01 | 2.0279e+00 | -8.7363e·01 | -2.7437e-01 | 2.6851e-03 | 4.2244e-08 | 6.7626e-09 | 3.2454e-06 |
| 2 | -4.2936e-01 | 2.0205e+00 | -8.7192e-01 | -2.7169e-01 | 1.5524e-03 | 6.1309e-08 | 1.8063e-08 | 2.6951e-06 |
| 3 | -4.2593e-01 | 2.0199e+00 | -8.7037e-01 | -2.6913e-01 | 2.5591e-03 | 1.0460e-06 | 4.6940e·07 | 1.1634e-05 |

Fluent Aero currently supports the body-fixed and wind-fixed coordinate systems for displaying aerodynamic forces, moments, and coefficients. Display Aero Forces in the Properties - Tables

<!-- page: 388 -->

panel allows you to display the forces and moments, as well as their coefficients, in the bodyfixed, wind-fixed, or both coordinate systems at the same time. The images below demonstrate these options using the aerodynamic coefficients from this tutorial.

Figure 2.34: Results Table of the Aero Coefficients When Body-Fixed Axes Is Selected

| Table:Coefficients ②<Filter Filter Text |  |  |  |  |  |  |
|---|---|---|---|---|---|---|
| Y DP | Ca | Cs | Cn | Cm-y | Cm·p | Cm-r |
| 1 | 2.0595e+00 | 7.0477e-01 | 2.3330e-01 | -8.7363e-01 | -2.7437e-01 | 2.6851e-03 |
| 2 | 2.0527e+00 | 7.0540e-01 | 2.3036e-01 | -8.7192e·01 | -2.7169e·01 | 1.5524e-03 |
| 3 | 2.0510e+00 | 7.0150e-01 | 2.3341e·01 | -8.7037e·01 | -2.6913e·01 | 2.5591e·03 |

Figure 2.35: Results Table of the Aero Coefficients when Wind-Fixed Axes Is Selected

| Table:Coefficients ②<Filter Filter Text |  |  |  |  |  |  |
|---|---|---|---|---|---|---|
| Y DP | Cl | Cd | Cc | Cm-y·w | Cm-p-w | Cm-r-w |
| 1 | -4.2872e-01 | 2.0279e+00 | 7.0477e-01 | -8.2982e-01 | -2.7437e-01 | -2.7321e-01 |
| 2 | -4.2936e-01 | 2.0205e+00 | 7.0540e-01 | -8.2784e-01 | -2.7169e-01 | -2.7375e-01 |
| 3 | -4.2593e-01 | 2.0199e+00 | 7.0150e-01 | -8.2668e-01 | -2.6913e-01 | -2.7230e-01 |

When Default is selected from Display Aero Forces in the Properties - Tables panel, Table:Forces contains the lift and drag forces, as well as the moment, as shown in Figure 2.37: Results Table of the Aerodynamic Forces when Default Is Selected (p. 368). The gray color is used to differentiate between data from body-fixed axes and data from wind-fixed axes. Similar to Table:Coefficients, you can select from the same dropdown list to display forces and moments in either the bodyfixed, wind-fixed, or both coordinate systems.

Figure 2.37: Results Table of the Aerodynamic Forces when Default Is Selected

| Table:Forces @<Filter Filter Text |  |  |  |  |  |  |
|---|---|---|---|---|---|---|
|  |  |  | Mom. Yaw [N m] | Mom. Pitch [N m] | Mom. Roll [N m] |  |
|  | Lift [N] | Drag [N] | DP |  |  |  |
|  |  | 1.2821e+04 | -1.9333e+04 | -6.0714e+03 | 5.9419e+01 |  |
|  | -2.7106e+03 | 1 |  |  |  |  |
|  | -7.3903e+03 | 3.4778e+04 | -5.2528e+04 | -1.6368e+04 | 9.3523e+01 |  |
|  | 2 |  |  |  |  |  |
|  | -8.8836e+03 | 4.2128e-04 | -6.3537e+04 | -1.9646e+04 | 1.8681e+02 | 3 |

**Note:**

When you right-click Tables in the Outline View and select Export Results Tables to CSV, the displayed tables of forces and moments, along with their coefficients, will be written to Table-Coefficients.csv and Table-Forces.csv.

<!-- page: 389 -->

• Table:Residuals summarizes the final residuals as well as the number of iterations run for each design point.

Figure 2.38: Results Table of Final Residuals

| Table:Residuals @Filter Filter Text |  |  |  |  |  |  |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| T DPiteration | continuity | x-velocity | y-velocity | z-velocity | energy | n | o2 | 0 | no | eve | k | omega | intermit |  |
| 1 | 1500 | 1.6808e-06 | 1.4519e-04 | 3.0533e-04 | 1.9623e-04 | 2.5001e-06 | 2.4581e-09 | 3.8478e-09 | 5.0619e-09 | 3.3843e-09 | 7.8748e-08 |  |  |  |
|  | 1500 | 1.7165e-06 | 4.1543e-05 | 9.4042e-05 | 8.7692e-06 | 3.6774e-06 | 1.0812e-07 | 1.4493e-08 | 1.5106e-08 | 6.5183e-09 | 1.1343e-07 | 7.2469e-08 | 2.8029e-08 | 1.1990e-05 |
| 3 | 1296 | 2.5692e-06 | 9.9610e-06 | 2.6267e-06 | 2.6068e-06 | 3.6043e-06 | 9.8204e-09 | 3.7054e-08 | 2.4564e-08 | 3.1622e-08 | 6.0530e-07 | 2.6302e-06 | 6.2021e-08 |  |

• Table:Custom Outputs shows the final values of the custom outputs.

Figure 2.39: Results Table of Custom Outputs

| Table:Custom Outputs |  |  |  |
|---|---|---|---|
| Filter Filter Text 4 |  |  |  |
| Y | DP | dragPress [N] | dragVisc [N] |
| 1 |  | 12796.905 | 158.38025 |
| 2 |  | 34814.271 | 279.28429 |
| 3 |  | 41871.087 | 257.07554 |

17. Click Graphs in the Outline View to show the plots of the aerodynamic coefficients defined in Fluent Aero. At the bottom of the Properties - Graphs window, click Plot Coefficients. An X-Y plot of lift coefficient (Cl) vs. design point (DP) will appear in the Graphics window. The drag and moment coefficients can be shown by selecting Cd and Cm-y/p/r from the Curve selection drop-down list.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.40%20Lift%20Coefficient%20vs.%20Design%20Point.jpg)

Figure 2.40: Lift Coefficient vs. Design Point

<!-- page: 390 -->

18. You will now go to the Design Point (DP-# Loaded) section and visualize graphics results such as contours for a specific design point in the graphics window. After creating these graphics objects, you can easily re-use them for remaining design points. You will first analyze the graphics results for design point 3. From the Properties – Design Point (DP-# Loaded) panel,

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p390_472.jpg)

• Click Load Design Point command to load the solution file of design point 3.

19. Select Contours under Graphics. There are two methods to create a contour. One way is to rightclick on Contours, select New… and then specify the contour properties. Alternatively, you can predefine the properties from the Properties - Contours panel before creating the contour:

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p390_473.jpg)

• Set Surfaces to Walls.

• Set Field to Heat Flux.

<!-- page: 391 -->

• Uncheck to disable Auto-Compute Range.

• Set the Minimum and Maximum Value to -400000 and -30000 respectively.

• Check to enable Draw Mesh.

• Click to expand Color Map.

• Change Color Map to flame.

• Uncheck Automatically Skip Labels and set Skip to 15.

• Click Plot to create and display the contour in the Graphics window. A contour-1 node now appears under Contours.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p391_474.jpg)

contour-1

In the Graphics window, use the mouse to set the view of the contour. Right-click on contour-1 and then select Save View. This will save the current view as aero-view-contour-1 under the View option in the properties panel of contour-1.

| Contours |  |  |  |
|---|---|---|---|
| contour-1 Vectors |  |  |  |
| Pathlines Plots |  |  | Copy... Display |
| Save Image... |  |  |  |
| Save View |  |  |  |
| Scene |  |  |  |

| Properties - contour-1 |  |
|---|---|
| Draw Mesh | V |
| Overlayed Mesh | mesh--contour-1 |
| View | aero-view-contour-1 |
| Save Image | V |

**Note:**

To change graphics display settings, you can go to File → Preferences → Graphics. For example, in the Lighting section, you can set Headlight to On, and set appropriate values to both Headlight intensity and Ambient light intensity to personalize the graphics object rendering.

<!-- page: 392 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.41%20Wall%20Heat%20Flux%20Contour%20of%20DP-03.jpg)

Figure 2.41: Wall Heat Flux Contour of DP-03

20. You will now create a contour of Static Pressure on wall surfaces. Right-click on Contours, select New…. A contour-2 node now appears under Contours. Go to the Properties – contour-2 panel:

<!-- page: 393 -->

Name

contour-2

Field

Static Pressure

Surfaces

1 selected [capsule]

Use Node Values

V

Use Boundary Values

V

Display Filled Contour

V

Contour Lines

Coloring

Draw Mesh

smooth

View

aero-view-contour-1

Save Image

**Range**

Auto-Compute Range

Use Global Range

V

Minimum Value

V

Maximum Value

0

**Color Map**

0

Visible

Size

V

Color Map

100

Use Log Scale

field-velocity

Position

Type

left

4

exponential

4

Precision

2

Automatically Skip Labels

V

Skip

Text Behavior

9

Fixed Size

4

Fixed Font Size

12

Display

Save Image...

Delete

• Set Field to Static Pressure.

• Set Surfaces to capsule.

<!-- page: 394 -->

• Set View to aero-view-contour-1.

• Set Color Map to field-velocity.

• For the remaining settings, keep the default options.

• Click Display.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.42%20Wall%20Static%20Pressure%20Contour%20of%20DP-03.jpg)

Figure 2.42: Wall Static Pressure Contour of DP-03

In this solution, notice the high pressure region around the stagnation point located towards the front of the capsule (left side in image), and the low pressure region in the backside of the capsule, which is surrounded by the wake.

21. Click on Contours in the Outline View. In the Properties - Contours area, set Surfaces to Cutting Plane, Cutting Plane Normal Direction to Z, Cutting Plane Position [m] to 0.1 and Field to Mach Number. Click to Enable Auto Compute Range. Click to Disable Draw Mesh. Set Color Map to Field Velocity. Click the Plot button to show the cutting plane contour in the Graphics window.

<!-- page: 395 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.43%20Mach%20Number%20Cutting%20Plane%20Contour%20Plot.jpg)

Figure 2.43: Mach Number Cutting Plane Contour Plot

22. Navigate to Design Point (DP-3 Loaded) → Plots. The Plots options can be used to quickly display simple 2D plots of selected design points and solution variables. The Properties - Plots window will be displayed.

• Set Surfaces to Walls.

• Set Surface Cut Normal Direction to Z.

• Set Surface Cut Position [m] to 0.1.

• Set Field to Pressure Coefficient.

• Click Plot.

Since the solution for DP-3 at Z=0.1 m will be plotted in the Plots window, a cut plot using default plot options will be created and a popup panel which allows you to customize certain plot options will appear. If the field is set to Pressure Coefficient, the Invert Range option for the y-axis will be enabled.

From the Plot Options panel, set the Pattern in Curve Settings to points-square. Click Plot. The 2D cut plot in the Graphics window will be updated using these new settings.

<!-- page: 396 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.44%20Distribution%20of%20the%20Wall%20Pressure%20Coefficient%20at%20Z%20=%200.jpg)

Figure 2.44: Distribution of the Wall Pressure Coefficient at Z = 0.1m for DP-3

23. After generating all the graphics objects for design point 3, you can load a different design point and re-use these graphics objects. You also have the option to save the images of the graphics objects you created for the current design point or for all the updated design points.

• Navigate to the properties panel of the graphics objects that you want to save the image and activate the Save Image flag.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p396_479.jpg)

• You can also click on the Save Image... button from the properties panel and customize the settings for saving your image. Click Apply to save these settings.

<!-- page: 397 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p397_480.jpg)

To save all graphics objects with the Save Image flag enabled for DP-3, click Save Current DP Images from the Properties – Design Point (DP-3 Loaded) panel. Fluent Aero will iterate over all the graphics objects with the Save Image flag activated and save the images in the Results folder.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p397_481.jpg)

• To display the graphics objects for a different design point, change Design Point To Load to that design point and click Load Design Point.

• If you want to save images that have the Save Image option enabled for all the updated design points, click Save All DPs Images. The settings from the properties panel, including the specified view and save image options will be applied.

24. To further improve the convergence, you can continue to calculate the design points from the current results.

25. Go to the Input:Design Points table. Set the Status of design points that have not fully met the convergence criteria to Continue To Update. This operation can also be performed by using commands in the Design Points ribbon.

<!-- page: 398 -->

• Click Design Points in the top ribbon.

• Click Status → Set Status.

• A Set Status of Design Points dialog opens which can be used to set the status of a group of design points.

• Set Select DPs to Convergence Criteria.

• Set Filter By to Not or Partially Met.

• Set Choose a Status → Status to Continue To Update.

• Click Apply.

• The status of all the design points will be set to Continue To Update.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p398_482.jpg)

In the Outline View, under Solution → Solve, set the Iterations to 250 and click Update.

| Input:Design Points ②<Filter w Filter Text |  |  |  |  |  |  |
|---|---|---|---|---|---|---|
| Y DP | Mach Number | Altitude [m] | Pressure [Pa] | Temperature [K] | Reynolds Number | Status |
| 1 | 20.65 | 67300 | 7.03187 | 225.01 | 140617 | Continue To Update 4 |
| 2 | 17.71 | 58200 | 26.0318 | 250.49 | 398029 | Continue To Update 4 |
| 3 | 13.29 | 52400 | 56.0235 | 266.73 | 600815 | Updated 4 |

**Note:**

Other commands available in the Design Points ribbon can be useful to manage your calculation activities. For example, an alternative option to perform the Continue to Update procedure outlined above would be to use the Solve → Continue... command. This allows you to update a group of design points without needing to set their status. If you select Continue... and then select DPs – Conv. Criteria Not or Partially Met, all design points that have not met their convergence criteria will immediately Continue to Update.

<!-- page: 399 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p399_483.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.45%20Convergence%20of%20Residuals%20for%20Design%20Point%201%20Using%20Cont.jpg)

Figure 2.45: Convergence of Residuals for Design Point 1 Using Continue to Update

Notice that after completing a Continue To Update calculation, the convergence of residuals have improved and the Conv. Criteria Met? of some design points might now be set to yes in Table:Summary.

<!-- page: 400 -->

| Table:SummaryFilter 4 Filter Text |  |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|---|
| Y DP | Mach | AoA [deg] | AoS [deg] | P [Pa] | T [K] | Reynolds | Avg Coeff Conv | Avg Residual | Conv Criteria Met? |
| 1 | 20.65 | 18.4 | 0.0 | 7.031872 | 225.01 | 1.4062e+05 | 2.0312e-08 | 5.2163e-05 | partially |
| 2 | 17.71 | 18.4 | 0.0 | 26.031834 | 250.49 | 3.9803e+05 | 7.9644e-09 | 1.1907e-05 | partially |
| 3 | 13.29 | 18.4 | 0.0 | 56.023457 | 266.73 | 6.0082e+05 | 7.5772e-07 | 2.0640e-06 | yes |

**Note:**

In the above tutorial, Fluent Aero’s default solver convergence settings are used to calculate the first 1500 iterations of each design point. However, in some cases, it is possible to start the calculation with different solver settings in order to improve convergence.

For example, you could repeat the above tutorial using more aggressive solver settings by performing the steps below.

<!-- page: 401 -->

Aero Coeff Conv. Cutoff

Initialization Method

FMG Courant Number

Iterations

Convergence Settings

1500

Convergence Criteria

Custom

**Convergence Criteria**

Custom

Residuals Convergence Cutoff

1e-05

2e-05

Aero Coeff Conv. Previous Values

10

**Solution**

| Solver Methods | Default |
|---|---|
| Flow Range | Hypersonic |
| Solution Control | Steering |
| First to Higher Order Blending [%] | 100 |
| Steering Stage 1 Iterations | 100 |
| Steering Stage 2 Update CFL After | 0 |
| Steering Stage 2 Update CFL Interval | 20 |
| Initial CFL | 4 |
| Maximum CFL | 10 |
| Explicit Under-Relaxation Factor | 0.5 |
| CASM Cutoff | 100 |
| HOTR Relaxation Factor | 0.25 |
| Spatial Discretization Limiter | Cell to Face |

**©Initialization**

FMG Viscous

| FMG |
|---|
| 0.5 |
| Enabled 4 |
| Disabled 4 |

FMG Species

Initialize Between Design Points

V

**Journals**

Run Journal

Design Point Journal

Initialization Journal

| Disabled |
|---|
| Disabled |
| Disabled |

**Update**

Create a New Aero Workflow simulation, set up the Geometric Properties, Airflow Physics and Simulation Conditions as previously described in the above steps. Alternatively, you can duplicate the previous simulation, including all setups, by right-clicking the Capsule_Custom_Exploration project folder located in the Outline View and selecting Duplicate. You only need to change the solver settings.

<!-- page: 402 -->

| Capsule_Custom_Exploration |  |
|---|---|
| Capsule.cas.h5 Results | Load in Solver |
| Duplicate |  |
| Delete |  |
| DP-1 out.0001.cas.h5 | Clean-up Folder |

• In the Outline View, go to Solution → Solve. In the Properties - Solve panel, enter the following alternate settings:

– Set the Iterations to 1500.

– Set Convergence Settings to Custom. This will reveal additional options that can be useful to modify to attempt to improve the convergence or the speed of convergence.

Set the Convergence Criteria to Custom. This will reveal the convergence cutoff values for residuals and aero coefficients, which can be modified to either improve or relax the convergence. Change the Flow Range from Automatic to Hypersonic. This will reveal solution steering settings.

– Right-click Solve from the Outline View and select the Show Default Settings command.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p402_485.jpg)

– From the Show Default Settings panel, change Flow Range to Hypersonic and press Apply. This will show the Convergence Settings set as Default that have been previously applied in the first part of this tutorial inside the Properties - Solve panel.

<!-- page: 403 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p403_486.jpg)

– Increase the Initial Courant Number from 1 to 4.

• Press Update to launch the calculation. With these more aggressive settings, the calculations will converge faster.

26. After completing the current simulation, you can close the solver by right-clicking Capsule_Custom_Exploration from the Outline View and selecting Close Solver. An information panel will appear to ask you if you want to save the case file or not. Click Yes to save the case file and preserve all the post-processing graphics settings.

27. Close the project and exit Fluent Aero. From the ribbon, select Project → Close to close a project. Next, select File → Exit and the Fluent Aero workspace will be closed.

# Part II – Earth Re-Entry Simulation at High Altitudes

In this section, you will simulate a re-entry mission at high altitudes where flight conditions of a design point are in the transitional flow regime of rarefied gases. To enhance the accuracy of simulations at these conditions, an 11-species air mixture is used to account for ionization.

1. Open the project created in Part I – Earth Re-Entry Simulation (p. 353).

2. In the Project ribbon, select Simulations → New Aero Workflow and browse to and select the Capsule.msh.h5 file. A New Simulation window will appear. Enter the Name of the New Simulation as High_Altitude_ReEntry and check Load in Solver.

3. Set the Geometry Properties as in Part I – Earth Re-Entry Simulation (p. 353).

4. In the Setup tree, go to Airflow Physics. A Properties – Airflow Physics window appears below the Outline View window. Go to the File → Preferences… → Aero and enable Advanced Settings. This will reveal the Transitional Regime Threshold above which the transitional regime for rarefied gases starts.

<!-- page: 404 -->

| Properties – Airflow Physics |  |  |
|---|---|---|
| Solver |  |  |
| Type | Density based | A |
| Models |  |  |
| Viscous | K-Omega SST | 4 |
| Corner Flow Correction | Disabled | 4 |
| Reactions | Enabled |  |
| Two Temperature | Enabled | 4 |
| Knudsen Number Criterion | Enabled | 4 |
| Transitional Regime Threshold | 0.01 |  |
| Materials |  |  |
| Air Properties | Air - 11 Species (Park) | 4 |
| Mass Fractions | [0, 0.233, 0, 0, 0, 0, 0, 0, 0, 0, 0.767] | Edit... |

• In the Solver section:

– Set Type to Density based.

• In the Models section:

– Set Viscous to K-Omega SST.

– Set Corner Flow Correction to Disabled

– Set Reactions to Enabled. When enabled, you will be able to use a mixture representation of Earth's atmosphere in Materials and the Two Temperature model will be automatically set to Enabled.

**Note:**

The Two Temperature model is used to improve accuracy of hypersonic flow simulations, like those used in this tutorial. It is only available if you have access to the cfd_hsf license increment and the hsf library. If you are unable to set the Two Temperature model to Enabled, you may not have access to this license increment or the hsf library. Contact your Ansys representative to add these resources if needed.

– Set Knudsen Number Criterion to Enabled.

– Set Transitional Regime Threshold to 0.01.

• In the Materials section:

<!-- page: 405 -->

– Set Air Properties to Air - 11 Species (Park).

– Set Mass Fractions to [0, 0.233, 0, 0, 0, 0, 0, 0, 0, 0, 0.767] by clicking the Edit… button located on the right-hand side of the mass fractions display box. Set the species fractions within the panel that appears.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p405_487.jpg)

5. In the Setup tree, select Simulation Conditions. A Properties – Simulation Conditions window appears below the Outline View window.

<!-- page: 406 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p406_488.jpg)

Enter the Mach Number and Altitude [m] cells from DP-1 and DP-2 into the table, as shown in Figure 2.46: Input:Design Points Table of a Custom Exploration With 2 Design Points (p. 386). When you enter the conditions for DP-2, a Knudsen Number column appears automatically because its Knudsen number is greater than the default threshold of 0.01 for the rarefied gas transitional flow regime. The orange color indicates that the Knudsen Number Criterion in Airflow Physics will be used for DP-2.

Figure 2.46: Input:Design Points Table of a Custom Exploration With 2 Design Points

| Y DP | Mach Number | Altitude [m] | Pressure [Pa] | Temperature [K] | Knudsen Number | Status |
|---|---|---|---|---|---|---|
| 1 | 29.34 | 80137 | 0.866109 | 196.38 | 0.00152996 | Needs Update 4 |
| 2 | 30.23 | 91797 | 0.105342 | 187.31 | 0.0119661 | Needs Update 4 |

<!-- page: 407 -->

6. Keep the default settings in the Component Groups section.

7. Go to Solution → Files in the Outline View.

| Properties - Files | 回< |
|---|---|
| ©Case Files |  |
| Write Case Files | Enabled |
| ©Solution Files |  |
| Write Solution Files | Enabled |
| Autosave Intermediate Solution Files | Disabled |
| Post-Processing Output |  |
| Write Post Files | Disabled |

• Keep the default settings.

8. Select Solve.

| Properties - Solve |  |
|---|---|
| Iterations | 2000 |
| Convergence Settings | Robust |
| Convergence Criteria | Default |

• Set Convergence Settings to Robust. Iterations automatically sets to 2000.

• Keep Convergence Criteria to Default.

9. Click the Update button. The simulation will begin with DP-1 and then progress to DP-2 once completed. The DP-1 residuals plot will appear in the Convergence window on the right side of the screen.

<!-- page: 408 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.47%20Convergence%20of%20the%20Residuals%20for%20Design%20Point%201.jpg)

Figure 2.47: Convergence of the Residuals for Design Point 1

10. The convergence curves of the Residuals and Mixture Species groups will now be combined. In the Convergence window, select [...] → Plot settings → Add to plot. You can now select and add curves to Curve → Residuals.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p408_490.jpg)

In the Add curve dialog, select Mixture Species under Add curve to plot and press OK. This will add all the species residuals under Mixture Species to Residuals.

<!-- page: 409 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p409_491.jpg)

11. In the New curve dialog, under New curve name as Residuals – All and press OK.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p409_492.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p409_493.jpg)

Set Dataset to DP-2 in the Convergence window and repeat the steps to create the combined residuals plot for DP-2.

<!-- page: 410 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p410_494.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p410_495.jpg)

12. In the Convergence window, set Dataset to DP-2 and Curve to drag-coefficient. Select […] → Plot settings → Add File. This allows you to select a file and append its data to the current curves.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p410_496.jpg)

In the Open File dialog, navigate to and select out.0001.fconverg in the Results folder of the current simulation. On the second panel that appears, enter DP-1 as Tag for the new dataset.

New plot dat...?X

Tag for the new dataset

<!-- page: 411 -->

13. You can now use the […] → Plot settings → Add to plot to combine the history of the drag coefficient from these two design points in the same plot.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.48%20Convergence%20History%20of%20the%20Drag%20Coefficient%20for%20Design.jpg)

Figure 2.48: Convergence History of the Drag Coefficient for Design Point 1 and 2

14. In the Graphics window area, select Table:Summary where flight conditions and convergence information can be found. You can see from the convergence curves that the convergence of lift and drag plateaued. However, you may notice in the final column of this table that both design points have not fully met the default residuals convergence criteria of 1e-5. You could relax the convergence criteria by increasing the values of Residuals Convergence Cutoff to have the Conv. Criteria Met? column set to yes or run the calculations for more iterations until the default convergence criteria is met.

| Table:SummaryFilter 4 Filter Text |  |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|---|
| DP | Mach | AoA [deg] | AoS [deg] | P [Pa] | T [K] | Reynolds | Avg Coeff Conv | Avg Residual | Conv Criteria Met? |
| 1 | 29.34 | 18.4 | 0.0 | 0.866109 | 196.38 | 2.8436e+04 | 7.5851e-05 | 1.0624e-04 | partially |
| 2 | 30.23 | 18.4 | 0.0 | 0.105342 | 187.31 | 3.7461e+03 | 8.4916e-06 | 1.8984e-04 | partially |

15. Select Table:Residuals to verify the final residuals as well as number of iterations run for each design point. Notice that the columns of k and omega are empty for DP-2 since laminar flow was imposed by the Knudsen Number Criterion.

<!-- page: 412 -->

| DP | iteration | continuity | x-velocity | y-velocity | z-velocity | energy | k | omega |  |  |
|---|---|---|---|---|---|---|---|---|---|---|
| 1 | 2000 | 1.4582e-04 | 6.5937e-04 | 5.4105e-04 | 2.5969e-04 | 1.6728e-04 | 1.2002e-04 | 3.3768e-07 |  |  |
| 2 | 2000 | 1.8181e-05 | 1.7249e-04 | 1.0471e·04 | 4.5321e-05 | 1.4728e-03 |  |  |  |  |
|  |  |  |  |  |  |  |  |  |  |  |
| n | o2 |  | no | n+ | o2+ | o+ | no+ | n2+ | e | eve |
| 7.4998e-08 | 6.4001e-08 | 1.3664e-07 | 9.7943e-08 | 6.0061e-08 | 1.2168e-07 | 6.1994e-08 | 9.8383e-08 | 8.3366e-08 | 8.4734e-08 | 1.7882e-05 |
| 4.7493e-10 | 1.4856e-09 | 1.0925e-09 | 1.2273e-09 | 9.4204e-11 | 7.4940e-11 | 2.9653e-10 | 1.7813e-10 | 3.5073e-11 | 1.2931e-10 | 1.2239e-03 |

16. The Results node in the Outline View allows you to quickly post-process results by obtaining aerodynamic coefficient plots, creating contour plots of solution fields, comparing solution fields to experimental data, and more. For more information, refer to Part I – Earth Re-Entry Simulation (p. 353). In this section, you will only generate contour plots of Mach number and molar concentration of electron. Go to Results -> Design Point (DP-# Loaded). From the properties panel, set Design Point to Load to 2 and click the Load Design Point button.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p412_498.jpg)

17. Left-click Contours from the Outline View to display the Properties – Contours window.

<!-- page: 413 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p413_499.jpg)

• Set Surfaces to Selected Surfaces.

• Set Selected Surfaces to sym and capsule.

• Set Field to Mach Number.

• In the Color Map section:

– Set Color Map to cyan-yellow.

– Uncheck Automatically Skip Labels and set Skip to 15.

– Click the Plot button and adjust your view within the Graphics window.

<!-- page: 414 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.49%20Contour%20Plot%20of%20Mach%20Number.jpg)

Figure 2.49: Contour Plot of Mach Number

In the Properties – Contours panel, change only Field to Species – Molar Concentration of e. Click the Plot button. Contours of the electron molar concentration will be displayed. The electron concentration is in the area behind the shock and the maximum electron molar density is 8.01e-9 kmol/m3, which is about 4.82e18 of electrons per cubic meter.

<!-- page: 415 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.50%20Contour%20Plot%20of%20Molar%20Concentration%20of%20Electron.jpg)

Figure 2.50: Contour Plot of Molar Concentration of Electron

18. After completing the current simulation, you can close the solver by right-clicking High_Altitude_ReEntry from the Outline View and selecting Close Solver. An Information dialog box will appear asking you to save the case file, click Yes to save the case file and preserve all the post-processing graphics settings.

# Part III – Modeling the Flow Around an Entry Capsule in Martian Atmosphere

In this section, you will simulate a Mars entry condition based on the flight path of the Viking lander mission 2 using the same capsule geometry as in Part I – Earth Re-Entry Simulation (p. 353). In this case, to improve accuracy of simulations, the air mixture of the Martian atmosphere is used.

1. Open the project created in Part I – Earth Re-Entry Simulation (p. 353).

2. In the Project’s ribbon, select Simulations → New Aero Workflow, and browse to and select the Capsule.msh.h5 file. A New Simulation window will appear. Enter the Name of the New Simulation as Mars_Entry_Mission, and check Load in Solver.

3. Set the Geometry Properties as in Part I – Earth Re-Entry Simulation (p. 353).

4. In the Setup tree, go to Airflow Physics. A Properties – Airflow Physics window appears below the Outline View window. Go to the File → Preferences… → Aero and enable Advanced Settings. This will reveal the Transitional Regime Threshold above which the transitional regime for rarefied gases starts.

<!-- page: 416 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p416_502.jpg)

• In the Solver section:

– Set Type to Density based.

• In the Models section:

– Set Viscous to K-Omega SST.

– Set Reactions to Enabled. When enabled, you will be able to use a mixture representation of the Martian atmosphere in Materials and the Two Temperature model will be automatically set to Enabled.

**Note:**

The Two Temperature model is used to improve accuracy of hypersonic flow simulations, like those used in this tutorial. It is only available if you have access to the cfd_hsf license increment and the hsf library. If you are unable to set the Two Temperature model to Enabled, you may not have access to this license increment or the hsf library. Contact your Ansys representative to add these resources if needed.

– Set Knudsen Number Criterion to Enabled.

– Set Transitional Regime Threshold to 0.01.

• In the Materials section:

– Set Air Properties to Mars - 8 Species.

<!-- page: 417 -->

– Set Mass Fractions to [0, 0, 0, 0, 0.97, 0, 0, 0.03] by clicking the Edit… button located on the right-hand side of the mass fractions display box. Set the species fractions within the panel that appears.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p417_503.jpg)

5. In the Setup tree, select Simulation Conditions. A Properties – Simulation Conditions window appears below the Outline View window.

<!-- page: 418 -->

| Altitude Parameter |
|---|
| Distribution Constant |
| 47419 Flight Altitude [m] |
| 4.1272 Atmospheric Static Pressure [Pa] |
| 158.3 Atmospheric Static Temperature [K] |

| Temperature |
|---|
| Constant |
| 2000 |

**Properties - Simulation Conditions**

**©Design Points**

**©Flight Conditions**

**©Flow Direction**

**©Pressure and Temperature**

**©Turbulence**

Parameter Distribution: Turbulent Intensity Turbulent Intensity [%] Distribution: Turbulent Viscosity Ratio Turbulent Viscosity Ratio

Intensity and Viscosity Ra Constant 4 0.08 Constant 4 1e-5

**Wall Conditions**

Apply to All Walls

**©Thermal Conditions**

Parameter

Distribution

Temperature [K]

**©Custom Inputs and Outputs**

Use Custom Input Parameters

Use Custom Output Parameters

• Set the Number of Design Points to 1.

• In the Flow Speed section:

– Set Parameter to True Airspeed.

– Set Distribution to Constant.

– Set True Airspeed [m/s] to 4563.1.

• In the Flow Direction section:

– Set Parameter to AoA.

<!-- page: 419 -->

– Set Distribution: Angle of Attack to Constant.

– Set Angle of Attack [deg] to 18.4.

• In the Pressure and Temperature section:

– Set Parameter to Altitude.

– Set Distribution to Constant.

– Set Flight Altitude [m] to 47419. The Atmospheric Static Pressure [Pa] and Atmospheric Static Temperature [K] will be automatically computed based on the analytical altitude profiles created from the Viking lander re-entry profiles.

• In the Turbulence section:

– Set Parameter to Intensity and Viscosity Ratio.

– Set both Distribution: Turbulent Intensity and Turbulent Viscosity to Constant.

– Set Turbulent Intensity [%] to 0.08.

– Set Turbulent Viscosity Ratio to 1e-5.

• In the Wall Conditions section:

– Enable Apply to All Walls.

– In the Thermal Conditions section:

→ Set Parameter to Temperature.

→ Set Distribution to Constant.

→ Set Temperature [K] to 2000.

6. After setting the Simulation Conditions, Fluent Aero automatically calculates the Knudsen number (Kn). If any design point has a Knudsen number above the threshold of the transitional flow regime of rarefied gases, it will automatically be displayed in the input table. You can also manually show Knudsen number by right-clicking Simulation Conditions and selecting the Show Knudsen Number. The Knudsen number of the current simulation is grayed out, indicating it is below the default threshold of 0.01 for the transitional regime. Consequently, the Knudsen Number Criterion that imposes laminar flow and partial slip wall conditions will not be applied to the current design point.

<!-- page: 420 -->

| Outline View |  |
|---|---|
| Filter Text à |  |
| oneram6-wing (loaded) Setup R Geometric Properties Airflow Physics Simulation Conditions Create Design Points Table Reload Design Points Table from Results Add Design Point |  |
| Componen Solution Files Solve |  |
| Refresh Input Table Status Set Status of Design Points Save Status of Design Points |  |
| Import Data File to DP Table |  |
| Export DP Table to Data File Show Knudsen Number |  |
| Hide Unused Items |  |
| Expand All Collapse All |  |

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p420_504.jpg)

7. Keep the default Component Groups settings.

8. Go to Solution → Files in the Outline View.

<!-- page: 421 -->

| Grap | Convergence | Input:Design Points | Table:Summary |  | Table:Forces | Table:Residuals | Table:Custom Outputs | Graphs |
|---|---|---|---|---|---|---|---|---|
|  |  |  |  |  |  |  |  |  |

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p421_505.jpg)

• Keep the default settings.

9. Select Solve.

• Set Iterations to 1000.

• Keep Convergence Settings and Convergence Criteria to Default.

10. Click the Update button located at the bottom of the Properties - Solve panel. The simulation will first initialize using the flight conditions of DP-1 and then DP-1 will begin to iterate. The residuals plot of DP-1 will appear in the Convergence window located on the right of the screen.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.51%20Convergence%20of%20the%20Residuals%20for%20Design%20Point%201.jpg)

Figure 2.51: Convergence of the Residuals for Design Point 1

<!-- page: 422 -->

In the Convergence window, set Dataset to DP-1 and Curve to drag-coefficient. The evolution of the drag coefficient for DP-1 will be displayed. You can query the value of the drag coefficient by left-clicking the curve.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.52%20Convergence%20History%20of%20the%20Drag%20Coefficient%20for%20Design.jpg)

Figure 2.52: Convergence History of the Drag Coefficient for Design Point 1

11. Go to the Graphics window area and select Table:Summary where flight conditions and convergence information can be found. You can see from the convergence curves that the convergence of lift and drag plateaued. However, you may notice in the final column of this table that DP-1 has not fully met the default residuals convergence criteria of 1e-5. You could relax the convergence criteria by increasing the values of Residuals Convergence Cutoff to have the Conv. Criteria Met? column set to yes or calculate for more iterations until the default convergence criteria is met.

| Table:Summary |  |  |  |  |  |  |  |  |  | ②< |
|---|---|---|---|---|---|---|---|---|---|---|
| Filter 4 | Filter Text |  |  |  |  |  |  |  |  | 1 |
| Y DP | Mach | AoA [deg] | AoS [deg] | P [Pa] | T [K] | Reynolds | Avg Coeff Conv | Avg Residual | Conv Criteria Met? |  |
| 1 | 22.534791 | 18.4 | 0.0 | 4.127174 | 158.3 | 2.5016e+05 | 3.1188e-07 | 3.8404e-06 | partially |  |

12. The Results node in the Outline View allows you to quickly post-process results by obtaining aerodynamic coefficient plots, creating contour plots of solution fields, comparing solution fields to experimental data, and more. For more information, refer to Part I – Earth Re-Entry Simulation (p. 353).

You will generate a contour plot of the CO2 mass fraction below. Left-click Contours from the Outline View to display the Properties – Contours window.

• Set Surfaces to Selected Surfaces.

<!-- page: 423 -->

• Set sym and capsule as Selected Surfaces.

• Set Field to Species – Mass Fraction of co2.

• Click to expand Color Map.

• Set Color Map to field-temperature.

• Uncheck Automatically Skip Labels and set Skip to 15.

• Click the Plot button. From the Graphics window, adjust the view.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p423_508.jpg)

<!-- page: 424 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.53%20Contour%20Plot%20of%20CO2%20Mass%20Fraction.jpg)

Figure 2.53: Contour Plot of CO2 Mass Fraction

13. After completing the current simulation, you can close the solver by right-clicking Mars_Entry_Mission from the Outline View and selecting Close Solver. An Information dialog box will appear asking you to save the case file, click Yes to save the case and preserve all the post-processing graphics settings.

14. Close the project and exit Fluent Aero by selecting Project → Close followed by File → Exit to close the Fluent Aero workspace.

### 2.3. Introduction to Aircraft Component Groups and Computing Aerodynamic Coefficients on an Aircraft at Different Flight Altitudes and Engine Regimes

The objective of this tutorial is to introduce the aircraft Component Groups feature in Fluent Aero and to compute the flow around a common commercial aircraft at different flight Altitudes, Mach and engine regimes. The aircraft considered is the NASA Common Research Model (CRM) in the wing-body-nacellepylon (WBNP) configuration. The flight conditions used in this tutorial represent examples of climb and nominal cruise conditions and are for demonstration purposes only.

Download the fluent_aero_tutorial.zip file .

Unzip fluent_aero_tutorial.zip to your working directory.

Extract the CRM_WBNP_Aircraft.msh.h5 file for this tutorial. The grid consists of 1.2M nodes and 2.4M cells. Five layers of prisms are grown off the aircraft’s wall boundaries and the remainder of the computational domain is filled with tetrahedral cells. The limits of the computational domain are defined by a hemispherical boundary defined as a pressure-farfield boundary type, and a flat circular boundary

<!-- page: 425 -->

defined as a symmetry plane in the Z direction. This .msh file therefore meets the General Case File or Mesh File Requirements. However, the mesh is very coarse, and therefore should be used for demonstration purposes only.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.54%20View%20of%20the%20Mesh%20Around%20the%20Aircraft.jpg)

Figure 2.54: View of the Mesh Around the Aircraft

1. Launch Fluent on your computer. On the Fluent Launcher panel that appears, set the Capacity Level to Enterprise. Then select Aero. Set the number of Solver Processes to 4-8. Click Start.

2. In the Fluent Aero workspace, go to File → Preferences.... In the Preferences window, go to the Aero menu and ensure Use Custom Solver Launch Settings, Show Solution Workspace and Enable Solution Workspace Graphics are disabled. Disabling these settings is the preferred approach for running Fluent Aero simulations on your local machine.

Workspaces

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p425_511.jpg)

Options

Use Custom Solver Launch Settings

Show Solution Workspace on Launch Enable Solution Workspace Graphics

3. When Fluent Aero first opens, the Project tab will be displayed by default. In the Project ribbon panel, select Project → New… and enter Fluent_Aero_Tutorial_03 to create a new project folder.

4. In the Project ribbon, select Simulation → New Aero Workflow, and browse to and select the CRM_WBNP_Aircraft.msh.h5 file. A New Simulation window will appear. Enter the Name of the New Simulation as CRM_WBNP_Aircraft, and check Load in Solver.

<!-- page: 426 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p426_512.jpg)

| < Project View |
|---|
| Name |
| CRM_WBNP_Aircraft (loaded) |
| CRM_WBNP_Aircraft.cas.h5 Ca |

5. The case file will open and a background solver session will load. A new simulation folder will be created in your project folder. Fluent Aero will convert the .msh.h5 grid file to a .cas.h5 format case file and the latter will be imported in the simulation folder as CRM_WBNP_Aircraft.cas.h5.

6. After the case file has been successfully loaded, a new Setup tree appears under CRM_WBNP_Aircraft (loaded) in the Outline View window.

Geometric Properties

≈ Airflow Physics

Simulation Conditions

Component Groups

Solution

巴 Files

Solve

While importing, Fluent Aero will search for and find the pressure-far-field zone that defines the external boundary of the domain. Its presence will cause Fluent Aero to determine that this case is using a Freestream domain type, and the following message will be reported in the Console.

<!-- page: 427 -->

7. In the Outline View window, under the Setup tree, go to Geometric Properties. A Properties – Geometric Properties window appears below the Outline View. Define the orientation of the geometry within the computational domain, which is used to compute the aerodynamic forces.

| Properties - Geometric Properties |  |
|---|---|
| Domain Type | Freestream |
| Domain Dimension | 3D |
| Lift Direction at AoA = 0 Degrees | Y+ |
| Drag Direction at AoA = 0 Degrees | X+ |
| Pitching Moment Direction | Z- |
| Moment Center: X Position [m] | 33.678 |
| Moment Center: Y Position [m] | 4.52 |
| Moment Center: Z Position [m] | 0 |
| Reference Length [m] | 7.005 |
| Reference Area [m^2] | 167.513 |
| Compute Projected Area | □ |

• Set Domain Dimension to 3D.

• Set Lift Direction at AoA = 0 degree to Y+.

• Set Drag Direction at AoA = 0 degree to X+.

• Set the Moment Center X-, Y- and Z-Position [m] to 33.678, 4.520, and 0, respectively.

• Set the Reference Length [m] to 7.005.

• Set the Reference Area [m^2] to 167.513 which is the reference wing area.

• Alternatively, you can use Compute Projected Area to calculate the reference area.

– Enable Compute Projected Area.

– From the Projected Surface Areas panel

→ Set Projection Direction to Y.

→ Keep Min Feature Size [m] as 0.001.

→ In the Walls section, select all walls staring with wing-.

→ Press Compute. The reference wing area will be computed and displayed.

→ Press Use as Ref. Area to use the computed area as the Reference Area [m^2] in the Properties – Geometric Properties panel.

<!-- page: 428 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p428_513.jpg)

**8. In the Setup tree, go to Airflow Physics.**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p428_514.jpg)

• In the Solver section:

– Set Type to Density based.

• In the Models section:

– Set Viscous to K-Omega SST.

– Set Reactions to Disabled.

– Set Two Temperature to Disabled.

– Set Knudsen Number Criterion to Disabled.

• In the Materials section:

<!-- page: 429 -->

– Set Air Properties to Air default.

9. You will now set up the Freestream flight conditions. Two design points will be created. The first DP represents an example of a climb condition and the second DP corresponds to a nominal cruise condition and they are for demonstration purposes only. In the Setup tree, go to Simulation Conditions. In the Properties – Simulation Conditions window,

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p429_515.jpg)

• Set the Number of Design Points to 2

• In the Flow Speed section,

– Set Parameter to Mach.

Set Distribution to Custom. An empty column will appear in the Input: Design Points table where you can set the Mach Number for each design point.

<!-- page: 430 -->

• In the Flow Direction section,

– Set Parameter to AoA.

– Set Distribution: Angle of Attack to Custom An empty column will appear in the Input: Design Points table where you can set the Angle of Attack for each design point. You will enter these conditions in the next step.

• In the Pressure and Temperature section,

– Set Parameter to Altitude.

– Set Distribution to Custom. An empty column will appear in the Input: Design Points table where you can set the Altitude for each design point.

• Fill the Mach Number, Angle of Attack [deg] and Altitude [m] columns with the values shown below. The Pressure [Pa] and Temperature [K] columns will be automatically computed from the International Standard Atmosphere model at the altitude of each design point.

| Input:Design Points Filter w Filter Text |  |  |  |  |  |  |
|---|---|---|---|---|---|---|
| DP | MachNumber | Angle ofAttack [deg] | Altitude [m] | Pressure [Pa] | Temperature[K] | Status |
| 1 | 0.52 | 2.25 | 5600 | 49826.9 | 251.75 | Needs Update |
| 2 | 0.78 | 1.04 | 11000 | 22632.1 | 216.65 | Needs Update |

• In the Turbulence section,

– Set Parameter to Intensity and Viscosity Ratio.

– Set both Distribution: Turbulent Intensity and Turbulent Viscosity to Constant.

– Set Turbulent Intensity [%] to 0.08.

– Set Turbulent Viscosity Ratio to 1e-5.

• In the Wall Conditions section:

– Enable Apply to All Walls.

– In the Thermal Conditions section:

→ Set Parameter to Heat Flux.

→ Set Distribution to Constant.

→ Set Heat Flux [W/m2] to 0.

10. You will now create several aircraft components which will allow you to define some component specific inputs and outputs. In the Setup tree, go to Component Groups. In the Properties –

<!-- page: 431 -->

Component Groups window, click Manage Components. The Component Manager panel will appear.

11. Use the Component Manager to create an Engine type component:

• In the New Component section, set Type to Engine and a default group name Engine_01 will appear.

• Use Create>> to add Engine_01 into Existing Components.

All the boundary zones that have not been assigned to any group are listed under Available Zones. An Engine type group is a specific type of group which contains three different Component Parts:

• Exhaust

• Intake

At least one boundary zone must be added to the Exhaust and Intake Component Parts.

• Nacelle

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p431_516.jpg)

• From Available Zones, select engine-inlet and use the Add>> button to add it to the Intake component part.

<!-- page: 432 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p432_517.jpg)

• Select and add engine-nozzle to the Exhaust part.

• Select and add all the remaining boundary zones starting with engine- to the Nacelle part. The Engine_01 component group is now successfully created.

<!-- page: 433 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p433_518.jpg)

12. Use the Component Manager to create a Wing type component:

• From the New Component section, change Type to Wing.

• Use Create>> to add Wing_01 to the Existing Components.

• From Available Zones, select all the boundary zones that start with wing and use Add>> to add them to the Walls component parts.

<!-- page: 434 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p434_519.jpg)

13. Use the Component Manager to create a General type component:

• Change Type in the New Component to General.

• Change Name to Fuselage.

• Use Create>> to add the Fuselage group to Existing Components.

• From the Available Zones, select all the boundary zones with the fuselage- prefix and use Add>> to add them to the All component part.

<!-- page: 435 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p435_520.jpg)

14. Click OK to close the Component Manager. The three new Component Groups will appear in the Outline View in addition to the default Freestream and Other groups.

15. From Outline View → Component Groups, expand the Engine_01 component and select engineinlet which is a pressure-outlet type boundary zone. You will now set up the engine conditions.

<!-- page: 436 -->

**CRM_WBNP_Aircraft (loaded) Setup**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p436_521.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p436_522.jpg)

• In the Properties – engine-inlet window:

– Change Conditions to Edit.

– Set Static Pressure to Custom to apply different Static Pressure [Pa] for each design point.

– Change the default Parameter Name to inlet_P.

<!-- page: 437 -->

A custom expression for the Static Pressure [Pa] will be created in the solution workspace with the name inlet_P. A column named inlet_P [Pa] will be added to the Input:Design Points table. You will enter the values of inlet_P [Pa] in a later step.

| Input:Design Points Filter Filter Text |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|
| DP | MachNumber | Angle ofAttack [deg] | Altitude[m] | Pressure[Pa] | Temperature[K] | inlet_P [Pa] | Status |
| 1 | 0.52 | 2.25 | 5600 | 49826.9 | 251.75 |  | Needs Update |
| 2 | 0.78 | 1.04 | 11000 | 22632.1 | 216.65 |  | Needs Update |

16. Select engine-nozzle to set boundary conditions at the engine exhaust.

**Note:**

The engine exhaust surface in this tutorial is a single flat circular disk that accounts for the fan and the core airflow and therefore cannot well represent the double-flow design of a typical aircraft engine. In this manner, the engine thrust computed in the current tutorial is for demonstration purposes only.

| Properties - engine-nozzle |  |
|---|---|
| Name | engine-nozzle |
| Part | Exhaust |
| Type | mass-flow-inlet |
| ©Airflow |  |
| Conditions | Edit |
| Static Pressure | Custom |
| Parameter Name | nz_P |
| Total Temperature | Custom 4 |
| Parameter Name | nz_T0 |
| Mass Flow Rate | Custom 4 |
| Parameter Name | nz_mf |
| Turbulence Specification | Intensity and Viscosity Ratio |
| Turbulent Intensity [%] | 5 |
| 10 |  |
| Turbulent Viscosity Ratio |  |

• In the Properties – engine-nozzle window:

– Change Conditions to Edit.

<!-- page: 438 -->

Change Static Pressure, Total Temperature and Mass Flow Rate to Custom to apply different Static Pressure [Pa], Total Temperature [K] and Mass Flow [kg/s] for each design point.

Change the default parameter names to nz_P, nz_T0 and nz_mf respectively. Three custom expressions will be created in the solution workspace and will appear in the Input:Design Points table. Fill the table with the values as shown below.

Figure 2.55: Input:Design Points Table With 2 Design Points

| Input:Design PointsFilter 4 Filter Text |  |  |  |  |  |
|---|---|---|---|---|---|
|  |  |  |  |  |  |
| A DP | Mach Number | Angle of Attack [deg] | Altitude [m] | Pressure [Pa] | Temperature [K] |
| 1 | 0.52 | 2.25 | 5600 | 49826.9 | 251.75 |
| 2 | 0.78 | 1.04 | 11000 | 22632.1 | 216.65 |
| nz_P [Pa] nz_T0 [K]630 49650 780 36000 |  |  |  |  |  |
| nz mf [kg/s] | nz P [Pa] | nz T0 [K] | inlet P [Pa] | Status |  |
|  | 49650 |  | 36000 | Needs Update |  |
|  | 21270 |  | 14500 | Needs Update |  |

– Keep the default turbulence settings.

17. Notice that there are 2 design points and 11 columns in the table. The first and second design points represent an example of climb and nominal cruise conditions respectively. Their flight conditions are provided for demonstration purposes only. The first column specifies the design point number and cannot be edited. The second to fourth columns contain the Mach Number, Angle of Attack [deg] and Altitude [m] and can be edited since these are custom parameters. Pressure [Pa] and Temperature [K] columns cannot be edited, as they will be automatically calculated from Altitude [m]. The next four columns define the boundary conditions of the Engine_01 group. They allow you to input conditions corresponding to different engine regimes. The last column is set to Needs Update for both design points since they have not yet been calculated.

18. Next, enable additional output variables relevant to your components.

• In the Setup tree, go to Component Groups.

• In the Properties – Component Groups window:

– Click the Manage Outputs button to enable component specific output parameters.

• From the Manage Component Outputs panel:

– Check the Active box of the Freestream, Fuselage, Wing_01 and Engine_01 components.

– Check the Monitor? box of the Wing_01 component.

<!-- page: 439 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p439_523.jpg)

Because Active is enabled, the mass flow balance of the Freestream group, the lift and drag forces of the Fuselage and Wing_01 components as well as the thrust and mass flow balance of Engine_01 will be calculated and summarized in Table:Component Outputs when the calculation terminates. Since Monitor? is enabled, the evolution of the Wing_01 Lift and Drag outputs will be plotted in the Convergence plot.

Click OK to close this panel.

19. Go to Solution → Files in the Outline View. This step allows you to control the output files that are written per design point. Keep the default options.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p439_524.jpg)

**20. Go to Solution → Solve.**

<!-- page: 440 -->

| < Properties - Solve |  |
|---|---|
| Iterations | 500 |
| Convergence Settings | Default |
| Convergence Criteria | Custom |
| Convergence Criteria |  |
| Residuals Convergence Cutoff | 3e-5 |
| Aero Coeff Conv. Cutoff | 2e-5 |
| Aero Coeff Conv. Previous Values | 10 |
|  |  |
| Update |  |

• Set Iterations to 500.

• Keep Convergence Settings to Default.

• Set Convergence Criteria to Custom.

• Set Residuals Convergence Cutoff to 3e-5.

• Set Aero Coeff Conv. Cutoff to 2e-5.

• Keep Aero Coeff Conv. Previous Values as 10.

21. Click the Update button at the bottom of the Properties - Solve panel.

The calculation will start, and the first design point, DP-1 will be simulated. A Convergence window will appear in place of the Graphics window and display the residuals and monitors for DP-1.

Design point DP-1 will run until the total number of Iterations (500) or the Residuals Convergence Cutoff (3e-5) and Aero Coeff Conv. Cutoff (2e-5) values have been satisfied, whichever comes first.

22. Look at the convergence history of the simulation in the Convergence window on the right of your screen. Set Dataset to DP-1 and the Curve to Residuals to view the continuity, x-, y-, z-velocity, energy, and turbulence residuals for the first design point. You can left-click a residual curve to show the iteration number and the corresponding residual value. The residual of x-velocity at iteration 392 is shown and equals to 2.9389e-5 which is below the Residuals Convergence Cutoff (3e-5). The remaining residuals of the DP- 1 have also met the Residuals Convergence Cutoff criteria.

<!-- page: 441 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.56%20Convergence%20of%20Residuals%20for%20Design%20Point%201%20·DP-1.jpg)

Figure 2.56: Convergence of Residuals for Design Point 1 (DP-1)

23. In the Convergence window, set Curve to report_wing_01_lift. The evolution of the lift force on Wing_01 for DP-1 will be displayed. Left-click the last iteration of the lift-force plot, to show the value of the lift at the last iteration.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.57%20Convergence%20History%20of%20the%20Lift%20Force%20from%20the%20Wing_01.jpg)

Figure 2.57: Convergence History of the Lift Force from the Wing_01 for Design Point 1

<!-- page: 442 -->

When the calculation of DP-1 is complete, the status column in row 1 of the Input:Design Points table will be set to Updated, and the calculation of DP-2 will begin.

After all the design points have been updated, the status of the Input:Design Points table will be set to Updated for all the design points.

24. A Results node will be displayed in the Outline View tree after the simulation starts. The Results node contains a Simulation and a Design Point sub-components. This allows you to quickly post-process all design point solutions, by obtaining aerodynamic coefficient plots, creating contour plots of solution fields, comparing solution fields to experimental data, and more.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p442_527.jpg)

25. Go to Simulation node which provides a comprehensive view of aerodynamic coefficients across all design points. The first element in the Simulation node is Tables. In the current tutorial, five different Tables will be automatically created in the Graphics window area when the calculation is complete.

<!-- page: 443 -->

Click the Table:Summary, Table:Coefficients, Table:Forces, Table:Residuals and Table:Component Outputs tabs at the bottom of the Graphics window to reveal each table.

Table:Summary summarizes the flight conditions and convergence information for each design point. In the current simulation, although both design points have met the convergence criteria (yes) as shown in the Conv. Criteria Met? column, it is still recommended to investigate your solutions to ensure that appropriate convergence levels have been achieved.

Figure 2.58: Summary Table of the Flight Conditions and Convergence Information

| Table:SummaryFilter Filter Text |  |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|---|
| Y DP | Mach | AoA [deg] | AoS [deg] | P [Pa] | T [K] | Reynolds | Avg Coeff Conv | Avg Residual | Conv Criteria Met? |
| 1 | 0.52 | 2.25 | 0.0 | 49826.903234 | 251.75 | 4.9668e+07 | 6.7907e-06 | 1.9787e-05 | yes |
| 2 | 0.78 | 1.04 | 0.0 | 22632.06 | 216.65 | 4.1264e+07 | 1.7253e-05 | 1.2624e-05 | yes |

• Table:Residuals summarizes the final residuals as well as the number of iterations run for each design point. For each design point, all residuals have met the Residuals Convergence Cutoff criteria.

Figure 2.59: Results Table of Final Residuals

| Table:Residuals ④<Filter w Filter Text |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|
| Y DP | iteration | continuity | x-velocity | y-velocity | z-velocity | energy | k | omega |
| 1 | 392 | 2.6032e-05 | 2.9389e-05 | 1.1218e-05 | 1.5876e-05 | 1.2797e-05 | 1.9574e-05 | 2.3625e-05 |
| 2 | 362 | 4.6131e-06 | 9.2072e-06 | 1.3460e-05 | 1.1231e-05 | 4.6046e-06 | 2.6069e-05 | 1.9182e-05 |

Table:Coefficients contains the lift and drag calculated in the wind-fixed coordinate systems and moment coefficients calculated in the body-fixed coordinate systems which are highlighted in gray. The last three columns (Cl Conv., Cd Conv., Max Cm Conv.) show information related to the convergence of lift and drag coefficients and the maximum value among the three moment coefficients.

Figure 2.60: Results Table of the Aerodynamic Coefficients

| Table:CoefficientsFilter 4 Filter Text |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|
| Y DP | CI | Cd | Cm-y | Cm-p | Cm-r | CI Conv. | Cd Conv. | Max. Cm Conv. |
| 1 | 4.1399e-01 | 4.9250e-02 | -1.8321e-01 | -9.1433e-02 | 6.8315e-01 | 9.2772e-06 | 4.3043e-06 | 3.2051e-05 |
| 2 | 3.0980e-01 | 4.0031e-02 | -1.8286e-01 | -1.0945e-01 | 5.0496e-01 | 1.7253e-05 | 1.7254e-05 | 2.4054e-05 |

**Note:**

While all residuals and convergence of the aerodynamic coefficients meet the convergence cutoff criterion of 3e-5 and 2e-5, it is still recommended for you to investigate your solutions to ensure that appropriate convergence levels have been achieved and that convergence remains stable. The default convergence cutoff criteria may be ap-

<!-- page: 444 -->

propriate for some cases, but not for others, and therefore care should be taken when selecting this value.

Table:Forces contains the dimensional forces of lift, drag and moment. Similar to the results in Tables: Coefficients, lift and drag forces are computed in the wind-fixed coordinate system while moment forces are calculated in the body-fixed coordinate system.

Figure 2.61: Results Table of the Aerodynamic Forces

| Table:Forces @<Filter Filter Text |  |  |  |  |  |
|---|---|---|---|---|---|
| DP | Lift [N] | Drag [N] | Mom. Yaw [N m] | Mom. Pitch [N m] | Mom. Roll [N m] |
| 1 | 6.5386e+05 | 7.7786e+04 | -2.0269e+06 | -1.0116e+06 | 7.5582e+06 |
| 2 | 4.9999e+05 | 6.4608e+04 | -2.0674e+06 | -1.2374e+06 | 5.7088e+06 |

• Table:Component Outputs contains the lift and drag of the wing and fuselage groups, the mass flow balance of the freestream and engine groups and the thrust of the engine group.

| Table:Component OutputsFilter 4 Filter Text |  |  |  |  |  |
|---|---|---|---|---|---|
| Y DP | Engine_01_MassBalance [kg/s] | Engine_01_Thrust_x [N] | Engine_01_Thrust_y [N] | Engine_01_Thrust_z [N] |  |
| 1 | -371.62468 | 539860.94 | 16958.262 | 17168.971 |  |
| 2 | -172.74732 | 327036.77 | 8896.1169 | 10530.838 |  |
|  |  |  |  |  |  |
|  | Wing_01_Lift [N] | Wing_01_Drag [N] | Fuselage_Lift [N] | Fuselage_Drag [N] | Freestream_MassBalance [kg/s] |
|  | 575823.56 | 18382.891 | 85267.136 | 14608.756 | 371.62831 |
|  | 455176.03 | 12652.142 | 64230.915 | 13128.542 | 172.71384 |

26. Click Graphs in the Outline View to show the plots of the aerodynamic coefficients defined in Fluent Aero.

• At the bottom of the Properties - Graphs window, click Plot Coefficients. An X- Y plot of lift coefficient (Cl) vs. design point (DP) will appear in the Graphics window.

<!-- page: 445 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.62%20Lift%20Coefficient%20vs.%20Design%20Point.jpg)

Figure 2.62: Lift Coefficient vs. Design Point

• The drag and moment coefficients can be shown by selecting Cd and Cm-r/y/p from the Curve selection drop-down list.

• Select Cl/Cd from the Curve to show the lift to drag ratio as a function of the design point.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.63%20Lift%20to%20Drag%20Ratio%20vs.%20Design%20Point.jpg)

Figure 2.63: Lift to Drag Ratio vs. Design Point

<!-- page: 446 -->

• Click the Plot Drag Polar button. An X-Y plot of Lift Coefficient (Cl) vs. Drag Coefficient (Cd) will appear in the Graphics window. Alternatively, you can simply change Dataset to Drag Polar from the Graphics window to show the drag polar plot.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.64%20Lift%20Coefficient%20vs.%20Drag%20Coefficient.jpg)

Figure 2.64: Lift Coefficient vs. Drag Coefficient

27. You will now go to the Design Point (DP-# Loaded) section and visualize graphics results such as contours for a specific design point in the graphics window. After creating these graphics objects, you can easily re-use them for a different design point. From the Properties – Design Point (DP-# Loaded) panel,

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p446_531.jpg)

• Set Design Point to Load to 2.

• Click Load Design Point command to load the solution file of design point 2.

<!-- page: 447 -->

28. The Contours options under Graphics can be used to quickly display simple contour plots of selected design points and solution variables.

• Left-click Contours from Outline View to display the Properties - Contours window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p447_532.jpg)

Plot

Views...

– Set Surfaces to Component Group.

– For Select Component Groups, select both the Wing_01 and Engine_01 groups.

– Set Field to Static Pressure.

– Uncheck the Auto-Compute Range option.

– Set the Minimum and Maximum Value to 12500 and 26000 respectively.

– In the ColorMap section, uncheck Automatically Skip Labels, set Skip to 15 and set Color Map to field-velocity.

– Click the Plot button to create and display the contour in the Graphics window. A contour-1 node now appears under Contours.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p447_533.jpg)

Contours

contour-1

– You will further adjust certain settings of contour-1 from its properties panel that appears.

<!-- page: 448 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p448_534.jpg)

<!-- page: 449 -->

Enable the Save Image option to save the current contour image when executing the Save Current DP Images or Save All DPs Images command.

Go to the Graphics window and adjust the contour view to your preference. From the Outline View, right click on contour-1 and select Save View command. This will save the current view as aero-view-contour-1 under the View option in the properties panel.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p449_535.jpg)

– Click Display to update the contour in the Graphics window.

The selected contour will be displayed in the Graphics window where you can use the mouse to set the view of the contour. As you can see from the contour, some of the common flow features are captured. Due to the flow on the suction side between the fuselage and the nacelle, a strong flow acceleration is present. Flow encounters adverse pressure gradient moving downstream to the trailing edge. At the wing tip, the pressure is higher on the outer region than on the inner region which indicates the presence of transverse flow.

<!-- page: 450 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.65%20Wall%20Static%20Pressure%20Contour%20of%20the%20Wing_01%20and%20Engine.jpg)

Figure 2.65: Wall Static Pressure Contour of the Wing_01 and Engine_01 Components of Design Point 2

**Note:**

The mesh used in this tutorial is very coarse. Its purpose is to quickly demonstrate a typical workflow in Fluent Aero and should not be relied upon for accurate simulations. For instance, this mesh may not capture well viscous effects (such as boundary layer and viscous forces) or complex flow features (such as flow separation). This should be considered while you investigate the solutions. For more accurate simulations, a finer mesh appropriate for external aerodynamic simulations, featuring more prism layers, higher mesh surface refinement, and increased mesh density in the wake region, should be used.

29. In the Properties - Contours area,

<!-- page: 451 -->

Surfaces

Cutting Plane

Cutting Plane Normal Direction

Z

Domain Range [m]

[-1.617230874000123e-07,299...

Cutting Plane Position [m]

9.89

Field

Mach Number

Design Point

2

Auto-Compute Range

Minimum Value [m]

0.103914

Maximum Value [m]

1.55872

Draw Mesh

**ColorMap**

Visible

Color Map

field-velocity

Automatically Skip Labels

Skip

15

Plot

Views...

Save Image...

• Set Surfaces to Cutting Plane.

• Set Cutting Plane Normal Direction to Z.

• Set Cutting Plane Position [m] to 9.89 which corresponds to the pylon installation position.

• Set Field to Mach Number.

• Enable Auto-Compute Range.

• In the ColorMap section, uncheck Automatically Skip Labels and set Skip to 15.

• Click the Plot button to create and display the cutting plane contour in the Graphics window.

• You can further adjust the contour settings from the properties panel of contour-2 from its properties panel:

<!-- page: 452 -->

| Properties - contour-2 |  |
|---|---|
| View | aero-view-contour-2 |
| Save Image | V |

Enable the Save Image option to save the current contour image when executing the Save Current DP Images or Save All DPs Images command.

Go to the Graphics window and adjust the contour view to your preference. From the Outline View, right click on contour-2 and select Save View command. This will save the current view as aero-view-contour-2 under the View option in the properties panel.

– Click Display to update the contour in the Graphics window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.66%20Mach%20Number%20Cutting%20Plane%20Contour%20of%20Design%20Point%201.jpg)

Figure 2.66: Mach Number Cutting Plane Contour of Design Point 1

30. The Plots options can be used to quickly display simple 2D plots of selected design points and solution variables.

<!-- page: 453 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p453_538.jpg)

Properties - Plots

Surfaces

Component Group

Select Component Groups

1 selected [Wing_01]

Surface Cut Normal Direction

Z

Surface Cut Position Min [m]

-1.61723e-7

Surface Cut Position [m]

Surface Cut Position Max [m]

299.609

Field

Pressure Coefficient

Design Point

1

Plot

Plot Ref. Data

Save Plot

• Left-click Plots. The Properties - Plots window will be displayed.

• Set Surfaces to Component Group.

• Change Select Component Groups to Wing_01.

• Set Surface Cut Normal Direction to Z.

• Set Surface Cut Position [m] to 4 which is a position close to the fuselage.

• Set Field to Pressure Coefficient.

• Click Plot and the pressure coefficient on the walls of DP-1 at Z=4m will be plotted in the Plots window.

A Plot Options panel will appear after clicking the Plot button. You can use this panel to personalize some plot settings for both axes.

• Set Axis to X.

• Uncheck Auto Range.

• Set Range/Minimum and Maximum to 25.5 and 37.5 respectively.

• Set Number Format/Type to general.

• Set Precision to 3.

• Set Pattern to line--dash-dotted from Curve Settings.

• Click Plot from the Plot Options panel.

<!-- page: 454 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p454_539.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.67%20Distribution%20of%20the%20Wall%20Pressure%20Coefficient%20at%20Z=4m.jpg)

Figure 2.67: Distribution of the Wall Pressure Coefficient at Z=4m for DP-1

A .csv file will be saved in the Results folder after clicking the Plot button, which is visible within the DP-1/Data folder in the Project View.

31. Repeat the above step for Surface Cut Position [m] of 16 and 28 which are positions close to the mid-range and the tip of the wing respectively. After plotting the pressure-coefficient at these wingspan positions, set the Design Point to 2 and create the same plots for DP-2. After completing these plots, the corresponding .csv files are saved to the DP-1/Data folder in the Results directory.

<!-- page: 455 -->

**Project View**

**Name**

CRM_WBNP_Aircraft (loaded)

CRM_WBNP_Aircraft.cas.h5

Results

DP-1

Data

cut.0001.Z_16.0000_X_PressureCoefficient.csv

cut.0001.Z_28.0000_X_PressureCoefficient.csv

cut.0001.Z_4.0000_X_PressureCoefficient.csv

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p455_541.jpg)

out.0001.cas.h5

out.0001.dat.h5

out.0001.fconverg

DP-2

out.0002.cas.h5

out.0002.dat.h5

out.0002.fconverg

32. After generating all the graphics objects for design 1, you can load the solution of design point 2 and re-use these graphics objects. Select Design Point (DP-1 Loaded) and from the properties panel that appears,

Properties - Design Point (DP-1 Loaded)

Design Point to Load

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p455_542.jpg)

Load Design Point

Save Current DP Images

Save All DPs Images

• Set Design Point to Load to 2.

• Click the Load Design Point button.

• You can now go to the contours that you created and click Display to show these contours for design point 2.

• You will now save the images of contour-1 and contour-2 for both design points.

<!-- page: 456 -->

– Make sure that the Save Image flags for contour-1 and contour-2 are enabled.

– Select Design Point (DP-2 Loaded) and click the Save All DPs Images button. Fluent Aero will save both contours for each design point to the Results folder.

33. After completing the current simulation, you can close the solver by right-clicking CRM_WBNP_Aircraft from the Outline View and selecting Close Solver. An information panel will appear to ask you if you want to save the case file or not. Click Yes to save the case file and preserve the post-processing graphics settings.

### 2.4. Computing Aerodynamic Coefficients on an Aircraft Horizontal Tail Wing in a Wind Tunnel Domain at Different Mass Flow Rates

The objective of this tutorial is to introduce the workflow of the WindTunnel domain type simulation in Fluent Aero and to compute the flow around a horizontal stabilizer installed in a wind tunnel at different mass flow rates.

Download the fluent_aero_tutorial.zip file .

Unzip fluent_aero_tutorial.zip to your working directory.

1. Extract the IRT-Swept-Tail-Wing.cas.h5 file and the reference_data folder for this tutorial. The reference_data folder contains several .csv formatted text files that will be compared to the results from the current calculation. These reference data files have been generated for demonstration purposes only.

The IRT-Swept-Tail-Wing.cas.h5 file contains a NACA64A008 swept tail placed inside a 1.8m high by 2.7m wide by 15.2m long test section. The chord line at the root is aligned with the center line of the wall floor of the tunnel. Thus, the airflow inside the test section is aligned with the chord of the 3D model. The objective of this simulation is to capture the wall-effects associated with the wind tunnel test section. The grid consists of 585,742 nodes, and 1,596,549 cells. This is a coarse mesh, and is used for demonstration purposes only. Tetrahedral cells define most of the computational domain. Eighteen layers of prisms are grown off the horizontal stabilizer walls. A mass-flow-inlet boundary is used to define the wind tunnel inlet flow upstream of the stabilizer. A pressure-outlet type boundary represents the wind tunnel outlet condition. The remaining four surrounding boundary zones are defined as wall and symmetry boundary types.

This mesh follows the WindTunnel domain type requirements of a Fluent Aero simulation. Refer Freestream or WindTunnel Domain Type Requirements for more information.

<!-- page: 457 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.68%20View%20of%20the%20Surface%20Mesh%20Around%20the%20Horizontal%20Stabili.jpg)

Figure 2.68: View of the Surface Mesh Around the Horizontal Stabilizer

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.69%20Setup%20of%20the%20Boundary%20Surface%20Mesh.jpg)

Figure 2.69: Setup of the Boundary Surface Mesh

2. Launch Fluent 2024 R2 on your computer. On the Fluent Launcher panel, set the Capacity Level to Enterprise. Then select Aero. Set the number of Solver Processes to 4-16. Click Start.

Alternatively, Fluent Aero can be opened using the aero (on Linux) or aero.bat (on Windows) file inside the fluent/bin/ folder.

3. In the Fluent Aero workspace, go to the Project ribbon. Click Workspaces → Options, and check Use Custom Solver Launch Settings, Show Solution Workspace on Launch and Enable Solution Workspace Graphics should remain unchecked.

<!-- page: 458 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p458_545.jpg)

When this option is enabled, a Fluent Launcher window will open when loading a case file. This allows you to schedule a calculation on a server and/or to specify a different number of solver Processes to use in your simulation. Alternatively, if this setting is disabled, Fluent Aero will load the case file in a solver session on your local machine.

4. In the Project ribbon panel, select Project → New… and enter Fluent_Aero_Tutorial_04 to create a new project folder.

5. In the Project ribbon, select Simulation → New Aero Workflow, and browse to and select the IRT-Swept-Tail-Wing.cas.h5 file. A New Simulation window will appear. Enter the Name of the New Simulation as IRT-Swept-Tail-Wing, check to enable Load in Solver and Use Custom Solver Launch Settings. Click OK.

6. A Fluent Launcher window will appear, set the Solver Processes to 4-16 and click Start. The case file will open and a background solver session will load. A new simulation folder will be created in your project folder, and the IRT-Swept-Tail-Wing.cas.h5 file will be imported.

After the .cas.h5 file has been successfully loaded, a new Outline View tree appears under IRT-Swept-Tails-Wing (loaded).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p458_546.jpg)

≈ Airflow Physics

Geometric Properties

Simulation Conditions

Component Groups

Files

Solve

While importing, Fluent Aero will attempt to automatically determine if a WindTunnel domain type is being used. It will search for any boundary that has windtunnel in its name and add those boundaries to the WindTunnel group. If all the required boundaries are identified to create a valid

<!-- page: 459 -->

windtunnel group, Fluent Aero will set the domain type as WindTunnel, and the following message will be reported in the Console.

7. In the Outline View window, click Geometric Properties. A Properties - Geometric Properties window appears below the Outline View window. At the top of this new properties window, notice that the Domain Type has been automatically set to WindTunnel.

8. Define the orientation of the geometry within the computational domain, which will be used to compute the aerodynamic forces.

• Set Domain Dimension to 3D.

• Set Lift Direction at AoA = 0 Degrees to Y+.

<!-- page: 460 -->

• Set Drag Direction at AoA = 0 Degrees to X+.

• Pitching Moment Direction will automatically be set to Z-.

• Set the Moment Center X-, Y- and Z-Position [m] to 0, 0, and 0, respectively.

• Set the Reference Length [m] to 1, which corresponds to the mean chord length.

• Set the Reference Area [m^2] to 1.16031.

Alternatively, the reference area can be computed by enabling the Compute Projected Area option. A pop-up panel will appear. Set the Projection Direction to Y and select all the surfaces of the swept wing geometry. Click the Compute button and then click the Use as Ref. Area button to copy the computed area to the Reference Area [m^2] box.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p460_547.jpg)

9. In the Setup tree, go to Airflow Physics. In the Properties – Airflow Physics window, apply the following settings:

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p460_548.jpg)

<!-- page: 461 -->

• In the Solver section:

– Set Type to Density based.

• In the Models section:

– Set Viscous to K-Omega SST.

– Set Reactions to Disabled.

– Set Two Temperature to Disabled.

– Set Knudsen Number Criterion to Disabled.

• In the Materials section:

– Set Air Properties to Air default.

10. In the Setup tree, go to Simulation Conditions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p461_549.jpg)

<!-- page: 462 -->

• In the Properties – Simulation Conditions window:

– Set the Number of Design Points to 4.

– In the Flow Speed section:

→ Set Parameter to Mass Flow Rate.

→ Set Distribution to Custom.

– Go to the Pressure and Temperature section:

→ Set Parameter to Static.

→ Set Distribution: Pressure to Constant.

→ Set the Atmospheric Static Pressure [Pa] to 101325.

→ Set Distribution: Temperature to Constant.

→ Set the Atmospheric Static Temperature [K] to 288.15.

– In the Turbulence section,

→ Set Parameter to Intensity and Viscosity Ratio.

→ Set both Distribution: Turbulent Intensity and Turbulent Viscosity to Constant.

→ Set Turbulent Intensity [%] to 0.08.

→ Set Turbulent Viscosity Ratio to 1e-5.

– In the Wall Conditions section:

→ Enable Apply to All Walls.

→ In the Thermal Conditions section:

• Set Parameter to Heat Flux.

• Set Distribution to Constant.

• Set Heat Flux [W/m2] to 0.

11. An Input:Design Points table will be created in the Graphics window on the right-hand side of the user interface. This table shows all the design points that will be simulated.

• Set the Mass Flow Rate [kg/s] for each DP as shown below.

<!-- page: 463 -->

Figure 2.70: Initial Input:Design Points Table

| Input:Design Points <Filter Filter Text |  |  |  |
|---|---|---|---|
| DP | Mass Flow Rate [kg/s] | Mach Number | Status |
| 1 | 313.1 | 0.150014 | Needs Update |
| 2 | 521.8 | 0.250007 | Needs Update |
| 3 | 939.3 | 0.450041 | Needs Update |
| 4 | 1148 | 0.550034 | Needs Update |

The Mach Number corresponding to the Mass Flow Rate of each design point will automatically be calculated and displayed in the input design point table. The initial status of each design point (DP) has been set as Needs Update.

Go to Component Groups. Two default Component Groups have been created after the simulation is loaded. The WindTunnel group contains the inlet and outlet zones that define the inflow and outflow conditions of the wind tunnel and 4 boundary zones used to represent the wind tunnel wall. The Other group contains the remainder of the boundary zones which are the walls of the wing geometry.

12. Create a Wing type component group from these boundary zones.

• In the Properties – Component Groups window, click Manage Components. The component groups manager panel will appear.

• To create a Wing type component:

– Set Type to Wing in the New Component section and a default group name Wing_01 will appear.

– Change the Name to Wing.

– Use Create>> to add Wing into Existing Components. All the boundary zones that have not been assigned to any group are listed in the Available Zones. A Wing type group is a specific type of group which contains a Component Parts such as Walls.

– From Available Zones, select all the boundary zones that start with wing and use Add>> to add them to the Walls component parts.

<!-- page: 464 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p464_550.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p464_551.jpg)

13. Next, enable additional output variables relevant to your components.

• In the Setup tree, go to Component Groups.

<!-- page: 465 -->

• In the Properties – Component Groups window:

– Click the Manage Outputs button to enable component specific output parameters.

• From the Manage Component Outputs panel:

– Check the Active box of the WindTunnel and Wing components.

– Check the Monitor? box of the WindTunnel component.

Because Active is enabled, the mass flow rate of the WindTunnel inlet and the lift and drag forces of the Wing component will be calculated and summarized in Table:Component Outputs after the calculation is complete. Since Monitor? is enabled, the evolution of the mass flow rate of the WindTunnel inlet will be plotted in the Convergence plot.

• Click OK to close this panel.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p465_552.jpg)

**14. Go to Solution → Files.**

<!-- page: 466 -->

Write Case Files

Enabled

Write Solution Files

Enabled

Autosave Intermediate Solution Files

Disabled

**©Post-Processing Output**

Write Post Files

Enabled

Zones

All Volumes

Post Variable List

Default

Additional Variables

• In the Post-Processing section,

– Set Write Post Files to Enabled.

15. Go to Solution → Solve.

| Properties - Solve |  |
|---|---|
| Iterations | 1000 |
| Convergence Settings | Default 4 |
| Convergence Criteria | Default |
|  |  |
|  |  |
|  |  |
| Update |  |

• Set Iterations to 1000.

• Keep Convergence Settings and Convergence Criteria to Default.

16. Click the Update button at the bottom of the Properties - Solve panel.

The calculation will start, and the first design point, DP-1, will be simulated. A Convergence window will appear in place of the Graphics window and display the residuals and monitors for DP-1.

Design point DP-1 will continue until the total Iterations (1000) or the Residuals Convergence Cutoff (1e-5) and Aero Coeff Conv. Cutoff (2e-5) are reached, whichever comes first.

<!-- page: 467 -->

In this example, DP-1 will calculate for 1000 iterations. At that point, the conditions will be updated for the next design point and the calculation will resume. This process repeats until all design points are simulated.

17. Look at the convergence history of the simulation in the Convergence window located on the right of your screen. Set the Dataset to DP-1 and the Curve to Residuals, to view the continuity, x-, y-, z-velocity, energy, and turbulence residuals for the first design point. You can left-click a residual curve to show the iteration number and the corresponding residual value. Here, the residual of k at iteration 1000 is shown and is roughly 3.0756e-5 which is still higher than the residual convergence cutoff (1e-5). The remaining residuals of DP-1 have met the Residuals Convergence Cutoff criteria after 1000 iterations.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.71%20Convergence%20of%20Residuals%20for%20Design%20Point%201.jpg)

Figure 2.71: Convergence of Residuals for Design Point 1

**Note:**

While only the residual of k does not meet the residual convergence cutoff criterion of 1e-5, it is still recommended for you to investigate your solutions to ensure that appropriate convergence levels have been achieved and that convergence remains stable.

18. In the Convergence window, set Curve to drag-coefficient. The evolution of the drag coefficient for DP-1 will be displayed. Left-click the last iteration of the drag-coefficient plot, to show the drag coefficient value at the end of this simulation.

<!-- page: 468 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.72%20Convergence%20History%20of%20the%20Drag%20Coefficient%20for%20Design.jpg)

Figure 2.72: Convergence History of the Drag Coefficient for Design Point 1

When the calculation of DP-1 is complete, the status column in row 1 of the Input:Design Points table will be set to Updated, and the calculation of DP-2 will begin.

19. After all design points have been updated, the status of the Input:Design Points table will be set to Updated for all the design points.

Figure 2.73: Input:Design Points Table After Calculation

| Input:Design PointsFilter Filter Text |  |  |  |
|---|---|---|---|
| DP | Mass Flow Rate [kg/s] | Mach Number | Status |
| 1 | 313.1 | 0.150014 | Updated |
| 2 | 521.8 | 0.250007 | Updated 4 |
| 3 | 939.3 | 0.450041 | Updated 4 |
| 4 | 1148 | 0.550034 | Updated 4 |

20. A Results node will be displayed in the Outline View tree after the simulation starts. The Results node contains a Simulation and a Design Point sub-components. This allows you to quickly post-process design point solutions, by obtaining aerodynamic coefficient plots, creating contour plots of solution fields, comparing solution fields to experimental data, and more.

<!-- page: 469 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p469_555.jpg)

21. Go to the Simulation node which provides a comprehensive view of aerodynamic coefficients across all design points. The first element in the Results node is Tables. In the current tutorial, five different Tables will automatically be created in the Graphics window area when the calculation is complete.

Click the Table:Summary, Table:Coefficients, Table:Forces, Table:Component Outputs and Table:Residuals tabs at the bottom of the Graphics window to reveal each table.

Table:Summary summarizes the flight conditions and convergence information for each design point. In the current simulation, all design points have partially met the convergence criteria. However, all simulations provide stable aerodynamic coefficients that do not vary after ~500 iterations and all residuals satisfy the convergence criteria except for the k-turbulence equation. Therefore, all design point results are considered as fully converged solutions.

<!-- page: 470 -->

Figure 2.74: Summary Table of the Flight Conditions and Convergence Information

| Table:Summary <Filter Filter Text |  |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|---|
| DP | Mach | AoA [deg] | AoS [deg] | P [Pa] | T [K] | Reynolds | Avg Coeff Conv | Avg Residual | Conv Criteria Met? |
| 1 | 0.150014 | 0.0 | 0.0 | 101325.0 | 288.15 | 3.4934e+06 | 4.8847e-03 | 5.0394e-06 | partially |
| 2 | 0.250007 | 0.0 | 0.0 | 101325.0 | 288.15 | 5.8219e+06 | 3.8919e-03 | 5.0429e-06 | partially |
| 3 | 0.450041 | 0.0 | 0.0 | 101325.0 | 288.15 | 1.0480e+07 | 4.6672e-03 | 4.5965e-06 | partially |
| 4 | 0.550034 | 0.0 | 0.0 | 101325.0 | 288.15 | 1.2809e+07 | 5.8143e-04 | 3.8215e-06 | partially |

• Table:Coefficients contains the lift and drag calculated in the wind-fixed coordinate systems, yaw moment, pitching moment and rolling moment coefficients, calculated in the body-fixed coordinate systems which are highlighted in gray. The Cl Conv. and Cd Conv. columns measure the convergence of the lift and drag coefficients, which are used to determine if the convergence criteria are met. The last column shows the maximum value of the convergence of the yaw, pitching and rolling moments.

Figure 2.75: Results Table of Aerodynamic Coefficients

| Table:CoefficientsFilter Filter Text |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|
| DP | Cl | Cd | Cm-y | Cm-p | Cm-r | CI Conv. | Cd Conv. | Max. Cm Conv. |
| 1 | -1.5306e-04 | 8.6424e-03 | 1.1254e-03 | 1.2864e-04 | 7.2374e-05 | 9.3559e-03 | 4.1360e-04 | 9.4389e-03 |
| 2 | -9.5839c-05 | 8.1627e-03 | 6.4549e-04 | 8.3031e-05 | 4.4493e-05 | 6.4836e-03 | 1.3002e-03 | 1.1112e-02 |
| 3 | -1.3050e-04 | 7.7370e-03 | -1.0820e-04 | 1.1486e-04 | 6.1589e·05 | 9.3227e-03 | 1.1756e-05 | 8.6847e-03 |
| 4 | -1.3799e-04 | 7.6029e-03 | -6.4925e-04 | 1.2965e-04 | 6.4661e-05 | 9.4577e-04 | 2.1710e-04 | 7.5900e-04 |

• Table:Forces contains the lift, drag and moment forces. Similar to the results in Tables: Coefficients, lift and drag forces are computed in the wind-fixed coordinate system while moment forces are calculated in the body-fixed coordinate system.

Figure 2.76: Results Table of Aerodynamic Forces

| Table:Forces ②<Filter 4 Filter Text |  |  |  |  |  |
|---|---|---|---|---|---|
| Y DP | Lift [N] | Drag [N] | Mom. Yaw [N m] | Mom. Pitch [N m] | Mom. Roll [N m] |
| 1 | -2.8394e-01 | 1.6033e+01 | 2.0877e+00 | 2.3864e·01 | 1.3426e-01 |
| 2 | -4.9381e-01 | 4.2058e+01 | 3.3258e+00 | 4.2781e·01 | 2.2925e-01 |
| 3 | -2.1789c+00 | 1.2918e+02 | -1.8065e+00 | 1.9178e+00 | 1.0283e+00 |
| 4 | -3.4415e+00 | 1.8961e+02 | -1.6192e+01 | 3.2335e+00 | 1.6126e+00 |

• Table:Component Outputs shows the results of the selected component specific output parameters. In this tutorial, the lift and drag forces of the Wing component and the mass-flow rate of the wind tunnel inlet section are shown.

<!-- page: 471 -->

Figure 2.77: Results Table of Component Outputs

| Table:Component Outputs @<Filter 4 Filter Text O |  |  |  |
|---|---|---|---|
| Y DP | Wing_01_Lift [N] | Wing_01_Drag [N] | WindTunnel_InletMassFlowRate [kg/s] |
| 1 | -0.283938 | 16.032657 | 313.10088 |
| 2 | -0.493808 | 42.057668 | 521.80071 |
| 3 | -2.178917 | 129.17757 | 939.30057 |
| 4 | -3.441492 | 189.61407 | 1148.0004 |

• Table:Residuals shows the final residuals as well as the number of iterations run for each design point.

Figure 2.78: Results Table of Final Residuals

| Table:ResidualsFilter 4 Filter Text |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|
| Y DP | iteration | continuity | x-velocity | y-velocity | z-velocity | energy | k | omega |
| 1 | 1000 | 4.4884e-07 | 1.9826e-06 | 3.9046e-07 | 2.5150e-07 | 4.3954e-07 | 3.0756e-05 | 1.0066e-06 |
| 2 | 1000 | 5.3996e-07 | 1.6417e·06 | 2.9708e·07 | 1.8414e-07 | 5.1449e·07 | 3.0453e-05 | 1.6706e-06 |
| 3 | 1000 | 8.3735e·07 | 3.1192e-06 | 6.1865e-07 | 3.6326e-07 | 8.4331e-07 | 2.3811e-05 | 2.5825e-06 |
| 4 | 1000 | 2.5944e-07 | 1.0430e·06 | 5.4391e-07 | 1.5862e-07 | 2.4678e-07 | 2.1594e-05 | 2.9053e-06 |

22. Click Graphs in the Outline View to show the plots of the aerodynamic coefficients and other results defined in Fluent Aero:

• At the bottom of the Properties - Graphs window, click Plot Coefficients. An XY plot of lift coefficient (Cl) vs. design point (DP) will appear in the Graphics window.

• Select Cd from the drop-down list of the Curve menu to plot the drag coefficient as a function of the design point.

• The moment coefficients can be shown by selecting Cm-r/y/p from the Curve selection dropdown list.

<!-- page: 472 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.79%20Drag%20Coefficient%20vs.%20Design%20Point.jpg)

Figure 2.79: Drag Coefficient vs. Design Point

23. Click the Plot Other Variables button. An X-Y plot will appear in the Graphics window. There is an […] option button located on the right of the Dataset All Variables drop-down. This button can be used to modify some of the plot settings and export the plot to the disk.

• Select Wing_Drag [N] from the Curve drop-down menu.

• Click the […] option button.

• Select Plot settings → X Axis → Plot by specified variable and change the x variable to MassFlow [kg/s].

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p472_557.jpg)

• Select Plot settings → X Axis (and Y Axis) → Custom range to adjust the range for the x and y axis, if required.

• The plot of the drag force of the wing vs the inlet mass-flow rate of the wind tunnel will be shown.

<!-- page: 473 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.80%20Wing%20Drag%20vs%20Wind%20Tunnel%20Inlet%20Mass%20Flow%20Rate.jpg)

Figure 2.80: Wing Drag vs Wind Tunnel Inlet Mass Flow Rate

24. You will now go to the Design Point (DP-# Loaded) section and visualize graphics results such as contours for a specific design point in the graphics window. After creating these graphics objects, you can easily replicate them for a different design point. From the Properties – Design Point (DP-# Loaded) panel,

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p473_559.jpg)

• Set Design Point to Load to 1.

• Click Load Design Point command to load the solution file of design point 1.

25. Select Contours under Graphics. There are two methods to create a contour. One way is to rightclick on Contours, select New… and then specify the contour properties. Alternatively, you can predefine the properties from the Properties - Contours panel before creating the contour:

<!-- page: 474 -->

Surfaces

Component Group

Select Component Groups

1 selected [Wing]

Field

Static Pressure

Design Point

Auto-Compute Range

Minimum Value

Maximum Value

Draw Mesh

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p474_560.jpg)

101000

101600

**©ColorMap**

Visible

Color Map

field-velocity

Automatically Skip Labels

Skip

15

Plot

Views...

Save Image...

• Left-click Contours from Outline View to display the Properties - Contours setup window.

– Set Surfaces to Component Group.

– Set the Select Component Group to Wing.

– Set the Field to Static Pressure.

– Uncheck Auto-Compute Range and set Minimum Value to 101000 and Maximum Value to 101600.

– Click to expand the ColorMap options. Uncheck Automatically Skip Labels and set Skip to 15.

– Click the Plot button to create and display the contour in the Graphics window. A contour-1 node now appears under Contours.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p474_561.jpg)

Contours

contour-1

In the Graphics window, use the mouse to set the view of the contour. Right-click on contour-1 and then select Save View. This will save the current view as aero-view-contour-1 under the View option in the properties panel of contour-1.

<!-- page: 475 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p475_562.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p475_563.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.81%20Wall%20Static%20Pressure%20Contour%20of%20Design%20Point%201.jpg)

Figure 2.81: Wall Static Pressure Contour of Design Point 1

**26. Under Properties - Contours**

<!-- page: 476 -->

Surfaces

Cutting Plane Normal Direction

Cutting Plane

z

Domain Range [m]

[-1.82880268885218, 8.89760218110597...

Cutting Plane Position [m]

Field

-0.6

Mach Number

Auto-Compute Range

Minimum Value

Maximum Value

Draw Mesh

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p476_565.jpg)

0.08

**Color Map**

Visible

V

Color Map

Automatically Skip Labels

Skip

field-velocity

15

Plot

• Set Surfaces to Cutting Plane.

• Set Cutting Plane Normal Direction to Z.

• Set Cutting Plane Position [m] to -0.6.

• Set Field to Mach Number.

• Uncheck Auto-Compute Range and set Minimum Value to 0.08 and Maximum Value to 0.16.

• Uncheck Automatically Skip Labels and set Skip to 15.

• Click the Plot button to show the cutting plane contour in the Graphics window.

<!-- page: 477 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.82%20Mach%20Number%20Cutting%20Plane%20Contour%20of%20Design%20Point%201.jpg)

Figure 2.82: Mach Number Cutting Plane Contour of Design Point 1

27. The Plots options can be used to quickly display simple 2D plots of selected design points and solution variables.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p477_567.jpg)

Plot Ref. Data

Save Plot

• Left-click Plots. The Properties - Plots window will be displayed.

• Set Surfaces to Walls.

• Set Surface Cut Normal Direction to Z.

• Set Surface Cut Position [m] to -0.6.

• Set Field to Pressure Coefficient.

<!-- page: 478 -->

• Click Plot and the pressure coefficient on the walls of DP-1 at Z=-0.6m will be plotted in the Plots window.

A Plot Options panel will appear after clicking the Plot button. You can use this panel to customize plot settings for both axes. Notice that when the pressure coefficient is selected in Field, the range of the y-axis will be inverted with higher value on the bottom and lower value on the top.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p478_568.jpg)

A .csv file will be saved in the Results folder after clicking the Plot button, which is visible within the DP-1/Data folder in the Project View.

<!-- page: 479 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.83%20Distribution%20of%20the%20Wall%20Pressure%20Coefficient%20at%20Z=-0.jpg)

Figure 2.83: Distribution of the Wall Pressure Coefficient at Z=-0.6m for DP-1

28. Click the Plot Ref. Data button to load and plot a reference dataset in the current plot. In the dialog window that appears, browse to the reference file ref-irt-swept-wing-Cp-massflow-313- section-z0.6m.csv in the reference_data folder, and click OK. You can use the Save Plot button to export the current plot to a .png file on disk. The reference data will be imported in the DP-1/Data folder in the Project View. The same plot settings will be applied to the Fluent Aero results and black dots will be used to plot the reference data.

<!-- page: 480 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.84%20Load%20a%20Reference%20Data%20to%20the%20Pressure%20Coefficient%20Plot.jpg)

Figure 2.84: Load a Reference Data to the Pressure Coefficient Plot of DP-1 at Z=-0.6m

29. In the Project View menu, a Results folder is created after the calculation starts. A folder for each design point along with an associated case file, data file, and convergence file will appear inside the Results folder. A Data folder which contains the results (a .csv formatted file) of the 2-D plot of the pressure coefficient is created.

<!-- page: 481 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.85%20Project%20View%20Panel%20After%20Calculation%20and%20Post-Processi.jpg)

Figure 2.85: Project View Panel After Calculation and Post-Processing

30. The results can be further investigated using the Post-Analysis (Beta) tool. Right-click out.0001.dat.h5 and select View Results – Post Solution. This command will load the Post-Analysis (Beta) viewer. Post-Analysis (Beta) is a Beta feature that makes use of the Post-Analysis (Beta) post-processing functionality and is directly displayed in Fluent Aero’s Graphics area. A Post-Analysis (Beta) tree node appears in the Outline View, where you can continue post-processing.

<!-- page: 482 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p482_572.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p482_573.jpg)

**Project View**

**Name**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p482_574.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p482_575.jpg)

**IRT-Swept-Tail-Wing-turb (loaded)**

IRT-Swept-Tail-Wing.cas.h5

Results

DP-1

Data

cut.0001.Z_-0.6000_X_PressureCoefficient.csv

ref-irt-swept-wing-Cp-massflow-313-section-z0.6m.csv

out.0001.cas.h5

out.0001.dat.h5

out.0001.fconv

Load

**DP-2**

View Results - Post Solution

out.0002.cas.h5

View Results - Fluent Solution

out.0002.dat.h:

out.0002.fconv

View Results With...

**DP-3**

Delete

out.0003.cas.h!

Edit Notes

out.0003.dat.h:

Properties

out.0003.fconverg

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p482_576.jpg)

**间 DP-4**

out.0004.cas.h5

out.0004.dat.h5

out.0004.fconverg

<!-- page: 483 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p483_577.jpg)

**Note:**

The Post-Analysis (Beta) option is still a beta feature. Therefore, you may experience some limitations during use.

Two different types of solution files can be loaded into Post-Analysis (Beta) using View Results:

• Fluent Solution, which is represented by the out.0001.dat.h5 file.

• Post Solution, which is represented by the out.0001.dat.post file.

When using the Post-Analysis (Beta) functionality, it is preferred to use the Post Solution. The Post Solution contains selected variables for post-processing and is formatted specifically for use with the Post-Analysis (Beta) tool.

**31. Create a Contour plot using the Post-Analysis (Beta) tool:**

<!-- page: 484 -->

Properties - Contour_Pressure

Contour_Pressure

Absolute Pressure

4 selected [windtunn..]

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p484_578.jpg)

Contour Lines

Coloring

Draw Mesh

**©Range**

Maximum Value [Pa]

**Color Map**

Size

Color Map

Use Log Scale

Position

Type

Precision

Automatically Skip Labels

Skip

• Right-click Contours in the Post-Analysis (Beta) tree and select New….

• In the Properties panel that appears, change the Name to Contour_Pressure.

• Change the Field to Absolute Pressure.

• In the Surfaces selection panel, select windtunnel-wall, wing-main, wing-te, and wing-tip.

• Enable Contour Lines.

• Disable Auto-Compute Range.

<!-- page: 485 -->

• Set the Minimum Value [Pa] and Maximum Value [Pa] to 100500 Pa and 103000 Pa, respectively.

• Expand the Color Map section to reveal more options.

• Set the Precision of the legend to 4.

• Click Display (Full Window).

The Contour_Pressure will be displayed in the Post-Analysis tab of the Graphics window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p485_579.jpg)

32. Once you are finished, you can close the dataset under Post-Analysis (Beta) by right-clicking the dataset name, Results – out.0001.dat.h5 in the Outline View and selecting Delete.

### 2.5. Fluent Aero AET – Creating a VBM Input File for Blade Sections

This tutorial is divided into the following sections:

2.5.1. Introduction

2.5.2. Prerequisites

2.5.3. Problem Description

2.5.4. Setup and Solution

2.5.5. Appendix

2.5.6. Summary

2.5.7. Limitations

<!-- page: 486 -->

#### 2.5.1. Introduction

The objective of this tutorial is to show how to use Fluent Aero's AET (Aerodynamic Extraction Tool) to automatically compute the aerodynamic performance of airfoil sections defined along a blade’s span. The input to the workflow is a 3D blade CAD geometry. The output of the workflow are performance lookup table files (airfoil.dat) containing lift and drag coefficients across a range of Mach, Reynolds and AoA conditions, which can be used as input to Fluent’s Virtual Blade Model in the Fluent User's Guide.

#### 2.5.2. Prerequisites

The input to this tutorial is a clean 3D blade geometry file (in SpaceClaim’s native .scdoc format) that has been prepared for use with the AET workflow. Since it has already been prepared for use in the tutorial, no special instructions are provided here. However, when using your own geometry with the AET workflow, you must prepare the geometry to meet certain requirements. Refer to AET Workflow – Preparing the Input Geometry File in the Fluent Workspaces User's Guide for more details.

Because the CAD generation step requires Ansys SpaceClaim, which is only supported on the Windows platform, the current tutorial should be completed on a Windows platform. To complete this tutorial, make sure Ansys SpaceClaim is installed (typically C:/Program Files/ANSYS Inc/v241/scdm).

Finally, this tutorial is written with the assumption that you have completed the introductory tutorials found in this manual and are familiar with the Ansys Fluent Aero Outline View and ribbon structure. Some steps in the setup and solution procedure will not be explicitly shown.

#### 2.5.3. Problem Description

The Aerodynamic Extraction Tool (AET) is an automated workflow that extracts the performance characteristics of multiple spanwise sections of a 3D blade geometry using Ansys Fluent Aero's project and simulation capabilities, as well as the CAD capabilities of Ansys SpaceClaim and meshing capabilities of Ansys Fluent Meshing. The workflow walks you through the steps below:

• Import Blade Geometry:

– Select the 3D blade CAD geometry of the rotor blade that will be analyzed.

– Alternatively, AET can select a 2D Points definition file of a single airfoil section to extract the performance of a single airfoil.

• Extract airfoil section CADs (using SpaceClaim):

– Perform multiple spanwise cuts of the 3D blade CAD to extract multiple airfoil sections using Ansys SpaceClaim as a background process.

• Create Airfoil Section Meshes (Using Fluent Meshing):

– Generate 2.5D meshes of each airfoil section using Ansys Fluent Meshing as a background process.

• Calculate Aerodynamic Performance of Airfoil Sections:

– Calculate the aerodynamic performance of each airfoil using a range of conditions using Ansys Fluent Aero’s simulations and design points.

<!-- page: 487 -->

• Output Performance Lookup Table Files:

Output and save performance lookup table files containing coefficients of lift and drag computed over a wide range of Mach, Reynolds and AoA. These files will be in a format that can be used to define a rotor directly in Fluent’s Virtual Blade Model in the Fluent User's Guide.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p487_580.jpg)

The steps to extract the airfoil section CADs and generate the airfoil section meshes use highly automated background processes. Additional details on how each of these processes work can be found in AET: Aerodynamic Extraction Tool in the Fluent Workspaces User's Guide.

#### 2.5.4. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

2.5.4.1. Preparation

2.5.4.2. Setup, Solution and Post-processing

#### 2.5.4.1. Preparation

To prepare for running this tutorial:

1. Download the fluent_aero_aet_tutorial.zip file .

2. Unzip fluent_aero_aet_tutorial.zip to your working directory.

3. The file, 3D-Blade.scdoc, can be found in the folder.

<!-- page: 488 -->

4. Launch Fluent 2024 R2 on your computer.

5. Within the Fluent Launcher, set the Capability Level to Enterprise, then select Aero.

6. Set Solver Processes to 4-8 under Parallel Processing Options.

**Note:**

You may notice slightly different convergence behavior for some design points depending on the number of CPUs used.

**7. Click Start**

Alternatively, Fluent Aero can be opened using the aero (on Linux) or aero.bat (on Windows) file inside the fluent/bin/ folder.

#### 2.5.4.2. Setup, Solution and Post-processing

1. Enabling beta features will give you access to the Aerodynamic Coefficients Averaging option which will be used during this tutorial.

File → Preferences... → Aero → Beta Features

**Note:**

It is possible to run this tutorial with beta features disabled, and without using the Aerodynamic Coefficients Averaging feature. However, your results will not contain averaged values for design points that feature oscillating solutions. Therefore, the workflow and results may be slightly different than those shown in this tutorial.

2. Create a new project file.

File → New Project...

3. Enter Fluent_Aero_Tutorial_AET as the Project file name within the Select File dialog.

4. Create a new AET workflow.

File → AET Workflow → New...

5. Select Input CAD Mode → 3D Blade from the New AET Workflow dialog box.

<!-- page: 489 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p489_581.jpg)

Keep all other default settings. This default configuration instructs the AET workflow to automatically proceed to the airflow simulation setup step, where the airflow simulations for each airfoil will be created and ready to launch. Click OK to close the window.

**Note:**

If you are already familiar with the AET workflow, you can enable all steps. The AET workflow will then automatically work through all its steps and output the final VBM required lift/drag tables in *.dat file format.

The CAD Generation step uses SpaceClaim which is only supported on the Windows platform. Therefore, this step must be done on Windows. All other steps are supported on both Linux or Windows platform.

If you would like to perform the remaining steps on the Linux platform (for example, to access additional CPUs to calculate your airflow simulations more efficiently), you could break down the AET steps as follows:

a. Execute 1: Select Input Geometry to 4: Setup Airflow Simulations on Windows.

b. Zip your entire project folder and project file (projectname.flprj, projectname.cffdb).

c. Transfer the zip folder to Linux.

d. Unzip and use File → AET Workflow → Continue... to restart from 5: Run Airflow Simulations and continue on to later steps.

6. Navigate to select the input CAD file, 3D-Blade.scdoc, from the Select File dialog box.

<!-- page: 490 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p490_582.jpg)

7. Define section locations along the 3D blade through the Define Blade Sections dialog box.

<!-- page: 491 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p491_583.jpg)

• In the Options section,

– Set Section Distribution to Custom.

– Set Number of Sections to 5.

– Set Position [%] to 30, 50, 70, 80, and 90, respectively.

**Note:**

When setting up the section positions, it’s important to ensure that the minimum and maximum position percentages are defined such that they intersect a blade section of the geometry. The 0% position corresponds to the center of rotation and 100% position corresponds to the blade tip position. In this case, 30% is used as the minimum position and corresponds to an airfoil section nearest to the root of the blade.

**8. Set up airflow simulations through the Define Airflow Simulation Settings dialog box.**

<!-- page: 492 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p492_584.jpg)

• In the Options section,

– Set Section Distribution to Custom.

– Set Number of Sections to 5.

– Set Position [%] to 30, 50, 70, 80, and 90, respectively.

Click OK to close the window.

**Note:**

The Select Distribution of Airflow Conditions section defines the design points that will be simulated. All combinations of Mach Number and Angle of Attack [degrees] will be represented in the table due to the use of Uniform and Piecewise-Uniform distributions, resulting in 24 design points for each airfoil profile. All of these points were chosen with the goal of providing a complete and sufficient set of aerodynamic performance data for Fluent's Virtual Blade Mode (VBM). Some thoughts on the selection of these design elements.

– Two Mach Numbers (0.1 and 0.3) are used to evaluate the aerodynamic performance of the blade section under different flow ranges that the airfoil could encounter. More Mach numbers could be used to evaluate additional flow ranges.

– A total of 12 design points will be used to simulate the angles of attack (between -20 and 20 degrees) that will most frequently be experienced by the blade section. In the current demonstration, this results in a step size of 5 degrees between consecutive angles of attack. This is a relatively high step size and is used in this

<!-- page: 493 -->

tutorial to reduce its computational cos. For increased precision, this section could be further refined or expanded to evaluate more points. For example, you could consider evaluating a step size of 1-2 degrees or a range of angles between -30 and 30 to offer a more complete set of design points.

Three design points will be used to simulate very large angles of attacks, notably at 180, 90 and -90 degrees. These angles will create the set of design points allowing Fluent’s VBM to have a complete set of data that can be used to interpolate all possible angles of attack of the blade section. It is required to provide Fluent’s VBM with data that covers the entire range of angles of attack as it is essential to simulate at least the 180 degrees angle of attack.

**9. The AET workflow will begin:**

a. Extracting a section profile from the input 3D blade geometry.

b. Generating a 2.5D mesh for each airfoil profile.

c. Setting up the airflow simulations.

When complete, you’ll see the output files listed in the Project View.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p493_585.jpg)

Despite the fact that you are extracting five airfoil sections from the 3D blade geometry (30%, 50%, 70%, 80%, and 90% span), only two CAD and mesh files have been generated (airfoil-01.cas.h5, airfoil-02.cas.h5, and airfoil-01.msh.h5, airfoil-02.msh.h5). This occurs after Fluent Aero determined that some of the sections share the same underlying airfoil shape (they may simply differ in chord length or twist), and therefore, the performance calculations are only required for one of the shared sections. The 50%, 70%, 80%, and 90% spanwise blade sections all

<!-- page: 494 -->

have the same shape in this case. More information about the blade sections can be found in the CAD folder's 2D-section-geometry-params.csv file.

**Note:**

a. You can review the different outputs of the AET workflow CAD generation step from the …/CAD/ directory.

• sc-script.log

Contains detail printouts of SpaceClaim generating the 2.5D CADs. You can refer to this file for more information should there be any failure in the CAD generation step.

• sc-script.png

Contains a figure which shows the sections defined along the input 3D blade geometry.

• sc-script.scdoc

CAD file containing all related geometries during the generation of 2.5D CADs.

• 2D-section-meshing-params.txt

Input file to the AET workflow Fluent Meshing step.

• 2D-section-geometry-params.csv

Contains summaries of the 3D blade geometry and 2.5D sections. This file contains information helpful in setting up the definition of the blade in Fluent’s VBM model.

• airfoil-*.pmdb

SpaceClaim outputs of 2.5D CADs extracted airfoil profiles used as inputs in the Fluent Meshing step.

b. You can also review the outputs of the AET workflow mesh generation step from the …/Mesh/ directory.

• airfoil-*.msh.h5

Fluent Meshing 2.5D mesh used for the airflow simulation in later steps.

• airfoil-*-fluentMeshing.log

Fluent Meshing log file for a specific airfoil profile generated by the 2.5D mesh. You can refer to this file for more information should there be any failure in the mesh generation step.

• airfoil-*-2D-remeshing.jou

<!-- page: 495 -->

Script executed by Fluent Meshing to generate the 2.5D mesh for a specific airfoil profile.

• airfoil-*-2D-meshingSizes.scm

Contains mesh settings for a specific airfoil profile.

The following files are templates that define the meshing parameters and boundary geometry provided by the AET workflow:

– 2D-meshingSizes.scm

– 2D-remeshing.jou

– create-2.5D-mesh.bin

– FARFIELD-SYMMS.msh.h5

– DENSITY-BOX-01.pmdb

– DENSITY-BOX-02.pmdb

– DENSITY-BOX-03.pmdb

c. Before launching airflow calculations, you can load simulations for a specific airfoil to review its list of design points and settings and make any necessary changes.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p495_586.jpg)

For example, with Project View → Airflow.airfloil-02 selected, go to

Project → Simulation → Load Simulation.

The design point table and airflow settings will be visible within Fluent Aero's graphical user interface.

Close the Airflow.airfloil-02 simulation once your changes are applied. Click Yes to save the case file when closing the simulation.

<!-- page: 496 -->

**Project → Simulation → Close Simulation**

After making a change to an individual airflow simulation, you can copy the updated settings to all other airflow simulations by right-clicking the newly modified simulation.

**Project View → Airflow.airfloil-0* Copy Settings to All New Simulations in Project**

10. [Optional] If you want to run your airflow calculations on another machine (for example, a computer cluster), copy your project files to the cluster machine and follow the steps below. Skip this step if you want to continue with the airflow calculations on the same machine you used for steps 1-9.

i. Close both your project and Fluent Aero on your local machine.

ii. Copy the project file, folder and contents (Fluent_Aero_Tutorial_AET.cffdb and Fluent_Aero_Tutorial_AET.flprj) to your cluster machine.

iii. On your cluster machine, launch Fluent Aero, and import your project using File → Open Project... and selecting the Fluent_Aero_Tutorial_AET.flprj file.

iv. Continue with the remaining steps in this tutorial.

11. Continue the AET workflow to perform airflow simulations and export the VBM .dat files.

File → AET Workflow → Continue... and selecting the Fluent_Aero_Tutorial_AET.flprj

Under Restart from Step, select 5: Run Airflow Simulations from the Continue AET Workflow dialog box. Enable 6: Output Files to automatically export the VBM .dat files at the end of the airflow calculations.

<!-- page: 497 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p497_587.jpg)

**Note:**

If necessary, you can use the Continue AET Workflow dialog box to restart from any previous step.

12. Click OK to launch the airflow simulations of all extracted airfoil profiles.

The AET workflow will start the airflow calculations and simulate the first design point, DP-1 under Airflow.airfoil-01. The residuals and monitors for DP-1 will be displayed in the Convergence window.

DP-1 will run until the default convergence criteria for all residuals (1e-5) and lift and drag monitors (1e-4) are met, or until the maximum number of Iterations (1000) is reached, whichever comes first.

<!-- page: 498 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p498_588.jpg)

<!-- page: 499 -->

| Input:Design Points @<Filter w Filter Text |  |  |  |  |  |
|---|---|---|---|---|---|
| DP | Mach Number | Angle of Attack [deg] | Pressure [Pa] | Status |  |
| 1 | 0.1 | 180 | 91613.9 | Updated | 4 |
| 2 | 0.1 | -90 | 91613.9 | Updated |  |
| 3 | 0.1 | 90 | 91613.9 | Updated | 4 |
| 4 | 0.1 | -20 | 91613.9 | Updated |  |
| 5 | 0.1 | -15 | 91613.9 | Updated |  |
| 6 | 0.1 | -10 | 91613.9 | Updated |  |
| 7 | 0.1 | -5 | 91613.9 | Updated |  |
| 8 | 0.1 | 0 | 91613.9 | Updating... |  |
| 9 | 0.1 | 5 | 91613.9 | Waiting To Update... |  |
| 10 | 0.1 | 10 | 91613.9 | Waiting To Update... |  |
| 11 | 0.1 | 15 | 91613.9 | Waiting To Update... |  |
| 12 | 0.1 | 20 | 91613.9 | Waiting To Update... |  |
| 13 | 0.3 | 180 | 30538 | Waiting To Update... |  |
| 14 | 0.3 | -90 | 30538 | Waiting To Update... |  |
| 15 | 0.3 | 90 | 30538 | Waiting To Update... |  |
| 16 | 0.3 | -20 | 30538 | Waiting To Update... |  |
| 17 | 0.3 | -15 | 30538 | Waiting To Update... |  |
| 18 | 0.3 | -10 | 30538 | Waiting To Update... |  |
| 19 | 0.3 | -5 | 30538 | Waiting To Update... |  |
| 20 | 0.3 | 0 | 30538 | Waiting To Update... |  |
| 21 | 0.3 | 5 | 30538 | Waiting To Update... |  |
| 22 | 0.3 | 10 | 30538 | Waiting To Update... |  |
| 23 | 0.3 | 15 | 30538 | Waiting To Update... |  |
| 24 | 0.3 | 20 | 30538 | Waiting To Update... |  |
| Gra... Input:Design ... Conver... Table:Sum... Table:Coeffi... Table:F... Table:Resi... G... |  |  |  |  |  |

When all of Airflow.airfoil-01's design points have been calculated successfully, the simulation will close and Airflow.airfoil-02 will be loaded and its design points calculated. This procedure will be repeated until all design points of all airfoil simulations have been completed. It can take a few hours to complete this process.

**Note:**

When you use File → AET Workflow → Continue... to continue the airflow simulations, only design points that are not set to Updated are calculated. If all design points in a single airfoil simulation are updated, the airfoil simulation is skipped entirely. If you want to force a rerun of the updated design points, open the airfoil simulation manually and set the Status of all design points to Needs Update with the command below.

Solution → Solve Set Status of Design Points

Next, select Save Status of Design Points to save this status to the project.

Solution → Solve Save Status of Design Points

<!-- page: 500 -->

The design points will be recalculated the next time you continue the AET workflow.

13. The AET workflow will export the aerodynamic coefficients to airfoil-*.dat files in the output directory once all design point calculations for all airfoil simulations are completed. These files are in a format that Fluent's Virtual Blade Model can read.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p500_589.jpg)

However, you should review all calculations at this point to ensure that all design points have properly converged. You can validate these results by using the tables that summarize the convergence of all design points in all airfoil simulations, or by opening individual airfoil simulations to investigate further.

**Note:**

Some Fluent Aero airflow solver settings have been used as default settings in AET workflow airflow simulations and are suitable for most cases, with the exception of specific airfoil geometries and airflow conditions, particularly in simulations for high degree angle of attack sweeps or angles near stall. Large airflow separation and transient flow may not converge within the computational domain. Before using the design point output tables, always check the convergence of your design points and make any necessary adjustments or recalculations. This procedure is further explained in the sections that follow.

14. After the output step is completed, three tabs appear in the Graphics area. Convergence, Table:All DPs Summary, and Table:All Simulations Summary.

<!-- page: 501 -->

| Graphics | Convergence | Table:All DPs Summary | Table:All Simulations Summary |
|---|---|---|---|

• The Convergence tab displays the convergence of any design point for all airfoil simulations.

• The Table:All DPs Summary tab summarizes the input parameters and convergence residuals of all design points for all airfoil simulations and is similar to Table: Summary available when an individual airfoil simulation is loaded.

• The Table:All Simulations Summary tab displays design points related to all simulations which have met the convergence criteria.

Click Table:All Simulations Summary to display its contents. Notice that for airfoil 1, 16 of the 24 design points met the convergence criteria (that is, the solver residuals and aerodynamic coefficients converged below the default cutoff condition), 1 partially met the convergence criteria, and 7 did not. Design points that did not meet or met only partially the convergence criteria should be investigated.

| Table:All Simulations Summary <Filter π Filter Text |  |  |  |  |  |  |
|---|---|---|---|---|---|---|
| YSimulation | # DPs Conv. Crit. Met | # Partially Met | # Not Met | List DPs Conv. Crit. Met | List Partially Met | List Not Met |
| Airflow.airfoil·-01 | 16 | 1 | 7 | 1,5,6,7,8,9,10,11,12,13,16,18,19,20,21,22 | 23 | 2,3,4,14,15,17,24 |
| Airflow.airfoil-02 | 14 | 3 | 7 | 5,6,7,8,9,10,11,12,16,18,19,20,21,22 | 1,13,23 | 2,3,4,14,15,17,24 |

As shown in Table:All DPs Summary, these design points correspond to angles of attack of - 90, 90, and -20 degrees for the Mach 0.1 condition and angles of attack of -90, 90, 15, 15, and 20 degrees for the Mach 0.3 condition. Large angles of attack are more likely to have large separation zones and difficulty converging, or have solutions with unsteady flow, such as oscillating behavior. If a design point exhibits unsteady flow-like oscillating behavior, the performance characteristics of that design point can be summarized using Aerodynamic Coefficients Averaging, see Fluent Aero - Aerodynamic Coefficients Averaging in the Fluent Beta Features Manual for more details. If not, the design point must be recalculated with more robust solver settings. This procedure is detailed in the following steps.

15. Select Airflow.airfoil-01 under the Project View and open its airfoil-01 simulation file.

**Project → Simulation → Load Simulation**

All airfoil-01 related simulations will be loaded. To examine the convergence result of each design point, go to the Conv Criteria Met? column in Table:Summary and the Avg. Coeffs? column in Table:Coefficients.

<!-- page: 502 -->

Figure 2.86: Table Summary of Airfoil-01

| Table:Summary <Filter Filter Text |  |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|---|
| T DP | Mach | AoA [deg] | AoS [deg] | P [Pa] | T [K] | Reynolds | Avg Coeff Conv | Avg Residual | Conv Criteria Met? |
| 1 | 0.1 | 180.0 | 0.0 | 91613.8951 | 300.0 | 1.2920c+06 | 7.4476e-05 | 6.7330c-07 | yes |
| 2 | 0.1 | -90.0 | 0.0 | 91613.8951 | 300.0 | 1.2920e+06 | 1.9511e+00 | 7.4329e-04 | no |
|  | 0.1 | 90.0 | 0.0 | 91613.8951 | 300.0 | 1.2920c+06 | 7.6522e-01 | 8.1106e-04 | no |
| 4 | 0.1 | -20.0 | 0.0 | 91613.8951 | 300.0 | 1.2920e+06 | 3.1604e·02 | 8.5148e-05 | no |
| 5 | 0.1 | -15.0 | 0.0 | 91613.8951 | 300.0 | 1.2920e+06 | 4.4436e-05 | 4.8485e-07 | yes |
| 6 | 0.1 | -10.0 | 0.0 | 91613.8951 | 300.0 | 1.2920e+06 | 4.7513e·05 | 3.5036e-07 | yes |
| 7 | 0.1 | -5.0 | 0.0 | 91613.8951 | 300.0 | 1.2920e+06 | 9.7417e-05 | 2.2343e-07 | yes |
| 8 | 0.1 | 0.0 | 0.0 | 91613.8951 | 300.0 | 1.2920e+06 | 5.8255e-05 | 1.3045e-06 | yes |
| 9 | 0.1 | 5.0 | 0.0 | 91613.8951 | 300.0 | 1.2920e+06 | 6.0769e-05 | 1.6139e-06 | yes |
| 10 | 0.1 | 10.0 | 0.0 | 91613.8951 | 300.0 | 1.2920c+06 | 8.7735e-05 | 2.0947e-06 | yes |
| 11 | 0.1 | 15.0 | 0.0 | 91613.8951 | 300.0 | 1.2920e+06 | 5.8614e·05 | 2.6308e-06 | yes |
| 12 | 0.1 | 20.0 | 0.0 | 91613.8951 | 300.0 | 1.2920c+06 | 6.6229e-05 | 8.4219e-07 | yes |
| 13 | 0.3 | 180.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 5.1266e·05 | 7.2336e-07 | yes |
| 14 | 0.3 | -90.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 4.3188e+00 | 8.1692e-04 | no |
| 15 | 0.3 | 90.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 4.1963e-02 | 5.3076e-04 | no |
| 16 | 0.3 | -20.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 7.0683e-05 | 2.0987e-06 | yes |
| 17 | 0.3 | -15.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 1.6286e-01 | 5.0194e-04 | no |
| 18 | 0.3 | -10.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 7.6573e-05 | 2.8829e-07 | yes |
| 19 | 0.3 | -5.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 5.3624e-05 | 3.9152e-07 | yes |
| 20 | 0.3 | 0.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 7.2159e·05 | 1.6225e-06 | yes |
| 21 | 0.3 | 5.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 4.7146e-05 | 9.1864c-07 | yes |
| 22 | 0.3 | 10.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 5.7412e·05 | 2.9598e-07 | yes |
| 23 | 0.3 | 15.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 4.3114e-04 | 3.4495e-07 | partially |
| 24 | 0.3 | 20.0 | 0.0 | 30537.965 | 300.0 | 1.2920e+06 | 5.2668e-02 | 1.0548e-04 | no |

Figure 2.87: Table Coefficients of Airfoil-01

| Table:CoefficientsFilter Filter Text |  |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|---|
| DP | CI | Cd | Cm-y | Cm·p | Cm-r | CI Conv. | Cd Conv. | Max. Cm Conv. | Avg. Coeffs? |
| 1 | -2.1911e·01 | 1.8340e-02 | 2.4136e-15 | -4.9762e-02 | -7.3617e-16 | 8.9331e-05 | 5.9620e-05 | 1.8251e-04 | no |
| 2 | -8.0863e-02 | 2.4587e-00 | -3.5894e-15 | 6.5938e-01 | -5.9700e-16 | 3.8126e+00 | 8.9637e-02 | 1.9832e-01 | yes |
| 3 | 7.5843e-02 | 2.6414e+00 | -4.3142e-15 | -6.9144e-01 | -7.3584e-17 | 1.4722e+00 | 5.8260e-02 | 2.9058e-01 | yes |
| 4 | -4.4801e·01 | 2.4436e-01 | -3.1662e-15 | 2.4425e-02 | -7.5812e-16 | 4.8419e-02 | 1.4788e-02 | 8.2094e-02 | yes |
| 5 | -1.1885e+00 | 3.9410e-02 | -2.8574e-15 | -6.5749e-02 | -4.0660e-16 | 2.4478e-05 | 6.4395e-05 | 7.9537e-05 | no |
| 6 | -8.4227e·01 | 1.6759e-02 | -2.3906e-15 | -6.4127e-02 | -4.5336e-16 | 1.3085e-05 | 8.1940e-05 | 4.2088e-05 | no |
| 7 | -2.9623e-01 | 1.1961e-02 | -7.1554e-16 | -6.5689e-02 | -5.9146e-16 | 9.5333e-05 | 9.9500e-05 | 7.0915e-06 | no |
| 8 | 2.7643e-01 | 1.1243e-02 | -3.6797e-17 | -6.9661e-02 | -7.8907e-16 | 9.1430e-05 | 2.5080e-05 | 6.9772e-06 | no |
| 9 | 8.3430e-01 | 1.3158e-02 | -9.0754e-16 | -7.1174e-02 | -7.7817e-16 | 2.5891e-05 | 9.5647e-05 | 8.6912e-05 | no |
| 10 | 1.3182e+00 | 1.8465e-02 | -1.2672e-15 | -6.1657e-02 | -8.8842e-16 | 8.1435e-05 | 9.4035e-05 | 3.4939e-04 | no |
| 11 | 1.5998e+00 | 3.5897e-02 | -2.3326e-15 | -3.7132e-02 | -7.9596e-16 | 1.9292e-05 | 9.7936e-05 | 7.2001e-04 | no |
| 12 | 1.4482e+00 | 1.0803e-01 | -3.4484e-15 | -4.1505e-02 | -4.5839e-16 | 3.7828e-05 | 9.4631e-05 | 7.4942e-04 | no |
| 13 | -2.1889e-01 | 1.8855e-02 | 2.7216e-16 | -4.8511e-02 | -8.1550e-17 | 8.7105e-05 | 1.5426e-05 | 2.3494e-04 | no |
| 14 | -8.5730e-02 | 2.3460e+00 | -3.3501e-16 | 6.2912e-01 | -6.9806e-17 | 8.4557e+00 | 1.8200e-01 | 9.5813e-02 | yes |
| 15 | 2.3531e-03 | 2.5602e-00 | -4.7228e-16 | -7.6103e-01 | -1.1230e-17 | 5.6157e+01 | 1.0813e-01 | 2.2253e-01 | no |
| 16 | -4.4710e-01 | 2.5385e-01 | -3.2540e-16 | 2.3701e-02 | -8.5829e-17 | 7.8979e-05 | 6.2387e-05 | 1.2203e-03 | no |
| 17 | -8.2811e·01 | 2.0909e-01 | -2.8901e-16 | 4.2411e-02 | -6.2923e-17 | 1.1958e-01 | 2.0615e-01 | 5.6091e-01 | yes |
| 18 | -8.6616e·01 | 1.889e-02 | -2.4153e-16 | -7.1000e-02 | -5.3771e-17 | 9.8892e-05 | 5.4254e-05 | 1.4325e-04 | no |
| 19 | -3.0782e·01 | 1.2166e-02 | -5.3452e-17 | -6.9038e-02 | -6.8414e-17 | 1.9207e-05 | 8.8041e-05 | 2.6916e-05 | no |
| 20 | 2.8551e-01 | 1.1360e-02 | 1.9619e-17 | -7.2370e-02 | -8.9091e-17 | 6.3537e-05 | 8.0782e-05 | 6.5388e-05 | no |
| 21 | 8.5872e-01 | 1.4491e-02 | -9.4650e-17 | -7.2713e-02 | -8.4350e-17 | 2.2594e-05 | 7.1698e-05 | 6.7143e-05 | no |
| 22 | 1.3400e+00 | 2.2565e-02 | -1.3112e-16 | -5.7417e-02 | -9.3168e-17 | 5.7775e-05 | 5.7050e-05 | 2.0458e-04 | no |
| 23 | 1.5502e+00 | 4.9429e-02 | -2.6882e-16 | -2.9284e-02 | -7.3579e-17 | 6.1116e-05 | 8.0117e-04 | 4.6910e-05 | no |
| 24 | 1.2265e+00 | 1.5106e-01 | -3.8886e-16 | -5.3466e-02 | -3.6618e-17 | 4.9975e-02 | 5.5361e-02 | 1.6572e-01 | yes |
| Graphics | Convergence Input:Design Points | Table:Summary | Table:Coefficients Table:Forces | Table:Residuals | Graphs |  |  |  |  |

Follow the guidelines below to examine the convergence of each design point.

<!-- page: 503 -->

i. Examine if a design point reaches convergence criteria under the Conv Criteria Met? column within Table:Summary.

ii. If Conv Criteria Met? is yes, the airflow solution reached a steady state and the calculation met the converge criteria. For example, DP-1’s Residuals and lift-coefficient are shown below. Since this design points has sufficiently converged, further calculations are not required.

<!-- page: 504 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.88%20Convergence%20of%20Airfoil-01's%20DP-1.jpg)

Figure 2.88: Convergence of Airfoil-01's DP-1

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p504_591.jpg)

iii. If Conv Criteria Met? is no or partially, the airflow solution did not reach a steady state and the converge criteria is not met for all or part of the criteria. The airflow can be diverged

<!-- page: 505 -->

or oscillating within the domain. In this case, it is recommended to further investigate the design point.

iv. Next, examine if the airflow solution is oscillating and if coefficient averaging has been applied. Go to the Avg. Coeffs? column within Table:Coefficients. This column is displayed when the Aero Coefficient Averaging model is enabled, which is the default setting of the AET workflow. The Aero Coefficients Averaging model will be applied and average the post processed aero coefficients if the airflow solution is oscillating in a stable pattern for more than four periods. See Fluent Aero - Aerodynamic Coefficients Averaging in the Fluent Beta Features Manual for more details. By using this model, you can extract the average value of the lift and drag coefficients when a solution features oscillating unsteady behavior in the steady state solution which may be common for design points featuring high angles of attack. While these averaged lift and drag values may not necessarily be the same as the averages of full unsteady flow calculations, they may be sufficient for use in the performance look-up tables of Fluent’s VBM model. By using this model, you will not need to rerun the design point to achieve a steady state solution, which may be unattainable for some very high angles of attack.

v. If Avg. Coeffs? is yes, the airflow solution is oscillating and the average model is applied successfully. The aero coefficient is averaged and displayed. For example, DP-2 indicates that it has not met its convergence criteria. However, Aero Coefficient Averaging has been applied. Its Residuals and lift-coefficient curves are shown below. Notice that the lift coefficient is oscillating in a repeated way for more than 4 periods. Therefore, the average lift coefficient (Cl) is presented as the value of -9.944e-02 inside the table. Because the averaging was successful, you can keep the results of this design point and proceed to investigate the other DPs.

<!-- page: 506 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.89%20Convergence%20of%20Airfoil-01’s%20DP-2.jpg)

Figure 2.89: Convergence of Airfoil-01’s DP-2

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p506_593.jpg)

vi. If Avg. Coeffs? is no, the Aero Coefficient Averaging model was not applied. In this case, you need to investigate this design point further. For example, DP-15 indicates that its has

<!-- page: 507 -->

not met its convergence criteria and the averaging model is not able to average the aero coefficient. Its Residuals and lift-coefficient curves are shown as below.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.90%20Convergence%20of%20Airfoil-01’s%20DP-15.jpg)

Figure 2.90: Convergence of Airfoil-01’s DP-15

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p507_595.jpg)

<!-- page: 508 -->

This design point must be rerun with Convergence Settings set to Robust. Go to Input:Design Points and set DP-15’s Status from Updated to Needs Update.

| DP | Mach Number | Angle of Attack [deg] | Pressure [Pa] | Status |  |
|---|---|---|---|---|---|
| 15 | 0.3 | 90 | 30538 | Needs Update |  |

vii. Set your Solve settings.

Solution → Solve

| < Properties – Solve |  |
|---|---|
| Iterations | 5000 |
| Convergence Settings | Robust |
| Convergence Criteria | Default |

• Set Iterations to 5000.

• Set Convergence Settings to Robust.

• Set Convergence Criteria to Default.

Click Update to re-calculate DP-15’s airflow.

Wait for the simulation to be completed. DP-15’s status will automatically be updated. The updated Residuals and lift-coefficient curves are shown below.

<!-- page: 509 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.91%20Updated%20Convergence%20of%20Airfoil-01’s%20DP-15.jpg)

Figure 2.91: Updated Convergence of Airfoil-01’s DP-15

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p509_597.jpg)

<!-- page: 510 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p510_598.jpg)

From the lift -coefficient monitor, a stable oscillation has been achieved, the Avg. Coeffs? of DP-15 is now set to yes and the averaged lift-coefficient (Cl) is presented as -2.1489e-03 inside Table:Coefficients.

Repeat the guideline above to examine each design point of Airflow.airfoil-01 to ensure the convergence criteria has been met or the aerodynamic coefficients averaging features has been applied for all design points.

In this tutorial, only DP-15 from Airflow.airfoil-01, and DP-17 from Airflow.airfoil-02 were required to be recalculated using more robust convergence settings.

**Note:**

For more efficient recalculation of many design points, it is possible recalculate a group of design points from multiple sections sequentially (For example, DP-15 from Airflow.airfoil-01, and DP-17 from Airflow.airfoil-02) by following the steps below.

a. Load to the first airflow simulation.

Project View → Airflow.airfoil-01 Load in Solver. $\bigcup ^ { \frac { 1 } { 2 } }$

b. In the Input:Design Points table, change the Status of any design points you would like to recalculate to Needs Update, in this case, DP-15.

c. Set your Solve settings.

Solution → Solve

• Set Iterations to 5000.

• Set Convergence Settings to Robust.

• Set Convergence Criteria to Default.

d. Set your Simulation Conditions

Setup → Simulation Conditions $\bigcup ^ { \frac { 1 } { 2 } }$ Save Status of Design Points.

e. Close the simulation and save the case.

Project → Close Simulation

In the Information dialog box, press Yes to save the case.

f. Load the next airflow simulations and repeat steps 1 through 5 for any other design points you would like to recalculate, in this case, Airflow.airfoil-02 and DP-17.

g. Once the above steps have been completed for all design points you would like to recalculate, select $\boxed { \overbrace { \underset {} { \substack { \{ \{ rightarrow \{ \{ \} } \boxed { \{ \{ \{ \} } \} } } } } { \{ \{ \{ \{ \} } \} } } } { \{ \{ \{ \{ \} } \} } } } }$ File → AET Workflow → Continue...

<!-- page: 511 -->

In the Continue AET Workflow dialog box, set Restart from Step to 5: Run Airflow Simulations. Fluent Aero will sequentially connect to each airfoil simulation and recalculate any of the design points set to Needs Update.

If you are still having difficulty with convergence for a specific design point, you have a few options to consider in order to finish your project.

• To begin, change Convergence Settings to Custom and experiment with different custom solver settings to try and improve the convergence of the design point. Use the CFL approach, for example, with a range of 10 to 50 to allow the airflow solver to converge.

Second, if you are unable to converge the design point, you can delete it from the airfoil simulation and essentially remove that angle of attack point from the final aerodynamic performance look-up table file. All design points may not be required to generate a sufficient dataset for all airfoil sections.

16. Next, create a Parametric Graph to further post-process the design point results.

**Results → Graphs → Parametric Graph**

• In the Curve Settings section,

– Set Color to red.

– Keep all other default settings.

Click Plot. The curves of lift vs. AoA will be plotted as shown.

<!-- page: 512 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.92%20Lift%20Curves%20of%20Airfoil-01%20Profile.jpg)

Figure 2.92: Lift Curves of Airfoil-01 Profile

17. Repeat Step 14 to examine the results of Airflow.airfoil-02’s simulations. The lift curve of Airflow.airfoil-02 will be plotted as shown.

<!-- page: 513 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p513_600.jpg)

The AET workflow will update its output files automatically. After that, go to the AET project directory . $. / \tt O u t p u t /$ and open $a i r f o i l - \star$ .dat. The final AET output files for the Airflow.airfoil-01 profile are shown below.

<!-- page: 514 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图2.93%20AET%20Output%20Data%20File%20as%20VBM%20Input%20–%20Airfoil-01%20Profile.jpg)

Figure 2.93: AET Output Data File as VBM Input – Airfoil-01 Profile

If design points from multiple airfoil simulations are required to be rerun with Robust settings, it may be easier to update them all together instead of calculating each individual airfoil simulation manually as shown above.

• First, set and save the status of all design points required to be rerun with Robust settings from each airfoil section to Needs Update. For example, if DP-15 from each airfoil needs to be updated:

– Load to the first airflow simulation.

<!-- page: 515 -->

Project View → Airflow.airfoil-01 Load in Solver.

– In the Input:Design Points table, change the Status of any design points you would like to recalculate to Needs Update, in this case, DP-15.

– Set your Simulation Conditions

Setup → Simulation Conditions Save Status of Design Points.

– Close the simulation and save the case.

Project → Close Simulation

In the Information dialog box, press Yes to save the case.

– Load Airflow.airfoil-02 and repeat steps 1 through 5.

– Once the above steps have been completed for all design points you would like to recalculate, select File → AET Workflow → Continue...

In the Continue AET Workflow dialog box, set Restart from Step to 5: Run Airflow Simulations and ensure 6: Output Files is also selected under Execute the Following Steps. Click OK.

When 5: Run Airflow Simulations is executed, Fluent Aero will identify that Airflow.airfoil-01 and Airflow.airfoil-02 have a single design point that Needs Update and will sequentially connect to each airfoil simulation and recalculate that particular design point (DP-15). Since no other design points require update (the Status of all other design points is Updated), no other design points will be recalculated.

When 6: Output Files is executed, the output files will be recreated and the Summary and Convergence tables will appear. Investigate these tables to ensure Airlfow.airfoil-01:DP-15 and Airlfow.airfoil-02:DP-15 have now converged.

#### 2.5.5. Appendix

The following sections describe how to visualize your results within the Fluent Virtual Blade Model:

2.5.5.1. Using the Results of the AET Workflow in the Fluent Virtual Blade Model

2.5.5.2. Using the Virtual Blade Model With Fluent Aero

#### 2.5.5.1. Using the Results of the AET Workflow in the Fluent Virtual Blade Model

After completing the AET workflow, the next step is to run a Fluent simulation with the Virtual Blade Model. If you only want to simulate a single flight condition, you can do so in the classic Fluent Solution workspace. Fluent’s Virtual Blade Model Tutorials in the Fluent Tutorials contain instructions on how to run a VBM simulation using the Fluent Solution workspace. In this setup process, the following files produced by the current AET workflow tutorial can be used:

• Output/3D-Blade.airfoil-0*.dat

<!-- page: 516 -->

These files define the performance of each airfoil and should be used in the Geometry panel under the VBM Rotor Inputs dialog box.

• CAD/2D-section-geometry-params.csv

This file contains geometric information about each section’s position and orientation along the 3D blade. Information in this file could be helpful in setting up the Geometry panel under the VBM Rotor Inputs dialog box.

You have two airfoil performance files based on the results of the current tutorial:

Output

3D-Blade.airfoil-01.dat

3D-Blade.airfoil-02.dat

Table-All-DPs-Summary.csv

And the contents of 2D-section-geometry-params.csv are as follows:

| (Unit is in Meter) |  |  |  |  |  |  |  |  |
|---|---|---|---|---|---|---|---|---|
| Note: 2.5D CAD's Extruded Le | ngth is taking 5.0 | % Chord |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |
| SC CAD INPUT MODE: 3D-COM |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |
| BLADE CAD Z-DIMENSION: | 0.81002627 |  |  |  |  |  |  |  |
| BLADE CAD Z-MIN: | 0.19 |  |  |  |  |  |  |  |
| BLADE CAD Z-MAX: | 1.00002627 |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |
| BLADE ROTATION RADIUS: | 1.00002627 |  |  |  |  |  |  |  |
| NUMBER OF SECTIONS: | 5 |  |  |  |  |  |  |  |
| DISTRIBUTION OF SECTIONS: | Custom | ALONG | Rotation Radius |  |  |  |  |  |
| NOTE: LOCATIONS OF SECTIONS | BELOW ARE POSI | TIONS DISTRIBUTED A | LONG ROTATION R | ADIUS. |  |  |  |  |
|  |  |  |  |  |  |  |  |  |
| Section | Location (Z-axis) | Location (% of Radius) | Location (% of Z-L | E Position | TE Position | TE Type | (Org.) Chord Length G | eo.Twist Angle (degree) |
| 1 | 0.300007881 | 30 | 13.58077943 P | oint: (-0.061 P | oint: (0.075: | Blunt | 0.15049361 | 24.1518089 |
| 2 | 0.500013135 | 50 | 38.27198531 P | oint: (-0.062P | oint: (0.115: | Blunt | 0.191260431 | 21.58096895 |
| 3 | 0.700018389 | 70 | 62.96319118 P | oint: (-0.063 P | oint: (0.118 | Blunt | 0.190286622 | 17.32304744 |
| 4 | 0.800021016 | 80 | 75.30879412 P | oint: (-0.064 P | oint: (0.119: | Blunt | 0.190196833 | 15.18391365 |
| 5 | 0.900023643 | 90 | 87.65439706 P | oint: (-0.064 P | oint: (0.120 | Blunt | 0.190372531 | 13.04533649 |
|  |  |  |  |  |  |  |  |  |
|  |  |  |  |  |  |  |  |  |
| Scale Factor | (Output CAD) Chord Length ( | Output CAD) Extruded Length 3D-COM (CO | M) Type (CO | M) Chord Length (COM) Z-Span (COM Output) CAD/Mesh File |  |  |  |  |
| 6.644800416 | 1 | 0.05 airfoil-01 | single | 4 0.05 airfoil-01 |  |  |  |  |
| 5.228473011 | 1 | 0.05 airfoil-02 i | dentical | 1 | 0.05 airfoil-02 |  |  |  |
| 5.255230192 | 1 | 0.05 airfoil-02 i | dentical | 1 | 0.05 airfoil-02 |  |  |  |
| 5.257711104 | 1 | 0.05 airfoil-02 i | dentical | 1 | 0.05 airfoil-02 |  |  |  |
| 5.252858664 | 1 | 0.05 airfoil-02 i | dentical | 1 | 0.05 airfoil-02 |  |  |  |

These inputs can be used in the Geometry panel under the VBM Rotor Inputs dialog box, as shown below:

<!-- page: 517 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p517_602.jpg)

#### 2.5.5.2. Using the Virtual Blade Model With Fluent Aero

Fluent Aero can be used to utilize the Virtual Blade Model with a parametric sweep of design points. However, because the Virtual Blade Model is not yet directly available in Fluent Aero and, therefore, would need to open a Fluent Solution workspace via the Fluent Aero graphical user interface to start the setup process.

**Project → Workspaces → Solution**

This should be considered beta functionality and a basic guide to this process is provided below.

1. Create a new project file.

H4H File → New Project...

2. Enter VBM_helicopter_tutorial as the Project file name within the Select File dialog.

3. Select and import the VBM_helicopter_tutorial-setup.cas.h5 input grid found inside your fluent_aero_aet_tutorial.zip folder.

**Note:**

This file was produced by following the steps in Fluent’s Virtual Blade Model Helicopter Tutorial in the Fluent Tutorials, with minor changes to the boundary names to ensure the WindTunnel Component Group is setup automatically by Fluent Aero (the inlet, exit and wall boundaries are renamed to windtunnel-inlet, windtunnel-outlet and

<!-- page: 518 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p518_603.jpg)

windtunnel-wall, respectively, and the Named Expressions are updated to match the new boundary names).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p518_604.jpg)

Project → Simulation → New Aero Workflow

A New Simulation window will appear. Enter the Name of the New Simulation as VBM_helicopter_tutorial_custominput.

Your Project View will now contain an input folder and file.

Project View

Name

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p518_605.jpg)

VBM_helicopter_tutorial_custominputs * (loaded)

VBM_helicopter_tutorial-setup.cas.h5

4. Define the Airflow Physics of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p518_606.jpg)

**Setup → Airflow Physics.**

©Solver

Type

Pressure based

©Models

Viscous

K-Omega SST

©Materials

Air Properties

Air default

• In the Solver section:

– Set Type to Pressure based. (Currently, Fluent’s Virtual Blade Model only supports the Pressure based solver.)

– Keep all other default settings.

5. Set your solver settings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p518_607.jpg)

Solution → Solve Apply Solver Settings.

<!-- page: 519 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p519_608.jpg)

This will apply the Pressure based solver condition and any other conditions that were set up in the Fluent Aero workspace and the Fluent Solution workspace.

6. Copy all airfoil performance lookup table files, such as 3D-Blade.airfoil-0*.dat, to the simulation folder. They will now be located inside the same directory as your primary case file, for example, VBM_helicopter_tutorial-setup.cas.h5.

VBM_helicopter_tutorial_custom_inputs

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p519_609.jpg)

Name

3D-Blade.airfoil-01.dat

**7. Launch the Fluent Solution workspace.**

Project → Workspaces → Solution

<!-- page: 520 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p520_610.jpg)

8. Enable the Virtual Blade Model from the Fluent Solution workspace window.

Console

mesh/

parallel/

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p520_611.jpg)

server/ setup/

> /define/models/virtual-blade-model/enable? yes

• In the Console, type the following:

– /define/models/virtual-blade-model/enable? yes

9. Initialize the airflow calculation using standard initialization. This allows VBM access to the surfaces objects for use in defining the rotor surfaces.

• In the Console, type the following:

– /solve/initialize/initialize-flow

10. Set up all required VBM Rotor Inputs to define your rotor inputs.

Setup → Models → Virtual Blade Model

<!-- page: 521 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p521_612.jpg)

**ΘSetup**

Virtual Blade Model (On)

Acoustics (Off)

Aero-Optics (Off)

4 Structure (Off)

Eulerian Wall Film (Off)

Refer to Fluent’s Virtual Blade Model Tutorials in the Fluent Tutorials for more information on this step. After finishing your setup, click Change/Create to save the changes. Press OK to close the panel.

11. Apply the Virtual Blade Model.

• In the Console, type the following:

– /define/models/virtual-blade-model/apply

12. Run your calculation in the Fluent Aero workspace

Solution → Solve

| Properties - Solve |  |
|---|---|
| Iterations | 1000 |
| Convergence Settings Convergence Criteria | Default |
| Default |  |
| Update |  |

• Set Iterations to 1000.

• Set Convergence Settings to Default.

<!-- page: 522 -->

• Set Convergence Criteria to Default.

• Click Update.

The Virtual Blade Model conditions that were set up in the Fluent Solution workspace will be used for all design points.

#### 2.5.6. Summary

This tutorial demonstrated how to use Fluent Aero's AET workflow to extract the aerodynamic performance from sections defined along a 3D blade geometry and to export that data to a performance lookup table file suitable for use with Fluent’s Virtual Blade Model.

#### 2.5.7. Limitations

• No comma characters "," can be used in the full path of the working directory. This will cause the CAD generation step to fail.

<!-- page: 523 -->

## Chapter 3: Fluent Material Processing Tutorials

This chapter include several Material Processing Tutorials for Ansys Fluent.

The information in this chapter is divided into the following sections:

3.1. 3D Polymer Extrusion

3.2. Multiple Material Coextruded Tubing

3.3. 3D Polymer Blow Molding & Thermoforming

3.4. Injection Stretch Blow Molding (ISBM)

3.5. Glass Pressing

3.6. 3D Inverse Extrusion

3.7. Mesh Superposition Technique

### 3.1. 3D Polymer Extrusion

This tutorial is divided into the following sections:

3.1.1. Introduction

3.1.2. Problem Description

3.1.3. Setup and Solution

3.1.4. Results

3.1.5. Summary

#### 3.1.1. Introduction

This tutorial illustrates the simulation of a 3D extrusion process using the Fluent Materials Processing workspace (Fluent Materials Processing Workspace). The workspace will allow you to set up and solve a polymer extrusion problem so you can easily obtain an accurate prediction of the extrudate shape for a given die geometry under prescribed operating conditions.

In this tutorial you will learn how to use the Fluent Materials Processing workspace to:

• Easily set up your extrusion simulation

• Calculate a solution

• Analyze the results.

<!-- page: 524 -->

#### 3.1.2. Problem Description

This problem deals with the flow of a Newtonian fluid through a three-dimensional die. Due to the symmetry of the problem (the cross-section of the die is a square), the computational domain is defined for a quarter of the geometry and two planes of symmetry are defined.

The melt enters the die as shown in Figure 3.1: Problem Description (p. 504) at a flow rate of $Q = 1 0$ $\mathsf { c m } ^ { 3 } / s$ (a quarter of the actual flow rate) and the extrudate is obtained at the exit. At the end of the computational domain, it is assumed that the extrudate is fully deformed and that it will not deform any further. It is assumed that subdomain 2 is long enough to account for all the deformation of the extrudate.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.1%20Problem%20Description.jpg)

Figure 3.1: Problem Description

The incompressibility and momentum equations are solved over the computational domain. The domain for the problem is divided into two subdomains (as shown in Figure 3.1: Problem Description (p. 504)) so that the remeshing algorithm can be applied only to the portion of the mesh that will be deformed. The subdomain 1 represents the die where the fluid is confined. The subdomain 2 corresponds to the extrudate that is in contact with the air and can deform freely. The main aim of the calculation is to find the location of the free surface (the skin of the extrudate).

The boundary sets for the problem are shown in Figure 3.2: Boundary Sets for the Problem (p. 505), and the conditions at the boundaries of the domains are as follows.

• boundary 1: flow inlet, volumetric flow rate $Q=10\ cm ^{3}/ s$

• boundary 2: zero velocity

• boundary 3: symmetry plane

• boundary 4: symmetry plane

• boundary 5: free surface

• boundary 6: flow exit

<!-- page: 525 -->

**Figure 3.2: Boundary Sets for the Problem**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p525_614.jpg)

#### 3.1.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

3.1.3.1. Preparation

3.1.3.2. Launching Ansys Fluent

3.1.3.3. Setup Your Simulation

3.1.3.4. General Properties

3.1.3.5. Material Properties

3.1.3.6. Cell Zone Properties

3.1.3.7. Boundary Condition Properties

3.1.3.8. Mesh Deformation Properties

3.1.3.9. Solution

#### 3.1.3.1. Preparation

To prepare for running this tutorial:

1. Prepare a working folder for your simulation.

2. Download the 3d_extrusion.zip file .

3. Unzip the 3d_extrusion.zip file you have downloaded to your working folder.

<!-- page: 526 -->

4. The mesh file ext3d.msh can be found in the unzipped folder.

#### 3.1.3.2. Launching Ansys Fluent

1. Use the Fluent Launcher to start Ansys Fluent.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p526_615.jpg)

3. Click Start.

#### 3.1.3.3. Setup Your Simulation

Clicking Start in the Fluent Launcher opens the Fluent Materials Processing workspace.

<!-- page: 527 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p527_616.jpg)

The workspace is a version of Ansys Fluent that utilizes the power of the Ansys Polyflow solver to simulate polymer flows such as extrusion, blow molding, pressing, and so forth.

1. Open an extrusion geometry by reading in a Polyflow mesh file.

a. In the Setup properties, under Read, click the Mesh... button.

You can also use the File menu, and choose Read > Polyflow Mesh....

b. Locate and select the mesh file from your working folder (ext3d.msh)

c. Set the Mesh Length Unit to cm, and close the dialog box.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p527_617.jpg)

2. Set up an extrusion simulation (using the Simulation category of the Setup Ribbon).

Setup → Simulation → Use Template...

This will display the Simulation Template dialog.

<!-- page: 528 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p528_618.jpg)

a. Set the Type to Extrusion.

b. Set the Goal to be Predict extrudate shape.

c. Keep the Number of fluids as 1.

**d. Click Apply.**

This will instruct the workspace to set up the appropriate objects and settings based on your selections.

**Note:**

Notice the Outline View's use of status icons. A green check mark indicates the properties of that object are satisfactory. A red 'x' indicates that attention is required for that object.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p528_619.jpg)

<!-- page: 529 -->

You can progress down the Outline View (or across the Ribbon) to complete your simulation settings using each object's property pages.

#### 3.1.3.4. General Properties

Click the General node in the Outline View to display general settings for the problem setup.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p529_620.jpg)

1. Select General in the Outline View to review general properties of the simulation.

2. Review the settings in the properties page.

3. Make sure that Steady is selected for the Calculation Type.

4. Enter 3D die swell for the Task Name.

#### 3.1.3.5. Material Properties

Fluent indicates which material properties are relevant by graying out the irrelevant properties. For this model you will only define the viscosity of the material.

Even though the default material's (fluid) properties are up-to-date, you will change how that material's viscosity is defined.

<!-- page: 530 -->

Properties - fluid

Name

fluid

Density Law

Thermal Properties

Elastic Properties

Viscosity Law Shear Rate Dependence Temperature Dependence

©Cross Law Zero Shear Viscosity [Pa s] Time Constant [s] Cross Law Index

Simplified Viscoelastic Properties Integral Viscoelastic Properties Differential Viscoelastic Properties Reinforcement Properties Foaming Properties Radiation Properties Viscosity Law in Porous Medium

Export

Delete

1. Select fluid under Materials in the Outline View to review material properties of the simulation.

2. In the Properties - fluid panel, click the icon to the left of the Viscosity Law category to define the viscosity properties of the fluid.

**3. For Shear Rate Dependence, select Cross.**

The Cross law exhibits shear-thinning (the decrease in viscosity as the shear rate increases) that is a characteristic of many polymers. The viscosity in this tutorial is given by the Cross law:

$$ \eta {=}\frac{\eta_{0}}{1{+}\left( \lambda \dot{\gamma} \right)^{m}}\tag{3.1} $$

where:

= zero shear-rate viscosity = 85000 poise

= natural time = 0.2 s

= Cross law index = 0.3

= shear rate

4. For Zero Shear Viscosity [Pa s], enter 85000.

5. For Time Constant [s], enter 0.2.

<!-- page: 531 -->

**6. For Cross Law Index, enter 0.3.**

#### 3.1.3.6. Cell Zone Properties

In this portion of the tutorial, you will assign your fluid cell zones.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p531_621.jpg)

1. Select fluid-zone under Cell Zones in the Outline View to review cell zone properties of the simulation.

2. For Zones, select the field to open the ZoneId dialog.

3. In the ZoneId dialog, select both subdomain1 and subdomain2 and click OK to keep your selections and close the dialog.

#### 3.1.3.7. Boundary Condition Properties

In the following steps you will set the conditions at each of the boundaries of the simulation.

1. Set inlet conditions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p531_622.jpg)

a. Select inlet under Fluid Boundary Conditions in the Outline View to review inlet boundary conditions for the simulation.

<!-- page: 532 -->

b. Select boundary1 as the Boundary Zone.

c. Select Volume Flow as the Flow Specification.

d. Select fluid as the Incoming material.

e. Enter 0.00001 m^3/s (10 cm^3/s) as the Volume Flow Rate.

2. Set outlet conditions.

| Properties - extrudate-exit |  |
|---|---|
| Name | extrudate-exit |
| Type | Extrudate exit 4 |
| Boundary Zone | 1 selected [boundary...] |
| ΘExtrudate Exit Condition |  |
| Fixed Edges of Extrudate Exit | None |
| Flow Specification | No force |

a. Select extrudate-exit under Fluid Boundary Conditions in the Outline View to review exit boundary conditions for the simulation.

b. Select boundary6 as the Boundary Zone.

3. Set symmetry conditions.

| < Properties - Symmetry |  |
|---|---|
| Name | Symmetry |
| Type | Symmetry |
| Boundary Zone | 4 selected [boundary...] |

a. Select Fluid Boundary Conditions in the Outline View, and click the New... button in its properties window, or right-click in the tree and add a new condition to the tree.

b. Rename the new condition to Symmetry.

c. Set the Type to Symmetry.

d. Select boundary3-subdomain1, boundary3-subdomain2, boundary4-subdomain1, and boundary4-subdomain2 as the Boundary Zone.

4. Set free surface conditions.

<!-- page: 533 -->

| Properties - free-surface |  |  |
|---|---|---|
|  |  |  |
| Name |  |  |
|  |  |  |
| Type | Free surface 4 |  |
| Boundary Zone | 1 selected [boundary...] |  |
| Free Surface Condition |  |  |
| Fixed Part | 1 selected [boundary...] |  |
| Gauge Pressure [Pa] |  |  |
|  |  |  |

a. Select free-surface under Fluid Boundary Conditions in the Outline View to review free surface boundary conditions for the simulation.

b. Select boundary5 as the Boundary Zone.

c. Select boundary2 as the Fixed Part.

**5. Set wall conditions.**

At a solid-liquid interface, the velocity of the liquid is that of the solid surface. Hence the fluid is assumed to stick to the wall. This is known as the no-slip condition because the liquid is assumed to adhere to the wall, and hence, has no velocity relative to the wall.

| 回< Properties - wall |  |
|---|---|
| Name | wall |
| Type | Wall |
| Boundary Zone | 1 selected [boundary... |
| Wall Condition |  |
| Slip Specification | No slip |
| Wall Velocity | Stationary |
|  |  |

a. Select wall under Fluid Boundary Conditions in the Outline View to review wall boundary conditions for the simulation.

b. Select boundary2 as the Boundary Zone.

#### 3.1.3.8. Mesh Deformation Properties

This model involves a free surface, whose shape is unknown a priori, which will be calculated together with the flow equations. A portion of the mesh is affected by the relocation of this boundary, so a remeshing technique is applied on this part of the mesh. The free surface is entirely contained within subdomain 2, therefore only subdomain 2 is affected by the relocation of the free surface.

<!-- page: 534 -->

| Properties - extrudate < |  |  |
|---|---|---|
| Name |  |  |
|  |  |  |
|  | extrudate |  |
|  |  |  |
| Type | Extrudate |  |
| Zones | 1 selected [subdomai...] |  |
| Extrudate Deformation MethodInlet Section | Optimesh-3D |  |
| 1 selected [subdomai...] |  |  |
| Outlet Section |  |  |

1. Under Mesh Deformations, select extrudate to edit the default properties of the extrudate exit for your simulation.

2. Select subdomain2 for Zones.

3. Select Optimesh-3D for the Extrudate Deformation Method.

4. Select subdomain2-subdomain1 for the Inlet Section.

5. Select boundary6 for the Outlet Section.

The purpose of the remeshing technique is to relocate internal nodes according to the displacement of boundary nodes due to the motion of the free surface, since a part of the mesh is deformed. For 3D extrusion problems where large deformations of the extrudate are expected, the optimesh remeshing technique is recommended

The optimesh remeshing technique requires the direction of extrusion to be parallel to the , , or axis, and all slices into which the remeshing domain is cut must be perpendicular to the extrusion axis.

The domain to be remeshed is cut into a series of 2D slices (planes) in a direction perpendicular to the direction of extrusion, and each plane is remeshed independently. For this process, Polyflow requires the selection of the initial plane and the final plane. In this problem, the initial plane is the intersection of subdomain 2 with subdomain 1, and the final plane is the intersection of subdomain 2 with the flow exit (boundary 6).

#### 3.1.3.9. Solution

Open the Solution branch of the Outline View (or use the Ribbon). Here, you can review problem setup and other solution properties. Most items indicate that current default values are appropriate.

**Solution**

Q Probes

① Derived Quantities✓

Methods

Calculation Activities✓

Outputs V

Monitors

ΘRun Calculation

<!-- page: 535 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p535_623.jpg)

**1. Review your problem setup.**

**a. Select Run Calculation to see available options.**

Check your simulation settings to see if a calculation can be performed. If the settings check is successful, click Calculate to begin calculating a solution. Once the solution is complete, click View Listing to see details of the simulation.

Run Calculation

Check

Calculate

Pause

Stop

Resume

View Listing

b. Click Check to review your simulation settings. Fluent will inform you as to whether or not your setup contains any problems and will provide guidance to solve any issues.

**2. Calculate a solution.**

a. Click Calculate to begin the computing a solution.

b. Once the calculations are complete, check the solution's listing in the Transcript tab, at the bottom of the Graphics window, to confirm its success. You can confirm that the solution proceeded as expected by looking for the following printed at the bottom of the listing file:

**3. Save the work.**

Your work can be preserved using a "session" file - a Materials Processing workspace-specific case file (*.mprcas) that contains your settings and your results.

File → Write → Session..., entering extrusion-3D as the name of the session.

#### 3.1.4. Results

Review results using the various tools in the Results section of the Outline View or the Ribbon where you can setup contours, vectors, and so on.

1. Display the velocity distribution on the boundaries.

<!-- page: 536 -->

Results → Graphics → Contour → New

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.3%20Contour%20Properties.jpg)

Figure 3.3: Contour Properties

a. Keep the default Name (contour-1).

b. For the Field, select VELOCITIES[].

c. For the Surfaces, select the field to open the Surfaces dialog where you can select the relevant boundaries. Once your selections are complete, click OK to close the dialog.

<!-- page: 537 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.4%20Selecting%20Boundaries%20in%20the%20Surfaces%20Dialog.jpg)

Figure 3.4: Selecting Boundaries in the Surfaces Dialog

d. Keep the remaining defaults and click Display to see the velocity magnitude contour plot in the Graphics window.

Use the toolbars in the Graphics window to adjust the display so that it is in an isometric orientation, and fits the window.

<!-- page: 538 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.5%20Contours%20of%20Velocity%20Magnitude.jpg)

Figure 3.5: Contours of Velocity Magnitude

2. Display contours of velocity in cross-sectional planes, at Z = 0, 0.08, 0.15, and 0.45 m.

a. Create a cross-section planes at Z = 0 m.

| Properties - plane-1 |  |
|---|---|
| Name | plane-1 |
| Plane Settings |  |
| Creation Mode | XY Plane |
| Z [m] | 0 |

In the Properties - plane-1 panel, under Plane Settings, select XY Plane for the Creation Mode, enter 0 for Z, and click Display.

b. Create additional cross-section planes for Z = 0.08, 0.15, and 0.45 m.

Once complete, you should have four separate plane surfaces available.

<!-- page: 539 -->

You could also have used the Create Multiple Plane dialog to easily create multiple surfaces.

c. Display contours of velocity in the cross-sectional planes.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p539_627.jpg)

Results → Graphics → Contour → New

In the properties of contour-2, select VELOCITIES[] for the Field, and for the Surfaces, select the four plane surfaces you just created, keep the remaining defaults, and click Display..

<!-- page: 540 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.6%20Velocity%20Profiles%20at%20Cross-Sections.jpg)

Figure 3.6: Velocity Profiles at Cross-Sections

#### 3.1.5. Summary

This tutorial introduced the concept of a 3D extrusion problem using the Fluent Materials Processing workspace. You solved the problem using a specific 3D geometry for the die and made suitable assumptions about the physics of the problem. You analyzed the factors affecting the extrudate shape. In addition you learned how to use the optimesh remeshing method, which is recommended for 3D extrusion problems.

### 3.2. Multiple Material Coextruded Tubing

This tutorial is divided into the following sections:

3.2.1. Introduction

3.2.2. Problem Description

3.2.3. Setup and Solution

3.2.4. Results

3.2.5. Summary

#### 3.2.1. Introduction

This tutorial demonstrates the simulation of a multiple material coextrusion process using the Fluent Materials Processing workspace. A coextrusion process allows for two or more different polymer materials to be combined into a single product. Depending on the materials used, the process allows for the creation of products with unique properties, such as increased strength, resistance to corrosion,

<!-- page: 541 -->

or insulation. The versatility of coextruded plastic profiles and tubing makes coextrusion an ideal manufacturing process for a wide range of products.

In this tutorial you will learn how to use the Fluent Materials Processing workspace to set up a coextrusion simulation using multiple materials, calculate the solution, and analyze the results.

#### 3.2.2. Problem Description

This tutorial considers the flow of two different isothermal polymer materials through a three-dimensional die. The problem consists of two inlets, one for each material, which are coextruded through the die to produce a multi-layered tubing structure at the exit.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.7%20Problem%20Description%20Inlet.jpg)

Figure 3.7: Problem Description Inlet

The domain for the problem is divided into two parts, the first part is the die where the two fluid materials are confined between the inner wall and outer wall, as can be seen in Figure 3.7: Problem Description Inlet (p. 521). The second part corresponds to the multi-material extrudate tubing which is in contact with the air and can deform freely along the inner and outer surfaces, as can be seen in Figure 3.8: Problem Description Exit (p. 522).

The first inlet (inlet1) is positioned at the top of the die where the first material, high density polyethylene, enters into the domain at a flow rate of $Q = 175 \times 10^{-6} m ^3/ s$ The second inlet (inlet 2) is positioned at the bottom of the die where the second material, linear low density polyethylene, enters into the domain at a flow rate of $Q = 25 \times 10^{-6} m ^3 / s$

<!-- page: 542 -->

**Figure 3.8: Problem Description Exit**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p542_630.jpg)

At the end of the computational domain, it is assumed that the motion of the multi-material extruded tubing is fully developed and that it will not deform any further. It is assumed that the extrusion domain is long enough to account for the entire deformation of the extrudate.

#### 3.2.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

3.2.3.1. Preparation

3.2.3.2. Launching Ansys Fluent

3.2.3.3. Setup Your Simulation

3.2.3.4. General Properties

3.2.3.5. Material Properties

3.2.3.6. Cell Zone Properties

3.2.3.7. Boundary Condition Properties

3.2.3.8. Mesh Deformation Properties

3.2.3.9. Solution

#### 3.2.3.1. Preparation

To prepare for running this tutorial:

1. Prepare a working folder for your simulation.

2. Download the coextrusion.zip file .

3. Unzip the coextrusion.zip file you have downloaded to your working folder.

4. The mesh file coextruded_tubing.msh can be found in the unzipped folder.

#### 3.2.3.2. Launching Ansys Fluent

1. Use the Fluent Launcher to start Ansys Fluent.

2. Select Materials Processing in the list of Fluent workspaces.

<!-- page: 543 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p543_631.jpg)

**3. Click Start.**

#### 3.2.3.3. Setup Your Simulation

Clicking Start in the Fluent Launcher opens the Fluent Materials Processing workspace.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p543_632.jpg)

1. Open the geometry by reading in a Polyflow mesh file.

a. In the Setup properties, under Read, click the Mesh... button.

You can also use the File menu, and choose Read > Polyflow Mesh....

<!-- page: 544 -->

b. Locate and select the mesh file from your working folder (coextruded_tubing.msh)

c. Set the Mesh Length Unit to m, and close the dialog box.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p544_633.jpg)

2. Set up an extrusion simulation (using the Simulation category of the Setup Ribbon).

Setup → Simulation → Use Template...

This will display the Simulation Template dialog.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p544_634.jpg)

a. Set the Type to Extrusion.

b. Set the Goal to be Predict extrudate shape.

c. Enter 2 for the Number of fluids.

d. Click Apply.

This will instruct the workspace to set up the appropriate objects and settings based on your selections.

**Note:**

Notice the Outline View's use of status icons. A green check mark indicates the properties of that object are satisfactory. A red 'x' indicates that attention is required for that object.

<!-- page: 545 -->

You can progress down the Outline View (or across the Ribbon) to complete your simulation settings using each object's property pages.

#### 3.2.3.4. General Properties

Display and review the general settings for the problem setup.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p545_635.jpg)

1. Select General in the Outline View to review general properties of the simulation.

2. Review the settings in the properties page.

3. Make sure that Steady is selected for the Calculation Type.

<!-- page: 546 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p546_636.jpg)

#### 3.2.3.5. Material Properties

For this tutorial, you will replace the two fluids that were created for you with two materials imported from an installed material library.

1. Import a new material from the materials library.

Click the Import from library button in the Materials property page. Alternatively, you can right-click on the Materials node, and select Import from library from the context menu.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p546_637.jpg)

Materials Import from library

This displays the Library of Materials dialog box.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p546_638.jpg)

a. Select Extrusion for the Family.

b. Select Extrusion_HDPE_isothermal_463K for the Material.

c. Click OK to close the dialog.

The new material will be added to the list of materials in the Outline View.

2. Import another material from the library by repeating the same procedure.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p546_639.jpg)

Cancel

a. Select Extrusion for the Family

b. Select Extrusion_LLDPE_isothermal_463K for the Material.

c. Click OK to close the dialog.

The new material will be added to the list of materials in the Outline View.

3. Remove the original fluid materials (fluid-1 and fluid-2).

a. Select fluid-1 in the Outline View, right-click and select Delete from the context menu.

Setup → Materials → fluid-1

<!-- page: 547 -->

You will be prompted to make sure you want to remove the material. Click Yes to remove the material.

b. Perform the same operation for fluid-2 to remove it from your setup.

4. Review material properties.

a. Select Extrusion_HDPE_isothermal_463K under Materials in the Outline View to review material properties of the simulation.

b. Review the density and the viscosity settings for the first material.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p547_640.jpg)

c. Review the density and the viscosity settings for the Extrusion_LLDPE_isothermal_463K material.

<!-- page: 548 -->

| ⑤< Properties - Extrusion_LLDPE_isothermal_463K |  |
|---|---|
| Name | Extrusion_LLDPE_isothermal_463K |
| Density Law |  |
| Density [kg/m^3] | 940 |

Thermal Properties

| ©Viscosity Law |  |
|---|---|
| Shear Rate Dependence | Carreau-Yasuda |
| Temperature Dependence | None |
| ©Carreau-Yasuda Law |  |
| Zero Shear Viscosity [Pa s] | 7940.77 |
| Time Constant [s] | 0.0156989 |
| Power Law Index |  |
| Infinite Shear Viscosity [Pa s] | 2.27219e-7 |
|  | 0 |
| Plateau Index | 0.540456 |

Simplified Viscoelastic Properties

Integral Viscoelastic Properties

Differential Viscoelastic Properties

Reinforcement Properties

Foaming Properties

Radiation Properties

Viscosity Law in Porous Medium

Export

Delete

#### 3.2.3.6. Cell Zone Properties

In this portion of the tutorial, you will assign your fluid cell zones.

| Properties - fluid-zone |  |
|---|---|
| fluid-zone Name |  |
| Fluid Type |  |
| Zones |  |
| 2 selected [die, ext...] Fluid Model |  |
| Generalized newtonian V Multiple Materials |  |
| Fluid Material(s) |  |
| 2 selected [Extrusio...] |  |
|  |  |
| Display Delete |  |

1. Select fluid-zone under Cell Zones in the Outline View to review cell zone properties of the simulation.

<!-- page: 549 -->

2. For Zones, select the field to open a selection dialog.

3. In the selection dialog, select both available zones: die and extrudate and click OK to keep your selections and close the dialog.

4. For Fluid Material(s), select the field to open a selection dialog.

5. In the selection dialog, select the two materials previously created: Extrusion_HDPE_isothermal_463K and Extrusion_LLDPE_isothermal_463K and click OK to keep your selections and close the dialog.

#### 3.2.3.7. Boundary Condition Properties

In the following steps you will set the conditions at each of the boundaries of the simulation.

1. Set outlet conditions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p549_641.jpg)

a. Select extrudate-exit under Fluid Boundary Conditions in the Outline View to review the exit boundary conditions for the simulation.

b. Select exit as the Boundary Zone.

c. Select Take-up Velocity as the Flow Specification.

d. Enter 0 m/s for Vx.

e. Enter 0 m/s for Vy.

f. Enter 0.5 m/s for Vz.

2. Set free surface conditions.

<!-- page: 550 -->

Display

Delete

a. Select free-surface under Fluid Boundary Conditions in the Outline View to review free surface boundary conditions for the simulation.

b. Select innersurface as the Boundary Zone.

c. Select innerwall as the Fixed Part.

3. Define a new free surface boundary.

Click the New... button in the Fluid Boundary Conditions property page. Alternatively, you can right-click on the Fluid Boundary Conditions node, and select New... from the context menu.

**Fluid Boundary Conditions New...**

1 selected [outerwal...]

Display

Delete

a. Enter outer-free-surface for the Name.

b. Select Free surface for the Type.

c. Select outersurface for the Boundary Zone.

d. Select outerwall for the Fixed Part.

4. Set inlet conditions for the Extrusion_HDPE_isothermal_463K material.

<!-- page: 551 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p551_642.jpg)

Delete

a. Select inlet-for-fluid-1 under Fluid Boundary Conditions in the Outline View to review inlet boundary conditions for the simulation.

b. Select inlet1 for the Boundary Zone.

c. Select Volume Flow for the Flow Specification.

d. For the Incoming Material, select Extrusion_HDPE_isothermal_463K.

e. Enter 175e-6 m^3/s for the Volume Flow Rate.

5. Set inlet conditions for the Extrusion_LLDPE_isothermal_463K material.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p551_643.jpg)

a. Select inlet-for-fluid-2 under Fluid Boundary Conditions in the Outline View to review inlet boundary conditions for the simulation.

b. Select inlet2 for the Boundary Zone.

c. Select Volume Flow for the Flow Specification.

<!-- page: 552 -->

d. For the Incoming Material, select Extrusion_LLDPE_isothermal_463K.

e. Enter 25e-6 m^3/s for the Volume Flow Rate.

6. Set wall surface conditions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p552_644.jpg)

Delete

a. Select wall under Fluid Boundary Conditions in the Outline View to review free surface boundary conditions for the simulation.

b. Select innerwall as the Boundary Zone.

c. Select Partial slip for the Slip Specification.

d. Retain the selection of Navier law for the Slip Model.

e. Enter 1e6 kg/(m^2 s) for the Friction Coefficient.

7. Define a new wall boundary.

Click the New... button in the Fluid Boundary Conditions property page. Alternatively, you can right-click on the Fluid Boundary Conditions node, and select New... from the context menu.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p552_645.jpg)

Fluid Boundary Conditions New...

<!-- page: 553 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p553_646.jpg)

a. Enter outer-wall for the Name.

b. Select Wall for the Type.

c. Select outerwall for the Boundary Zone.

d. Select Partial slip for the Slip Specification.

e. Retain the selection of Navier law for the Slip Model.

f. Enter 1e6 kg/(m^2 s) for the Friction Coefficient.

#### 3.2.3.8. Mesh Deformation Properties

This model involves two free surfaces, whose shape is unknown a priori, which will be calculated together with the flow equations. A portion of the mesh is affected by the relocation of these boundaries, so a mesh deformation technique is applied on this part of the mesh. The extrudate is entirely contained between the inner and outer surfaces, therefore this will be the only zone affected by the mesh deformation algorithm.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p553_647.jpg)

<!-- page: 554 -->

1. Under Mesh Deformations, select extrudate to edit the default properties of the extrudate exit for your simulation.

2. Select extrudate for Zones.

3. Select Streamwise for the Extrudate Deformation Method.

4. Select extrudate-die for the Inlet Section.

5. Select exit for the Outlet Section.

#### 3.2.3.9. Solution

Open the Solution branch of the Outline View (or use the Ribbon). Here, you can review problem setup and specify other solution properties.

**1. Define the Calculation Activities.**

| Properties - Calculation Activities < |  |  |  |
|---|---|---|---|
| Iterations Criterion |  | Program controlled 4 |  |
| Convergence Criterion |  |  | Program controlled A |
| Divergence Criterion | Program controlled 4 |  |  |
| Solver Type | Program controlled |  |  |
| Use Double-Precision BufferRestart Options |  |  |  |
| Restart Type | No previous solution |  |  |
| ©Launch Options |  |  |  |
| Solver ArgumentsSolver Keywords |  |  |  |
|  |  |  |  |
|  | Number of Processors | 7 |  |
|  | GPU | none |  |
| ©Continuation Controls |  |  |  |
|  | Initial Value | 0 |  |
|  | Upper Limit | 1 |  |
| Initial Step Size | 0.1 |  |  |
|  | Minimum Step Size | 0.001 |  |
|  | Maximum Step Size |  | 0.25 |
| Integration SchemeConvergence StrategiesMultiple MaterialsFree Surfaces and Moving Interfaces | Maximum Number of Steps |  |  |
| Implicit Euler 4 |  |  |  |
| VVV |  |  |  |
| Viscosity and Slip |  |  |  |
| Flow at InletTake-up at Extrudate Exit |  |  |  |

<!-- page: 555 -->

a. The number of processors is set to 4 by default, which is sufficient for most cases. However, for this problem we will increase the number of processors to 7 which will moderately increase the marginal speedup. Note that the value specified for the processor count does not need to be a power of 2.

i. Enter 7 for the Number of Processors.

b. The primary source of non-linearity in a coextrusion flow originates from the transport of immiscible materials and their respective properties. At each location in the calculation domain, equations must be inspected for the appropriate properties assignment. For facilitating the calculation, convergence strategies are available. Next to convergence strategy for multiple materials, which is often recommended for coextrusion flow calculations, we also enable convergence strategies for free surfaces and moving interfaces as well as for viscosity and slip.

i. Enable the Multiple Materials option.

ii. Enable the Free Surfaces and Moving interfaces option.

iii. Enable the Viscosity and Slip option.

2. Review your problem setup.

a. Select Run Calculation to see available options.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p555_648.jpg)

b. Click Check to review your simulation settings. The Fluent Materials Processing workspace will inform you as to whether or not your setup contains any problems and will provide guidance to solve any issues.

3. Calculate the solution.

<!-- page: 556 -->

a. Click Calculate to begin the computation of the solution.

Depending on your machine, the calculation should take approximately 20 to 25 minutes to complete.

b. Once the calculations are complete, check the solution's listing in the Transcript tab to confirm its success. You can confirm that the solution proceeded as expected by looking for the following printed at the bottom of the listing file:

4. Save the work.

Your work can be preserved using a "session" file - a Materials Processing workspace-specific case file (*.mprcas) that contains your settings and your results.

File → Write → Session..., entering coextruded-tubing as the name of the session.

#### 3.2.4. Results

Review results using the various tools in the Results section of the Outline View or the Ribbon where you can setup contours, vectors, and so on.

1. Display the fluid fraction distribution on the boundaries.

Results → Graphics → Contour → New

<!-- page: 557 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.9%20Contour%20Properties.jpg)

Figure 3.9: Contour Properties

The fluid fraction distibution (FLUIDFRACTION1) represents the proportion or fraction of fluid material within the multi-layered tubing.

a. For the Name, enter coextrusion-fluid-fraction.

b. For the Field, select FLUIDFRACTION1.

c. For the Surfaces, select the field to open the Surfaces dialog where you can select the relevant boundaries. Once your selections are complete, click OK to close the dialog.

<!-- page: 558 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.10%20Selecting%20Boundaries%20in%20the%20Surfaces%20Dialog.jpg)

Figure 3.10: Selecting Boundaries in the Surfaces Dialog

d. Keep the remaining defaults and click Display to see the fluid fraction contour plot in the graphics window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.11%20Contours%20of%20FLUIDFRACTION1.jpg)

Figure 3.11: Contours of FLUIDFRACTION1

<!-- page: 559 -->

In Figure 3.11: Contours of FLUIDFRACTION1 (p. 538) we can see the high density polyethylene in blue, and the linear low density polyethylene in red. The interface between these two polymers is shown in green. A more refined mesh in the zone where the fluid fraction varies will improve the interface location.

#### 3.2.5. Summary

This tutorial introduced the concept of a 3D coextrusion problem with multiple materials using the Fluent Materials Processing workspace. You solved the problem using a specific 3D geometry for the die and made suitable assumptions about the physics of the problem.

### 3.3. 3D Polymer Blow Molding & Thermoforming

This tutorial is divided into the following sections:

3.3.1. Introduction

3.3.2. Problem Description

3.3.3. Setup and Solution

3.3.4. Results

3.3.5. Summary

#### 3.3.1. Introduction

This tutorial illustrates the simulation of a 3D blow molding process using the Fluent Materials Processing workspace (Fluent Materials Processing Workspace). The workspace will allow you to set up and solve a polymer blow molding problem so you can easily obtain an accurate prediction of the shaped object for a given mold geometry under prescribed operating conditions.

In this tutorial you will learn how to use the Fluent Materials Processing workspace to:

• Easily set up your blow molding / thermoforming simulation

• Calculate a solution

• Analyze the results, such as generating thickness-based contour plots and running transient animations.

#### 3.3.2. Problem Description

This tutorial simulates a typical thermoforming situation for a blister. Figure 3.12: Thermoforming of a Blister, Sheet (blue) and Mold (red) (p. 540) shows a view of the process in the initial configuration.

<!-- page: 560 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p560_652.jpg)

To reduce the computational run time, and utilizing the symmetric nature of the blister, only one quarter of the blister/mold is modeled, Figure 3.12: Thermoforming of a Blister, Sheet (blue) and Mold (red) (p. 540). From a geometric point of view, the initial (1/4) film has the following dimensions:

• Length = 0.015 m

• Width = 0.05 m

• Initial thickness = 0.0005 m

This tutorial demonstrates the modeling of a polymer sheet made up of several layers, as it is often the case for packaging food or medication, where one layer provides mechanical resistance and another layer provides a humidity barrier.

The thickness of the layer, when compared to the length/width of the blister, is rather small. This allows for the use of the membrane (shell) element, which is suited for the analysis of 3D blow molding and thermoforming simulations. The use of the membrane element is presently restricted to time-dependent flows and is combined with Lagrangian representation (each mesh node is a material point). Node displacement results from the time integration of nodal velocity.

The finite element mesh and the boundary conditions are displayed in Figure 3.13: Finite Element Mesh, Subdomains and Boundary Sets (p. 541). A 3D surface mesh has been generated for both the mold and the film. The most important aspect is the proper description of the inner mold surfaces that will shape the blister.

The film has the following material properties:

<!-- page: 561 -->

• First layer: Viscosity = 5500 Pa -s

Second layer: Viscosity = 4000 Pa -s

• First layer: Density = 975 kg/m3

Second layer: Density = 1100 kg/m3

• First layer: Initial thickness = 0.0002 m

Second layer: Initial thickness = 0.0003 m

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.13%20Finite%20Element%20Mesh,%20Subdomains%20and%20Boundary%20Sets.jpg)

Figure 3.13: Finite Element Mesh, Subdomains and Boundary Sets

As seen in Figure 3.13: Finite Element Mesh, Subdomains and Boundary Sets (p. 541), the topology involves two subdomains:

• Subdomain 1 = film

• Subdomain 2 = mold

and four boundary sets:

• Boundary 1: will be fixed (clamped boundary)

• Boundary 2: will be fixed (clamped boundary)

• Boundary 3: symmetry boundary condition with respect to the x-axis

• Boundary 4: symmetry boundary condition with respect to the y-axis

The inflation pressure will be defined on the subdomain representing the film (Subdomain 1).

When considering contact with a mold, typically, two cases may be encountered:

<!-- page: 562 -->

• The moving mold comes in contact with the shell and the shell acquires the mold velocity.

• The shell is inflated according to a certain rate and eventually comes into contact with the mold, acquiring its shape.

Often, both types of contact are encountered in a given application.

#### 3.3.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

3.3.3.1. Preparation

3.3.3.2. Launching Ansys Fluent

3.3.3.3. Setup Your Simulation

3.3.3.4. General Properties

3.3.3.5. Material Properties

3.3.3.6. Cell Zone Properties

3.3.3.7. Layer Properties

3.3.3.8. Fluid Boundary Condition Properties

3.3.3.9. Contact Boundary Conditions

3.3.3.10. Mesh Deformation Properties

3.3.3.11. Adaptive Mesh Settings

3.3.3.12. Solution

#### 3.3.3.1. Preparation

To prepare for running this tutorial:

1. Prepare a working folder for your simulation.

2. Download the 3d_thermo_blister.zip file .

3. Unzip the 3d_thermo_blister.zip file you have downloaded to your working folder.

The mesh file blister.msh can be found in the unzipped folder.

#### 3.3.3.2. Launching Ansys Fluent

1. Use the Fluent Launcher to start Ansys Fluent.

2. Select Materials Processing in the list of Fluent workspaces.

<!-- page: 563 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p563_654.jpg)

3. Click Start.

#### 3.3.3.3. Setup Your Simulation

Clicking Start in the Fluent Launcher opens the Fluent Materials Processing workspace.

<!-- page: 564 -->

The workspace is a version of Ansys Fluent that utilizes the power of the Ansys Polyflow solver to simulate polymer flows such as extrusion, blow molding, pressing, and so forth.

1. Open a blow molding geometry by reading in a Polyflow mesh file.

a. In the Setup properties, under Read, click the Mesh... button.

You can also use the File menu, and choose Read > Polyflow Mesh....

b. Locate and select the mesh file from your working folder (blister.msh)

c. In this case, the mesh file does not contain any unit information, so you are prompted to provide the units through the Define Mesh Unit dialog. Set the Mesh Length Unit to mm, and close the dialog box.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p564_655.jpg)

**Note:**

The Fluent Materials Processing workspace always performs the setup and the calculations in MKS. If the mesh is provided in other units, then the coordinates are converted to meters prior to the calculation.

2. Set up a blow molding simulation (using the Simulation category of the Setup Ribbon).

Setup → Simulation → Use Template...

This will display the Simulation Template dialog.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p564_656.jpg)

<!-- page: 565 -->

a. Set the Type to Blow Molding / Thermoforming.

b. Keep the Number of Fixed Molds as 0.

c. Set the Number of Moving Molds to 1.

d. Set the Number of Layers to 2.

e. Set the Duration to 0.5 seconds.

**f. Click Apply.**

This will instruct the workspace to set up the appropriate objects and settings based on your selections.

**Note:**

Notice the Outline View's use of status icons. A green check mark indicates the properties of that object are satisfactory. A red 'x' indicates that attention is required for that object.

You can progress down the Outline View (or across the Ribbon) to complete your simulation settings using each object's property pages.

#### 3.3.3.4. General Properties

Click the General node in the Outline View to display general settings for the problem setup. For this tutorial, you can keep the default settings.

<!-- page: 566 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p566_657.jpg)

#### 3.3.3.5. Material Properties

For this tutorial, you will replace the two fluids that were created for you with two special materials imported from an installed material library.

1. Import a new material from the materials library.

Click the Import from library button in the Materials property page. Alternatively, you can right-click on the Materials node, and select Import from library from the context menu.

Materials Import from library

This displays the Library of Materials dialog box.

BlowMolding_HDPE_isothermal_463K

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p566_658.jpg)

a. Select Blow molding for the Family

b. Select BlowMolding_HDPE_isothermal_463K for the Material.

c. Click OK to close the dialog.

<!-- page: 567 -->

The new material will be added to the list of materials in the Outline View.

2. Import another material from the library by repeating the same procedure.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p567_659.jpg)

a. Select Blow molding for the Family

b. Select BlowMolding_PP_isothermal_493K for the Material.

c. Click OK to close the dialog.

The new material will be added to the list of materials in the Outline View.

3. Remove the original fluid materials (fluid-1 and fluid-2).

a. Select fluid-1 in the Outline View, right-click and select Delete from the context menu.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p567_660.jpg)

You will be prompted to make sure you want to remove the material. Click Yes to remove the material.

b. Perform the same operation for fluid-2 to remove it from your setup.

4. Review material properties.

a. Select BlowMolding_HDPE_isothermal_463K under Materials in the Outline View to review material properties of the simulation.

When you select an item in the Outline View, you can see and edit its properties and settings in the separate Properties View window. There are numerous material properties available for your materials using the workspace. Material properties are listed by category and you can expand the properties of the categories you are interested in by clicking the icon to the left of the category.

b. Review the density and the viscosity settings for the first material.

<!-- page: 568 -->

Properties - BlowMolding_HDPE_isothermal_463K

Name

BlowMolding_HDPE_isothermal_463K

Density Law

Density [kg/m^3]

975

Thermal Properties

Elastic Properties

©Viscosity Law

Shear Rate Dependence

Temperature Dependence

Constant

©Constant Law

Viscosity [Pa s]

None

Simplified Viscoelastic Properties

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p568_661.jpg)

5500

Integral Viscoelastic Properties

Differential Viscoelastic Properties

Reinforcement Properties

Foaming Properties

Radiation Properties

Viscosity Law in Porous Medium

Export

Delete

**c. Review the density and the viscosity settings for the second material.**

<!-- page: 569 -->

| Properties - BlowMolding_PP_isothermal_493K |
|---|
| Name BlowMolding_PP_isothermal_493K |
| Density Law |
| 1100 Density [kg/m^3] |

| Viscosity Law |  |
|---|---|
| Shear Rate Dependence | Constant |
| Temperature Dependence |  |
| Constant Law 0 | None |
|  |  |
| Viscosity [Pa s] | 4000 |

Differential Viscoelastic Properties

Reinforcement Properties

Foaming Properties

Radiation Properties

Viscosity Law in Porous Medium

Export

Delete

#### 3.3.3.6. Cell Zone Properties

In this portion of the tutorial, you will assign which cell zone is the fluid which is the moving mold, and prescribe the motion of the mold using an expression.

1. Set the cell zone conditions for the fluid zone.

| Properties - fluid-zone |  |
|---|---|
| Name | fluid-zone |
| Type | Fluid 4 |
| Zones | 1 selected [subdomai...] |
| Fluid Model | Generalized newtonian |
| Matrix Reinforcement |  |
| Activation Inflation Pressure Condition |  |
| 10000 Inflation Pressure [Pa] |  |
| Time Dependency IF(time <= 0.1, 0.0, IF(... |  |
| Delete |  |

<!-- page: 570 -->

a. Select fluid-zone under Cell Zones in the Outline View to review cell zone properties of the simulation.

b. For Zones, select the field to open a selection dialog. In the selection dialog, select subdomain1 and click OK to keep your selections and close the dialog.

c. Set the Inflation Pressure to 10000 Pa.

Click Display to visualize arrows on the fluid zone that demonstrate the orientation of the pressure.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p570_662.jpg)

d. Select expression from the Time Dependency drop-down list, then enter IF(time <= $\texttt { 0 . l , \quad 0 . 0 , \quad 1 F ( t i m e ~ > = ~ 0 . l 1 , \quad 1 . 0 , \quad ( t i m e { - } 0 . l ) / ( 0 . l 1 { - } 0 . l ) ) ) }$ for the time dependency.

2. Set the cell zone conditions for the moving mold zone.

<!-- page: 571 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p571_663.jpg)

a. Select moving-mold under Cell Zones in the Outline View to review cell zone properties of the simulation.

b. For Zones, select the field to open a selection dialog. In the selection dialog, select subdomain2 and click OK to keep your selections and close the dialog.

**c. Check the orientation.**

Click Display to visualize arrows on the moving mold zone that demonstrate the orientation, and to confirm that the arrows are pointing to the mold body.

<!-- page: 572 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p572_664.jpg)

d. Under Translation Velocity, select expression from the Vz drop-down list and enter 0.01 * IF(time <= 0.097, 1.0, IF(time >= 0.103, 0.0, 17.167 - time * 166.67)) for Vz.

#### 3.3.3.7. Layer Properties

Using the blow molding simulation template, this tutorial defined two layers. In the following steps you will further define the various layers of the simulation, each having its own material properties and initial thickness (which can be defined as a constant, or a linear function of X, Y, Z coordinates. Layers can overlap (partly or entirely), but they are not required to do so. Here, each layer is defined on the same fluid-zone. The solver will model the deformation of the polymer sheet that combines (the resistance of) the two layers. The layers are meant to stick together, so the deformation of each layer is identical, since the area stretch can only be computed once.

1. Set conditions for the first layer.

<!-- page: 573 -->

| 回< Properties - layer-of-fluid-1 |  |
|---|---|
| Name | layer-of-fluid-1 |
| Material | 1 selected [BlowMold...] |
| Zones | 1 selected [subdomai...] |
| Option | f(X,Y,Z) |
| Thickness H | A * { 1 + B*x + C*y + D*z} |
| A [m] | 0.0002 |
| B [m^-1] | 0 |
| C [m^-1] | 0 |
| D [m^-1] | 0 |

a. Select layer-of-fluid-1 under Layers in the Outline View to review this layer's settings for the simulation.

b. Select BlowMolding_HDPE_isothermal_463K as the Material.

c. Select subdomain1 as the Zones.

d. Select f(X,Y,Z) under Option.

e. The layer's thickness H is defined by the polynomial: $\mathbb { A } ^ { \star } \left( \mathbb { 1 } + \mathbb { B } ^ { \star } \mathbb { x } + \mathbb { C } ^ { \star } \mathbb { y } + \mathbb { D } ^ { \star } \mathbb { z } \right)$ . All that is required for this tutorial is a value for the first coefficient, A, so enter 0.0002 m.

2. Set conditions for the second layer.

| Properties - layer-of-fluid-2Name layer-of-fluid-2 |  |  |
|---|---|---|
|  |  |  |
| Mater |  | 1 selected [BlowMold...] |
| ZonesOption | 1 selected [subdomai... |  |
| f(X,Y,Z) |  |  |
| Thickness HA [m]B [m^-1]C [m^-1] | A * { 1 + B*x + C*y + D*z } |  |
| 0.0003 |  |  |
| 0 |  |  |
|  |  | 0 |
|  |  |  |
| D [m^-1] | 0 |  |

a. Select layer-of-fluid-2 under Layers in the Outline View to review this layer's settings for the simulation.

b. Select BlowMolding_PP_isothermal_493K as the Material.

<!-- page: 574 -->

c. Select subdomain1 as the Zones.

d. Select f(X,Y,Z) under Option.

e. Enter 0.0003 m for the thickness coefficient A.

#### 3.3.3.8. Fluid Boundary Condition Properties

In the following steps you will set the conditions at each of the boundaries of the simulation.

1. Set conditions for the fixed edges.

| Properties - fixed-edges |  |
|---|---|
| Name | fixed-edges |
| Type | Zero velocity |
| Boundary Zone | 2 selected [boundary...] |

a. Select fixed-edges under Fluid Boundary Conditions in the Outline View to review this boundary condition for the simulation.

b. Select boundary1 and boundary2 as the Boundary Zone.

2. Set two symmetry conditions.

| Properties - symmetry-1 |  |
|---|---|
| Name | symmetry-1 |
| Type | Symmetry 4 |
| Boundary Zone | 1 selected [boundary...] |
| Symmetry Condition |  |
| Plane of Symmetry |  |

a. Select Fluid Boundary Conditions in the Outline View, and click the New... button in its properties window, or right-click in the tree and add a new condition to the tree.

b. Rename the new condition to symmetry-1.

c. Set the Type to Symmetry.

d. Select boundary3 as the Boundary Zone.

e. Select Normal direction along X axis as the Plane of Symmetry.

f. Repeat the process and assign a symmetry boundary called symmetry-2 to boundary4, assigning its plane of symmetry to be Normal direction along Y axis.

<!-- page: 575 -->

| Properties - symmetry-2 |  |
|---|---|
| Name | symmetry-2 |
| Type | Symmetry A |
| Boundary Zone | 1 selected [boundary...] |
| ©Symmetry Condition |  |
| Plane of Symmetry | Normal direction along Y axis |

#### 3.3.3.9. Contact Boundary Conditions

Contact between the fluid film and the solid mold can be accounted for using contact conditions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p575_665.jpg)

1. Under Contact Boundary Conditions, select contact-with-moving-mold to edit the default properties of this contact condition for your simulation.

2. Select subdomain1 for the Fluid Zone of Contact.

3. Select subdomain2 for the Mold Zone of Contact.

#### 3.3.3.10. Mesh Deformation Properties

Here, we'll assign the film cell zone to be a deforming fluid.

| Properties - fluid-deformation |  |
|---|---|
| Name | fluid-deformation |
| Type | Lagrangian |
| Zones | 1 selected [subdomai...] |

<!-- page: 576 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p576_666.jpg)

1. Under Mesh Deformations, select fluid-deformation to edit the default properties of the fluid deformation zone for your simulation.

2. Select subdomain1 for Zones.

#### 3.3.3.11. Adaptive Mesh Settings

In many practical cases, the use of adaptive meshing based on contact, remeshing, or both may be useful to selectively and automatically refine the mesh during the solution. The blow molding simulation template automatically includes adaptive mesh refinement, however, it is not necessary for this tutorial.

Enabled

Select Adaptive Meshing in the Outline View and disable it in the properties window.

#### 3.3.3.12. Solution

Open the Solution branch of the Outline View (or use the Ribbon). Here, you can review problem setup and other solution properties. Most items indicate that current default values are appropriate.

Solution

Q Probes

① Derived Quantities✓

Methods

Calculation Activities✓

Outputs

Monitors

ΘRun Calculation

1. Review the derived quantities.

a. Select Derived Quantities to see available options.

b. Under Extension, leave the Area Stretch Ratio enabled and retain all other default settings.

2. Review your problem setup.

<!-- page: 577 -->

**a. Select Run Calculation to see available options.**

Check your simulation settings to see if a calculation can be performed. If the settings check is successful, click Calculate to begin calculating a solution. Once the solution is complete, click View Listing to see details of the simulation.

Run Calculation

View Listing

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p577_667.jpg)

b. Click Check to review your simulation settings. Fluent will inform you as to whether or not your setup contains any problems and will provide guidance to solve any issues.

**3. Calculate a solution.**

a. Click Calculate to start the calculation.

b. Once the calculations are complete, check the solution's listing in the Transcript tab to confirm it's success. You can confirm that the solution proceeded as expected by looking for the following printed at the bottom of the listing file:

**4. Save the work.**

Your work can be preserved using a "session" file - a Materials Processing workspace-specific case file (*.mprcas) that contains your settings and your results.

File → Write → Session..., entering blister as the name of the session

#### 3.3.4. Results

Review results using the various tools in the Results section of the Outline View or the Ribbon where you can setup contours, vectors, and so on.

1. Improve the view of the geometry using mirror planes.

a. Open the Results tab of the Ribbon and, under Graphics, select Mirror Planes... to open the Mirror Planes dialog.

<!-- page: 578 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p578_668.jpg)

b. In the Mirror Planes dialog, select X and Y and click Close to close the dialog.

2. Display contours of thickness (THICKNESS_1) in the fluid region (subdomain1).

Results → Graphics → Contour → New

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.14%20Thickness%20Contour%20Properties.jpg)

Figure 3.14: Thickness Contour Properties

<!-- page: 579 -->

a. Specify a new Name (Thickness1).

b. For the Field, select THICKNESS_1.

c. For the Surfaces, select the field to open the Surfaces dialog where you can select the relevant boundaries. Select subdomain1 from the list, and click OK to close the dialog.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.15%20Selecting%20Boundaries%20in%20the%20Surfaces%20Dialog.jpg)

Figure 3.15: Selecting Boundaries in the Surfaces Dialog

d. For the contour properties, keep the remaining defaults and click Display to see the thickness contour plot in the Graphics window.

Use the toolbars in the Graphics window to adjust the display so that it is in an isometric orientation, and fits the window.

<!-- page: 580 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p580_671.jpg)

Time = 0.50000

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.16%20Contours%20of%20Thickness%20·THICKNESS_1.jpg)

Figure 3.16: Contours of Thickness (THICKNESS_1)

e. Review an animation of the contour.

**HOO0H Results → Timestep**

i. To reset the timesteps, change the Current animation time step value to 1. Alternatively, you can also move the slider all the way to the left, or click the Jump to Start button ( ).

ii. To start the animation., click the Play button ( ) to start the animation.

iii. To stop the animation., click the Stop button ( ).

<!-- page: 581 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.17%20Contours%20of%20Thickness%20·THICKNESS_1··%20Timestep%20=1.jpg)

Figure 3.17: Contours of Thickness (THICKNESS_1): Timestep =1

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.18%20Contours%20of%20Thickness%20·THICKNESS_1··%20Timestep%20=25.jpg)

Figure 3.18: Contours of Thickness (THICKNESS_1): Timestep =25

<!-- page: 582 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.19%20Contours%20of%20Thickness%20·THICKNESS_1··%20Timestep=50.jpg)

Figure 3.19: Contours of Thickness (THICKNESS_1): Timestep=50

3. Display contours of thickness (THICKNESS_2) in the fluid region (subdomain1).

100 Results → Graphics → Contour → New

Repeat the previous steps to create a new contour over the subdomain1 surface with the Name of Thickness2 with the Field set to THICKNESS_2.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.20%20Contours%20of%20Thickness%20·THICKNESS_2.jpg)

Figure 3.20: Contours of Thickness (THICKNESS_2)

4. Display contours of thickness (THICKNESS_TOT) in the fluid region (subdomain1).

<!-- page: 583 -->

**Results → Graphics → Contour → New**

Repeat the previous steps to create a new contour over the subdomain1 surface with the Name of Thickness with the Field set to THICKNESS_TOT.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.21%20Contours%20of%20Thickness%20·THICKNESS_TOT.jpg)

Figure 3.21: Contours of Thickness (THICKNESS_TOT)

5. Display contours of area stretch (AREA_STRETCH) in the fluid region (subdomain1).

**10H Results → Graphics → Contour → New**

Repeat the previous steps to create a new contour over the subdomain1 surface with the Name of AreaStretch with the Field set to AREA_STRETCH.

<!-- page: 584 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.22%20Contours%20of%20Area%20Stretch%20·AREA_STRETCH.jpg)

Figure 3.22: Contours of Area Stretch (AREA_STRETCH)

#### 3.3.5. Summary

This tutorial introduced the concept of a 3D blow molding problem using the Fluent Materials Processing workspace. You solved the problem using a 3D shell geometry for the mold and the film and made suitable assumptions about the physics of the problem. The mold moved into contact with the film, where a constant pressure was applied to the film. This blew the film into the mold where it assumed the shape of the mold.

### 3.4. Injection Stretch Blow Molding (ISBM)

This tutorial is divided into the following sections:

3.4.1. Introduction

3.4.2. Problem Description

3.4.3. Setup and Solution

3.4.4. Results

3.4.5. Summary

#### 3.4.1. Introduction

This tutorial illustrates the simulation of a 3D injection stretch blow molding (ISBM) process using the Fluent Materials Processing workspace (Fluent Materials Processing Workspace). The workspace will allow you to set up and solve a polymer ISBM problem so you can easily obtain an accurate prediction of the shaped object for a given mold geometry under prescribed operating conditions.

In this tutorial you will learn how to use the Fluent Materials Processing workspace to:

<!-- page: 585 -->

• Easily set up your injection stretch blow molding (ISBM) simulation.

• Calculate a solution.

• Analyze the results, such as generating thickness-based contour plots and running transient animations.

#### 3.4.2. Problem Description

This tutorial covers the injection stretch blow molding (ISBM) process for a 3D bottle. A preform is first set into a mold and stretched by means of a moving rod. Once the rod has reached the desired position (near the bottom of the mold), an internal pressure is applied to the preform to obtain the desired bottle shape. The initial configuration of the model is shown in Figure 3.23: Problem Description (p. 565) and consists of the following three domains:

• preform (displayed in orange)

• mold (displayed in light blue)

• rod (displayed in light blue)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.23%20Problem%20Description.jpg)

Figure 3.23: Problem Description

The dimensions of the domains listed above are as follows:

<!-- page: 586 -->

• Rod diameter = 0.02 m

• Rod height = 0.1 m

• Mold diameter = 0.097 m

• Mold height = 0.3 m

• Preform initial thickness = 0.005 m

The grooves which are visible on the mold suggest that the model does not involve any geometric symmetry.

For this problem, contact release between the preform and the rod is assumed upon application of the shaping pressure. During the tutorial setup, the contact release will be defined using contact boundary conditions and cell zone and fluid boundary conditions will be specified to account for the following:

1. The velocity-driven motion of the rod during a prescribed time interval (until the rod has reached the specified displacement).

2. The applied shaping pressure.

Additionally, the following properties will be specified during the tutorial setup:

• Downward velocity of the rod = 0.246 m/s

This velocity ensures that the rod reaches a position of 0.2 m into the mold within 0.8 s, prior to applying the internal pressure to the preform.

• Preform material density = 1000 kg/m3

• Applied shaping pressure = 106 Pa

The shaping pressure will be defined to apply after 0.86 seconds, once the rod reaches the desired position within the preform.

• Adhesion Force = 10 Pa

This value will be used to express the contact release of the preform from the rod.

• Viscosity = 105 Pa s

#### 3.4.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

3.4.3.1. Preparation

3.4.3.2. Launching Ansys Fluent

3.4.3.3. Setup Your Simulation

3.4.3.4. General Properties

3.4.3.5. Material Properties

<!-- page: 587 -->

3.4.3.6. Cell Zone Properties

3.4.3.7. Layer Properties

3.4.3.8. Boundary Condition Properties

3.4.3.9. Contact Boundary Conditions

3.4.3.10. Mesh Deformation Properties

3.4.3.11. Adaptive Mesh Settings

3.4.3.12. Solution

#### 3.4.3.1. Preparation

To prepare for running this tutorial:

1. Download the ISBM.zip file .

2. Unzip ISBM.zip to your working directory.

3. The file, ISBM.msh can be found in the folder.

#### 3.4.3.2. Launching Ansys Fluent

1. Use the Fluent Launcher to start Ansys Fluent.

2. Select Materials Processing in the list of Fluent workspaces.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p587_680.jpg)

3. Click Start.

#### 3.4.3.3. Setup Your Simulation

Clicking Start in the Fluent Launcher opens the Fluent Materials Processing workspace.

<!-- page: 588 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p588_681.jpg)

The workspace is a version of Ansys Fluent that utilizes the power of the Ansys Polyflow solver to simulate polymer flows such as extrusion, blow molding, pressing, and so forth.

1. Load the provided mesh file.

a. In the Setup properties, under Read, click the Mesh... button.

You can also use the File menu, and choose Read > Polyflow Mesh....

b. Locate and select the mesh file from your working folder (ISBM.msh).

c. Set the Mesh Length Unit to m, and click Accept to close the dialog box.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p588_682.jpg)

2. Set up a blow molding simulation (using the Simulation category of the Setup Ribbon).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p588_683.jpg)

HoO4HH Setup → Simulation → Use Template...

This will display the Simulation Template dialog.

<!-- page: 589 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p589_684.jpg)

a. Set the Type to Blow Molding / Thermoforming.

b. Set the Number of Fixed Molds to 1.

c. Set the Number of Moving Molds to 1.

d. Keep the Number of Layers as 1.

e. Set the Duration to 1.05 seconds.

**f. Click Apply.**

This will instruct the workspace to set up the appropriate objects and settings based on your selections.

**Note:**

Notice the Outline View's use of status icons. A green check mark indicates the properties of that object are satisfactory. A red 'x' indicates that attention is required for that object.

<!-- page: 590 -->

You can progress down the Outline View (or across the Ribbon) to complete your simulation settings using each object's property pages.

#### 3.4.3.4. General Properties

Click the General node in the Outline View to display general settings for the problem setup. For this tutorial, you can keep the default settings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p590_685.jpg)

<!-- page: 591 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p591_686.jpg)

#### 3.4.3.5. Material Properties

1. Edit the density and viscosity settings for the fluid material.

**Setup → Materials → fluid**

Name

Density Law

fluid

Density [kg/m^3]

1000

Thermal Properties

Elastic Properties

Viscosity Law

Shear Rate Dependence

Constant

Temperature Dependence

None

©Constant Law

Viscosity [Pa s]

100000

Simpiitiea Viscoelastic Properties

Integral Viscoelastic Properties

Differential Viscoelastic Properties

Reinforcement Properties

Foaming Properties

Radiation Properties

Viscosity Law in Porous Medium

Export

Delete

a. Expand the Density Law and Viscosity Law categories.

b. In the Density Law category, enter 1000 $\mathsf { k g } / \mathsf { m } ^ { 3 }$ for the Density.

c. In the Viscosity Law category, enter 1e5 Pa s for the Viscosity.

#### 3.4.3.6. Cell Zone Properties

In this portion of the tutorial, you will assign your fluid cell zones.

1. Define the cell zone properties for the fluid-zone.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p591_687.jpg)

Setup → Cell Zones → fluid-zone

<!-- page: 592 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p592_688.jpg)

a. For Zones, select the field to open a selection dialog.

b. In the selection dialog, select preform and click OK to keep the selection and close the dialog.

c. Retain the default selection of Generalized newtonian for Fluid Model .

d. Enter -1e6 Pa for the Inflation Pressure.

e. Click the arrow next to the Time Dependency entry and select Expression from the dropdown list, then enter the following expression for the time dependency:

$$ \begin{aligned} &\texttt{IF}(\texttt{t}\texttt{i}\texttt{m}\texttt{e} <= \texttt{~0}\texttt{.86},\quad \texttt{0}\texttt{.},\quad \texttt{IF}(\texttt{t}\texttt{i}\texttt{m}\texttt{~>} = \texttt{~0}\texttt{.9},\quad \texttt{1}\texttt{.},\quad \texttt{0}\texttt{.}+\texttt{(1}\texttt{..0}\texttt{.)}/\texttt{(0}\texttt{.9}-\texttt{~0}\texttt{.86})\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{~0}\texttt{0}\texttt{~0}\texttt{0}\texttt{~0}\texttt{0}\texttt{~0}\texttt{~0}\texttt{0}\texttt{0}\texttt{~0}\texttt{0}\texttt{0}\texttt{0}\texttt{~0}\texttt \end{aligned} $$

This expression corresponds to a ramp function which increases from 0 to 1 within the time interval of 0.86 to 0.9.

f. Click Display to visualize arrows on the fluid zone.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p592_689.jpg)

The arrows displayed on the fluid-zone show the orientation of the pressure.

<!-- page: 593 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p593_690.jpg)

2. Define the cell zone properties for the fixed-mold.

Setup → Cell Zones → fixed-mold

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p593_691.jpg)

The darts must point to the mold body side

Display

Delete

a. For Zones, select mold.

b. Click Display to visualize arrows on the fixed mold.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p593_692.jpg)

The arrows displayed on the fixed-mold show that the direction is pointing to the mold body side.

3. Define the cell zone properties for the moving-mold.

Setup → Cell Zones → moving-mold

<!-- page: 594 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p594_693.jpg)

©MoldBodySide Information Flip Darts Orientation

©Mold Motion Motion Type

©Translation Velocity Vx [m/s] Vz [m/s]

The darts must point to the mold body side

Translation velocity imposed

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p594_694.jpg)

IF(time <= 0.8, -0.246, IF(time >= 0.85, 0., -0.246+(0.+0.246)/(0.85-0.8)*(time-0.8)))

Display

Delete

a. For Zones, select rod.

b. Click Display to visualize the arrows on the rod (moving-mold).

c. In the Graphics window, rotate the rod to view the arrows from the +Y direction.

<!-- page: 595 -->

Viewport-1

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p595_695.jpg)

The arrows displayed on the moving-mold point away from the rod, they should point to the rod axis.

d. Enable the Flip Darts Orientation option to make the arrows point towards the rod.

Graphics

Viewport-1

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p595_696.jpg)

In the above image, the darts may appear to still be facing away from the rod. However, the darts are pointing towards the rod axis, but are overlapping with the rod geometry due to scaling.

e. Click the arrow next to the Vy entry and select Expression from the drop-down list, then enter the following expression for Vy:

$$ \tt \perp F ( t i m e < = 0 . 8 , \quad - 0 . 2 4 6 , \quad \tt \perp F ( t i m e > = 0 . 8 5 , \quad 0 . , \quad - ) $$

$$ 0.246+(0.+0.246)/(0.85-0.8)\times( \pm \mathrm{time}-0.8 ) $$

<!-- page: 596 -->

This expression corresponds to a ramp function which increases from -0.246 to 0 within the time interval of 0.8 to 0.85.

#### 3.4.3.7. Layer Properties

1. Define the layer-of-fluid properties.

**Setup → Layers → layer-of-fluid**

| Properties - layer-of-fluid |  |
|---|---|
| NameMaterial | layer-of-fluid |
| 1 selected [fluid] |  |
| Zones | 1 selected [preform] |
| Thickness H | A * { 1 + B*x + C*y + D*z } |
| A [m] | 0.005 |
| B [m^-1] | 0 |
| C [m^-1] | 0 |
| D [m^-1] | 0 |
| Display Delete |  |

a. For Zones, select the field to open a selection dialog.

b. In the selection dialog, select preform and click OK to keep the selection and close the dialog.

c. Enter 0.005 m as the thickness for A.

#### 3.4.3.8. Boundary Condition Properties

1. Set the conditions for the fixed-edges boundary.

| < Properties - fixed-edges |  |
|---|---|
| Name | fixed-edges |
| Type | Zero velocity |
| Boundary Zone | 1 selected [preforme...] |

| lay | Delete |
|---|---|

a. Select fixed-edges under Fluid Boundary Conditions in the Outline View to review this boundary condition for the simulation.

b. Select preformedge as the Boundary Zone.

<!-- page: 597 -->

#### 3.4.3.9. Contact Boundary Conditions

Contact between the preform and the solid and moving molds can be accounted for using contact conditions.

1. Define the contact between the preform and the fixed mold.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p597_697.jpg)

©Contact Condition Allow Contact Release Penetration Accuracy [m] Slipping Coefficient [kg/(m^2 s)] Penalty Coefficient [kg/(m^2 s)]

Display

Delete

a. Under Contact Boundary Conditions, select contact-with-fixed-mold to edit the default properties of this contact condition for your simulation.

b. Select preform for the Fluid Zone of Contact.

c. Select mold for the Mold Zone of Contact.

d. Enter 1e-4 m for the Penetration Accuracy.

2. Define the contact between the preform and the moving mold.

<!-- page: 598 -->

| Properties - contact-with-moving-mold |  |
|---|---|
| Name | contact-with-moving-mold |
| Fluid | fluid-zone 4 |
| Fluid Zone of Contact | 1 selected [preform] |
| Mold | moving-mold |
| Mold Zone of Contact | 1 selected [rod] |
| ©Contact Condition |  |
| Allow Contact Release | V |
| Adhesion Force per Unit Area [Pa] | 10 |
| Penetration Accuracy [m] | 0.0001 |
| Slipping Coefficient [kg/(m^2 s)] Penalty Coefficient [kg/(m^2 s)] | 1e+12 |
| 1e+12 |  |
| Display Delete |  |

a. Under Contact Boundary Conditions, select contact-with-moving-mold to edit the default properties of this contact condition for your simulation.

b. Select preform for the Fluid Zone of Contact.

c. Select rod for the Mold Zone of Contact.

d. Enter 1e-4 m for the Penetration Accuracy.

e. Enable the Allow Contact Release option.

f. Enter 10 Pa for Adhesion Force per Unit Area.

#### 3.4.3.10. Mesh Deformation Properties

Here, we will assign the preform cell zone to be a deforming fluid.

| Properties - fluid-deformation |  |
|---|---|
| Name Type Zones | fluid-deformation |
| Lagrangian A |  |
| 1 selected [preform] |  |
|  |  |
|  |  |
| Display Delete |  |

1. Under Mesh Deformations, select fluid-deformation to edit the default properties of the fluid deformation zone for your simulation.

<!-- page: 599 -->

2. Retain the selection of Lagrangian as the deformation Type.

3. Select preform for Zones.

#### 3.4.3.11. Adaptive Mesh Settings

Define the conditions and settings for adaptive meshing that will be used to refine the mesh during the solution.

1. Define the adaptive meshing condition (condition-1).

**Setup → Adaptive Meshing → Conditions → condition-1**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p599_698.jpg)

a. Select preform for Zones.

b. Select mold for Mold Surfaces of Contact.

c. Retain the selection of angle and curvature for Method.

d. Enter 0.005 m for Minimum Size.

e. Enter 0.2 m for Maximum Size.

f. Enter 0.001 m for Tolerance.

g. Enter 0.02 m for Critical Distance.

2. Edit the adaptive meshing properties.

Setup → Adaptive Meshing

<!-- page: 600 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p600_699.jpg)

a. Enter 5 for the Number of Steps.

#### 3.4.3.12. Solution

Open the Solution branch of the Outline View (or use the Ribbon). Here, you can review problem setup and other solution properties. Most items indicate that current default values are appropriate.

Solution

Q Probes

① Derived Quantities✓

Methods V

Calculation Activities✓

Outputs

Monitors

ΘRun Calculation

**1. Edit the Derived Quantities.**

Solution → Derived Quantities

<!-- page: 601 -->

**Properties - Derived Quantities**

**Extension**

Area Stretch Ratio

Track Vectors

Initial Orientations

2 selected [initiall...]

**Reference Point P**

Px [m]

Py [m]

0

0

Pz [m]

**Reference Direction D**

Dir-x

Dir-y

0

1

Dir-z

0

**©Self-Contact**

Enable

Action if Self-Contact Detected

Warning

a. Under Extension, enable the Track Vectors option to expose the additional options.

b. For Initial Orientation, select initially parallel to D and initially perpendicular to D.

c. Retain the entry of 0 m for reference points Px, Py, and Pz.

d. Enter 0 for reference direction Dir-x.

e. Enter 1 for reference direction Dir-y.

f. Enter 0 for reference direction Dir-z.

g. Enable Self-Contact and retain the selection of Warning for Action if Self-Contact Detected

2. Edit the Calculation Activities.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p601_700.jpg)

Solution → Calculation Activities

<!-- page: 602 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p602_701.jpg)

a. Select Calculation Activities to see available options.

b. From the Convergence Criterion drop-down list, select User specified.

c. Enter 0.0001 for the Convergence Tolerance.

d. Enter 1e-4 seconds for the Initial Time Step.

e. Enter 1e-6 seconds for the Minimum Time Step.

f. Enter 1e-2 seconds for the Maximum Time Step.

g. Enter 0.001 for the Tolerance.

3. Review your problem setup.

Solution → Run Calculation

<!-- page: 603 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p603_702.jpg)

Check your simulation settings to see if a calculation can be performed. If the settings check is successful, click Calculate to begin calculating a solution. Once the solution is complete, click View Listing to see details of the simulation.

Run Calculation

a. Click Check to review your simulation settings. Fluent will inform you as to whether or not your setup contains any problems and will provide guidance to solve any issues.

4. Calculate a solution.

a. Click Calculate to start the calculation.

b. Click the Plots tab to view the plot of the convergence monitors.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p603_703.jpg)

c. Once the calculations are complete, check the solution's listing in the Transcript tab to confirm it's success. You can confirm that the solution proceeded as expected by looking for the following printed at the bottom of the listing file:

The computation succeeded.

<!-- page: 604 -->

**5. Save the work.**

Your work can be preserved using a "session" file - a Materials Processing workspace-specific case file (*.mprcas) that contains your settings and your results.

File → Write → Session..., entering ISBM as the name of the session

#### 3.4.4. Results

Review results using the various tools in the Results section of the Outline View or the Ribbon where you can setup contours, vectors, and so on.

1. Display contours of thickness (THICKNESS) for the preform surface.

Results → Graphics → Contour → New

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.24%20Thickness%20Contour%20Properties.jpg)

Figure 3.24: Thickness Contour Properties

a. Specify a new Name (Thickness).

b. For the Field, select THICKNESS.

c. For the Surfaces, select the field to open the Surfaces dialog where you can select the relevant boundaries. Select preform from the list, and click OK to close the dialog.

<!-- page: 605 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.25%20Selecting%20Boundaries%20in%20the%20Surfaces%20Dialog.jpg)

Figure 3.25: Selecting Boundaries in the Surfaces Dialog

d. For the contour properties, keep the remaining defaults and click Display to see the thickness contour plot in the graphics window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.26%20Contours%20of%20Thickness%20·THICKNESS.jpg)

Figure 3.26: Contours of Thickness (THICKNESS)

<!-- page: 606 -->

2. Review an animation of the contour of THICKNESS.

**Results → Timestep**

i. To reset the timesteps, change the Current animation time step value to 0. Alternatively, you can also move the slider all the way to the left, or click the Jump to Start button ( ).

ii. To start the animation, click the Play button ( ).

iii. To stop the animation, click the Stop button ( ).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.27%20Contours%20of%20Thickness%20·THICKNESS··%20Timestep%20=0.jpg)

Figure 3.27: Contours of Thickness (THICKNESS): Timestep =0

<!-- page: 607 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.28%20Contours%20of%20Thickness%20·THICKNESS··%20Timestep%20=208.jpg)

Figure 3.28: Contours of Thickness (THICKNESS): Timestep =208

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.29%20Contours%20of%20Thickness%20·THICKNESS··%20Timestep=417.jpg)

Figure 3.29: Contours of Thickness (THICKNESS): Timestep=417

<!-- page: 608 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.30%20Contours%20of%20Thickness%20·THICKNESS··%20Timestep=625.jpg)

Figure 3.30: Contours of Thickness (THICKNESS): Timestep=625

3. Display contours of area stretch (AREA_STRETCH) for the preform surface.

Results → Graphics → Contour → New...

Repeat the previous steps to create a new contour over the preform surface with the Name of AreaStretch with the Field set to AREA_STRETCH.

<!-- page: 609 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.31%20Contours%20of%20Area%20Stretch%20·AREA_STRETCH.jpg)

Figure 3.31: Contours of Area Stretch (AREA_STRETCH)

Repeat the previous steps to review an animation of the contour.

4. Display contours of self-contact (SELF_CONTACT) for the preform surface.

Results → Graphics → Contour → New...

Repeat the previous steps to create a new contour over the preform surface with the Name of Self-contact with the Field set to SELF_CONTACT.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.32%20Contours%20of%20Self-contact%20·SELF_CONTACT.jpg)

Figure 3.32: Contours of Self-contact (SELF_CONTACT)

<!-- page: 610 -->

Repeat the previous steps to review an animation of the contour.

#### 3.4.5. Summary

This tutorial introduced the concept of a 3D injection stretch blow molding problem using the Fluent Materials Processing workspace. You solved the problem using a 3D geometry for the mold, the preform, and the moving rod and made suitable assumptions about the physics of the problem. The preform was lowered into a 3D mold using a moving rod, then an internal pressure was applied to obtain the desired bottle shape.

### 3.5. Glass Pressing

This tutorial is divided into the following sections:

3.5.1. Introduction

3.5.2. Problem Description

3.5.3. Setup and Solution

3.5.4. Results

3.5.5. Summary

#### 3.5.1. Introduction

This tutorial illustrates the simulation of a glass pressing process using the Fluent Materials Processing workspace (Fluent Materials Processing Workspace). The workspace will allow you to set up and solve a glass pressing problem so you can easily obtain an accurate prediction of the shaped glass object for a given mold geometry under prescribed operating conditions.

In this tutorial you will learn how to use the Fluent Materials Processing workspace to:

• Easily set up your pressing simulation.

• Calculate a solution.

• Analyze the results, such as generating contour plots and running transient animations.

#### 3.5.2. Problem Description

In this tutorial, we simulate a simple isothermal glass pressing process. In particular, deformations undergone by the fluid as well as contact evolution are investigated. Due to the large deformations involved in the pressing process, adaptive remeshing will also be applied for the fluid zone.

The number of steps between each mesh adaption will be set to 5. This value is chosen to allow the time step adaption algorithm to reduce or increase the time step according to the accuracy of the transient scheme.

Figure 3.33: Problem Description (p. 591) shows a sketch of the geometry in the initial configuration, before pressing the fluid. A gob of material is placed onto a mold and at a specified time, the plunger moves downwards and presses the fluid volume. Due to the symmetry of the molds and the fluid gob, only a quarter of the geometry is modelled.

<!-- page: 611 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.33%20Problem%20Description.jpg)

Figure 3.33: Problem Description

From a geometrical point of view, the mesh within three volumes is made of tetrahedra. In the initial configuration, the plunger is at rest and has a mass of 100 kg. At the start of the process, a constant downward force of 10 N is applied. As the process progresses, the downward velocity of the plunger varies to maintain the applied force against the viscous forces of the fluid, which resist deformation. Additionally, the plunger has a maximum displacement of 0.027 m.

The fluid has a constant viscosity of 500 Pa s and density of $2500\ kg/m ^3.$ It is assumed that the fluid material sticks on walls while establishing contact with the plunger and the fixed mold. The contact condition between the fluid and both the plunger and fixed mold will be defined with a penetration accuracy of 1e-4 m.

#### 3.5.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

3.5.3.1. Preparation

3.5.3.2. Launching Ansys Fluent

3.5.3.3. Setup Your Simulation

3.5.3.4. General Properties

3.5.3.5. Material Properties

3.5.3.6. Cell Zone Properties

3.5.3.7. Boundary Condition Properties

3.5.3.8. Contact Boundary Conditions

3.5.3.9. Mesh Deformation Properties

3.5.3.10. Adaptive Mesh Settings

3.5.3.11. Solution

<!-- page: 612 -->

#### 3.5.3.1. Preparation

To prepare for running this tutorial:

1. Download the glass_pressing.zip file .

2. Unzip glass_pressing.zip to your working directory.

3. The file, glass_pressing.msh can be found in the folder.

#### 3.5.3.2. Launching Ansys Fluent

1. Use the Fluent Launcher to start Ansys Fluent.

2. Select Materials Processing in the list of Fluent workspaces.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p612_714.jpg)

3. Click Start.

#### 3.5.3.3. Setup Your Simulation

Clicking Start in the Fluent Launcher opens the Fluent Materials Processing workspace.

<!-- page: 613 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p613_715.jpg)

The workspace is a version of Ansys Fluent that utilizes the power of the Ansys Polyflow solver to simulate flows of complex rheology fluids and covers processes such as extrusion, blow molding, pressing, and so forth.

1. Load the provided mesh file.

a. In the Setup properties, under Read, click the Mesh... button.

You can also use the File menu, and choose Read > Polyflow Mesh....

b. Locate and select the mesh file from your working folder (glass_pressing.msh).

c. Set the Mesh Length Unit to cm, and click Accept to close the dialog box.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p613_716.jpg)

2. Set up a pressing simulation (using the Simulation category of the Setup Ribbon).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p613_717.jpg)

Setup → Simulation → Use Template...

This will display the Simulation Template dialog.

<!-- page: 614 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p614_718.jpg)

a. Set the Type to Pressing.

b. Set the Number of Fixed Molds to 1.

c. Set the Number of Moving Molds to 1.

**d. Click Apply.**

This will instruct the workspace to set up the appropriate objects and settings based on your selections.

**Note:**

Notice the Outline View's use of status icons. A green check mark indicates the properties of that object are satisfactory. A red 'x' indicates that attention is required for that object.

<!-- page: 615 -->

You can progress down the Outline View (or across the Ribbon) to complete your simulation settings using each object's property pages.

#### 3.5.3.4. General Properties

Click the General node in the Outline View to display general settings for the problem setup. For this tutorial, you can keep the default settings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p615_719.jpg)

<!-- page: 616 -->

#### 3.5.3.5. Material Properties

1. Edit the density and viscosity settings for the fluid material.

**Setup → Materials → fluid**

| Properties - glass |  |  |
|---|---|---|
| Name | glass |  |
| ©Density Law |  |  |
| Density [kg/m^3] | 2500 |  |

Thermal Properties

Elastic Properties

| ©Viscosity Law |  |
|---|---|
| Shear Rate Dependence | Constant |
| Temperature Dependence | None |
| ©Constant Law |  |
|  |  |
| Viscosity [Pa s] | 500 |

Simplified Viscoelastic Properties

Integral Viscoelastic Properties

Differential Viscoelastic Properties

Reinforcement Properties

Foaming Properties

Radiation Properties

Viscosity Law in Porous Medium

Export

Delete

a. Enter glass for the Name.

b. Expand the Density Law and Viscosity Law categories.

c. In the Density Law category, enter 2500 $\mathsf { k g } / \mathsf { m } ^ { 3 }$ for the Density.

d. In the Viscosity Law category, enter 500 Pa s for the Viscosity.

#### 3.5.3.6. Cell Zone Properties

1. Define the cell zone properties for the fluid-zone.

Setup → Cell Zones → fluid-zone

<!-- page: 617 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p617_720.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p617_721.jpg)

a. For Zones, select the field to open a selection dialog.

b. In the selection dialog, select glass and click OK to keep the selection and close the dialog.

c. Retain the default selection of Generalized newtonian for Fluid Model .

2. Define the cell zone properties for the fixed-mold.

Setup → Cell Zones → fixed-mold

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p617_722.jpg)

Display

Delete

a. For Zones, select the field to open a selection dialog.

b. In the selection dialog, select mold and click OK to keep the selection and close the dialog.

3. Define the cell zone properties for the moving-mold.

Setup → Cell Zones → moving-mold

<!-- page: 618 -->

©Mold Motion Motion Type Mass of the Mold [kg] Limit Mold Displacement Maximum Displacement [m]

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p618_723.jpg)

Initial Velocity Vx [m/s] Vy [m/s] Vz [m/s]

Translation Force Fx [N] Fy [N] Fz [N]

Display

Delete

a. For Zones, select the field to open a selection dialog.

b. In the selection dialog, select plunger and click OK to keep the selection and close the dialog.

c. From the Motion Type drop-down list, select Translation force imposed.

d. Enter 100 kg for Mass of the Mold.

e. Enable the Limit Mold Displacement option.

f. Enter 0.027 m for Maximum Displacement.

g. Enter -10 N for Fy.

#### 3.5.3.7. Boundary Condition Properties

1. Set the conditions for the free-surface boundary.

<!-- page: 619 -->

| Properties - free-surface |  |
|---|---|
| free-surface Name |  |
| Type Free surface |  |
| Boundary Zone 1 selected [freesurf...] |  |
| ©Free Surface Condition |  |
| 0 selected [] Fixed Part Gauge Pressure [Pa] |  |
| 0 |  |
|  |  |

a. Select free-surface under Fluid Boundary Conditions in the Outline View to review this boundary condition for the simulation.

b. Select freesurface as the Boundary Zone.

2. Click Fluid Boundary Conditions in the Outline View, then click New... in the properties window.

| < Properties - Symmetry-1 |  |
|---|---|
| Symmetry-1 Name |  |
| Type Symmetry Boundary Zone |  |
| 1 selected [symmetry...] |  |
|  |  |
|  |  |
| Display Delete |  |

a. Enter Symmetry-1 for Name.

b. From the Type drop-down list, select Symmetry.

c. Select symmetry1 as the Boundary Zone.

3. Click Fluid Boundary Conditions in the outline view, then click New... in the properties window.

| < Properties - Symmetry-2 |  |  |
|---|---|---|
| Name |  | Symmetry-2 |
| Type |  | Symmetry |
| Boundary Zone |  | 1 selected [symmetry...] |
|  |  |  |
| Display | Delete |  |
|  |  |  |

<!-- page: 620 -->

a. Enter Symmetry-2 for Name.

b. From the Type drop-down list, select Symmetry.

c. Select symmetry2 as the Boundary Zone.

#### 3.5.3.8. Contact Boundary Conditions

Contact between the glass and the solid and moving molds can be accounted for using contact conditions.

1. Define the contact between the fluid zone and the fixed mold.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p620_724.jpg)

Delete

a. Under Contact Boundary Conditions, select contact-with-fixed-mold to edit the default properties of this contact condition for your simulation.

b. Select freesurface for the Fluid Zone of Contact.

c. Select moldcontact for the Mold Zone of Contact.

d. Enter 1e-4 m for the Penetration Accuracy.

2. Define the contact between the fluid zone and the moving mold.

<!-- page: 621 -->

| contact-with-moving-mold |
|---|
| fluid-zone |
| 1 selected [freesurf...] |
| moving-mold |
| 1 selected [plungerc...] |

©Contact Condition Allow Contact Release Penetration Accuracy [m] Slipping Coefficient [kg/(m^2 s)] Penalty Coefficient [kg/(m^2 s)]

Display

Delete

a. Under Contact Boundary Conditions, select contact-with-moving-mold to edit the default properties of this contact condition for your simulation.

b. Select freesurface for the Fluid Zone of Contact.

c. Select plungercontact for the Mold Zone of Contact.

d. Enter 1e-4 m for the Penetration Accuracy.

#### 3.5.3.9. Mesh Deformation Properties

Here, we will assign the glass to be a deforming fluid.

| Properties - fluid-deformation < |  |
|---|---|
| Name | fluid-deformation |
| Lagrangian 4 |  |
| Type |  |
| Zones | 1 selected [glass] |

Delete

Display

1. Under Mesh Deformations, select fluid-deformation to edit the default properties of the fluid deformation zone for your simulation.

2. Retain the selection of Lagrangian as the deformation Type.

3. Select glass for Zones.

<!-- page: 622 -->

#### 3.5.3.10. Adaptive Mesh Settings

Define the conditions and settings for adaptive meshing that will be used to refine the mesh during the solution.

1. Define the adaptive meshing condition (condition-1).

**Setup → Adaptive Meshing → Conditions → condition-1**

| Properties - condition-1 <condition-11 selected [glass] |  |
|---|---|
|  |  |
|  |  |
| Condition on Mesh Quality | V |
| Enabled |  |
| Quality | 0.8 |
| Size [m] | 0.002 |
| Condition on Contact | V |
| Enabled |  |
| Mold Surfaces of Contact | 2 selected [moldcont...] |
| Method | distance 4 |
| Minimum Size [m] | 0.001 |
| Minimum Distance [m]Maximum Size [m]Maximum Distance [m] |  |
|  |  |
|  |  |
| DisplayDelete |  |

a. Select glass for Zones.

b. Select moldcontact and plungercontact for Mold Surfaces of Contact.

c. Select distance from the Method drop-down list.

d. Enter 0.001 m for Minimum Size.

e. Enter 0.001 m for Minimum Distance.

f. Enter 0.002 m for Maximum Size.

g. Enter 0.002 m for Maximum Distance.

2. Edit the adaptive meshing properties.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p622_725.jpg)

Setup → Adaptive Meshing

<!-- page: 623 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p623_726.jpg)

a. Enter 5 for the Number of Steps.

#### 3.5.3.11. Solution

Open the Solution branch of the Outline View (or use the Ribbon). Here, you can review problem setup and other solution properties. Most items indicate that current default values are appropriate.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p623_727.jpg)

**1. Edit the Calculation Activities.**

**Solution → Calculation Activities**

<!-- page: 624 -->

a. From the Convergence Criterion drop-down list, select User specified. b. Enter 0.0001 for the Convergence Tolerance.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p624_728.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p624_729.jpg)

2. Review your problem setup.

Solution → Run Calculation

<!-- page: 625 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p625_730.jpg)

Check your simulation settings to see if a calculation can be performed. If the settings check is successful, click Calculate to begin calculating a solution. Once the solution is complete, click View Listing to see details of the simulation.

a. Click Check to review your simulation settings. Fluent will inform you as to whether or not your setup contains any problems and will provide guidance to solve any issues.

3. Calculate a solution.

a. Click Calculate to start the calculation.

b. Click the Plots tab to view the plot of the convergence monitors.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p625_731.jpg)

<!-- page: 626 -->

c. Once the calculations are complete, check the solution's listing in the Transcript tab to confirm it's success. You can confirm that the solution proceeded as expected by looking for the following printed at the bottom of the listing file:

4. Save the work.

Your work can be preserved using a "session" file - a Materials Processing workspace-specific case file (*.mprcas) that contains your settings and your results.

File → Write → Session..., entering glass_pressing as the name of the session

#### 3.5.4. Results

Review results using the various tools in the Results section of the Outline View or the Ribbon where you can setup contours, vectors, and so on.

1. Display contours of contact time (CONTACT_TIME_2) for the freesurface, symmetry1, and symmetry2 surfaces.

The CONTACT_TIME_2 field corresponds with the length of time that the plunger is in contact with the fluid.

Results → Graphics → Contour → New

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.34%20Contact%20Time%20Contour%20Properties.jpg)

Figure 3.34: Contact Time Contour Properties

a. Specify a new Name (contact-time-2).

<!-- page: 627 -->

b. For the Field, select CONTACT_TIME_2.

c. For the Surfaces, select the field to open the Surfaces dialog where you can select the relevant boundaries. Select freesurface, symmetry1, and symmetry2 from the list, and click OK to close the dialog.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.35%20Selecting%20Boundaries%20in%20the%20Surfaces%20Dialog.jpg)

Figure 3.35: Selecting Boundaries in the Surfaces Dialog

d. For the contour properties, keep the remaining defaults and click Display to see the thickness contour plot in the graphics window.

<!-- page: 628 -->

Figure 3.36: Contours of Contact Time (CONTACT_TIME_2)

Time = 1.00000

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.36%20Contours%20of%20Contact%20Time%20·CONTACT_TIME_2.jpg)

Figure 3.36: Contours of Contact Time (CONTACT_TIME_2)

2. Review an animation of the contour of CONTACT_TIME_2.

Results → Timestep

i. To reset the timesteps, change the Current animation time step value to 1. Alternatively, you can also move the slider all the way to the left, or click the Jump to Start button ( ).

ii. To start the animation, click the Play button ( ) to start the animation.

iii. To stop the animation, click the Stop button ( ).

<!-- page: 629 -->

Figure 3.37: Contours of Contact Time (CONTACT_TIME_2): Timestep =1

Time = 0.01000

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.38%20Contours%20of%20Contact%20Time%20·CONTACT_TIME_2··%20Timestep%20=4.jpg)

Figure 3.38: Contours of Contact Time (CONTACT_TIME_2): Timestep =42

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.37%20Contours%20of%20Contact%20Time%20·CONTACT_TIME_2··%20Timestep%20=1.jpg)

Figure 3.37: Contours of Contact Time (CONTACT_TIME_2): Timestep =1

<!-- page: 630 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.39%20Contours%20of%20Contact%20Time%20·CONTACT_TIME_2··%20Timestep=84.jpg)

Figure 3.39: Contours of Contact Time (CONTACT_TIME_2): Timestep=84

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.40%20Contours%20of%20Contact%20Time%20·CONTACT_TIME_2··%20Timestep=12.jpg)

Figure 3.40: Contours of Contact Time (CONTACT_TIME_2): Timestep=126

3. Display contours of initial coordinate y (COORDINI[Y]).

4H94 Results → Graphics → Contour → New

Repeat the previous steps to create a new contour over the freesurface, symmetry1, and symmetry2 surfaces with the Name of initial-coordinate-y and the Field set to COORDINI[Y].

<!-- page: 631 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.41%20Contours%20of%20Initial%20Coordinate%20Y%20·COORDINI·Y.jpg)

Figure 3.41: Contours of Initial Coordinate Y (COORDINI[Y])

Repeat the previous steps to review an animation of the contour.

4. Display contours of initial coordinate x (COORDINI[X]).

H0 Results → Graphics → Contour → New

Repeat the previous steps to create a new contour over the freesurface, symmetry1, and symmetry2 surfaces, with Name of initial-coordinate-x, Field set to COORDINI[X], and the Use Global Range option disabled.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.42%20Contours%20of%20Initial%20Coordinate%20X%20·COORDINI·X.jpg)

Figure 3.42: Contours of Initial Coordinate X (COORDINI[X])

<!-- page: 632 -->

Repeat the previous steps to review an animation of the contour.

#### 3.5.5. Summary

This tutorial introduced the concept of a 3D pressing problem using the Fluent Materials Processing workspace. You solved the problem using a 3D geometry for the fixed mold and the plunger and made suitable assumptions about the physics of the problem. The plunger moves downward and presses the fluid against a fixed 3D mold to obtain the desired shape.

### 3.6. 3D Inverse Extrusion

This tutorial is divided into the following sections:

3.6.1. Introduction

3.6.2. Problem Description

3.6.3. Setup and Solution

3.6.4. Results

3.6.5. Summary

#### 3.6.1. Introduction

This tutorial illustrates the simulation of an extrusion process with adaption of a die geometry to obtain the desired extrudate shape, using the Fluent Materials Processing workspace (Fluent Materials Processing Workspace).

In this tutorial you will learn how to use the Fluent Materials Processing workspace to:

• Easily set up your inverse extrusion simulation.

• Calculate a solution.

• Analyze the results.

#### 3.6.2. Problem Description

This tutorial covers the simulation of a non-isothermal extrusion process to predict the shape of a die for a given extrudate shape. The initial configuration of the die and extrudate geometry is shown in Figure 3.43: Problem Description (p. 613), which consists of four distinct cell zones:

**• extrudate**

Cell zone for the extrudate geometry.

**• constant**

Cell zone for the constant portion of the die.

**• adaptive**

Cell zone for the adaptive portion of the die.

<!-- page: 633 -->

**• fixed**

Cell zone for the fixed portion of the die.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.43%20Problem%20Description.jpg)

Figure 3.43: Problem Description

The extrudate cell zone contains the following boundaries:

• extrudate-exit (Type = Extrudate exit). See Figure 3.44: Boundaries (p. 614).

• free-surface (Type = Free surface). See Figure 3.44: Boundaries (p. 614).

The free-surface will be fixed to the wall-constant boundary (shown in Figure 3.45: Constant, Adaptive, and Fixed Walls (p. 615)) by means of a Free Surface Condition.

• guide (Type = Wall). See Figure 3.46: Extrudate Guide (p. 615).

• symmetry-extrudate (Type = Symmetry). See Figure 3.47: Symmetries (p. 616).

The constant cell zone contains the following boundaries:

• wall-constant (Type = Wall). See Figure 3.45: Constant, Adaptive, and Fixed Walls (p. 615).

• symmetry-constant (Type = Symmetry). See Figure 3.47: Symmetries (p. 616).

The adaptive cell zone contains the following boundaries:

• wall-adaptive (Type = Wall). See Figure 3.45: Constant, Adaptive, and Fixed Walls (p. 615).

• symmetry-adaptive (Type = Symmetry). See Figure 3.47: Symmetries (p. 616).

The fixed cell zone contains the following boundaries:

<!-- page: 634 -->

• wall-fixed (Type = Wall). See Figure 3.45: Constant, Adaptive, and Fixed Walls (p. 615).

• symmetry-fixed (Type = Symmetry). See Figure 3.47: Symmetries (p. 616).

• inlet (Type = Inflow). See Figure 3.44: Boundaries (p. 614).

The figures below show the relevant boundaries for the extrudate, constant, adaptive, and fixed cell zones.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.44%20Boundaries%20·p.%20614·%20shows%20the%20free-surface%20displayed%20i.jpg)

Figure 3.44: Boundaries (p. 614) shows the free-surface displayed in pink and the extrudate-exit and inlet displayed with red arrows and blue arrows, respectively. Note that walls (displayed in gray) consists of the wall-constant, wall-adaptive, and wall-fixed boundaries.

<!-- page: 635 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.45%20Constant,%20Adaptive,%20and%20Fixed%20Walls%20·p.%20615·%20shows%20bou.jpg)

Figure 3.45: Constant, Adaptive, and Fixed Walls (p. 615) shows boundaries wall-constant, wall-adaptive, and wall-fixed.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.46%20Extrudate%20Guide%20·p.%20615·%20shows%20the%20guide%20within%20the%20ex.jpg)

Figure 3.46: Extrudate Guide (p. 615) shows the guide within the extrudate cell zone.

<!-- page: 636 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.47%20Symmetries%20·p.%20616·%20shows%20the%20boundaries%20that%20support.jpg)

Figure 3.47: Symmetries (p. 616) shows the boundaries that support a symmetry condition: symmetryextrudate, symmetry-constant, symmetry-adaptive, and symmetry-fixed.

Convergence can be difficult to achieve when computing inverse extrusion problems, especially for non-isothermal cases. However, the Fluent Materials Processing workspace is equipped with convergence strategies for handling such difficulties. The appropriate convergence strategies are activated automatically by the wizard, used in this tutorial.

#### 3.6.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

3.6.3.1. Preparation

3.6.3.2. Launching Ansys Fluent

3.6.3.3. Setup Your Simulation

3.6.3.4. General Properties

3.6.3.5. Boundary Condition Properties

3.6.3.6. Solution

#### 3.6.3.1. Preparation

To prepare for running this tutorial:

1. Prepare a working folder for your simulation.

2. Download the inverse_extrusion.zip file .

3. Unzip the inverse_extrusion.zip file you have downloaded to your working folder.

4. The polyflow mesh file invext.poly can be found in the unzipped folder.

#### 3.6.3.2. Launching Ansys Fluent

1. Use the Fluent Launcher to start Ansys Fluent.

2. Select Materials Processing in the list of Fluent workspaces.

<!-- page: 637 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p637_746.jpg)

**3. Click Start.**

#### 3.6.3.3. Setup Your Simulation

Clicking Start in the Fluent Launcher opens the Fluent Materials Processing workspace.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p637_747.jpg)

The workspace is a version of Ansys Fluent that utilizes the power of the Ansys Polyflow solver to simulate polymer flows such as extrusion, blow molding, pressing, and so forth.

1. Open an extrusion geometry by reading in a Polyflow mesh file.

<!-- page: 638 -->

a. In the Setup properties, under Read, click the Mesh... button.

You can also use the File menu, and choose Read > Polyflow Mesh....

b. Locate and select the polyflow mesh file from your working folder (invext.poly).

2. Use the wizard to set up an inverse extrusion simulation (using the Simulation category of the Setup Ribbon).

Setup → Simulation → Use Wizard...

This will display the Wizard dialog.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p638_748.jpg)

a. Set the Type to Simple inverse extrusion.

b. For Fluid Material select Extrusion_PS_thermal_453K.

c. Enter 0.085 kg/s for the Mass Flow Rate.

d. For Die Type select Fixed/Adaptive/Constant Sections.

e. Enable the Thermal option.

f. Enter 423 K and 373 K for the Inlet Temperature and Wall Temperature, respectively.

g. Click Apply.

This will instruct the workspace to set up the appropriate objects and settings based on your selections.

**Note:**

Notice the Outline View's use of status icons. A green check mark indicates the properties of that object are satisfactory. A red 'x' indicates that attention is required for that object.

<!-- page: 639 -->

You can progress down the Outline View (or across the Ribbon) to complete your simulation settings using each object's property pages.

#### 3.6.3.4. General Properties

Click the General node in the Outline View to display general settings for the problem setup.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p639_749.jpg)

1. Select General in the Outline View to review general properties of the simulation.

<!-- page: 640 -->

2. Review the settings in the properties page.

#### 3.6.3.5. Boundary Condition Properties

In the following steps you will set the conditions at each of the boundaries of the simulation.

1. Set the free surface conditions.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p640_750.jpg)

a. Select free-surface under Fluid Boundary Conditions in the Outline View to review free surface boundary conditions for the simulation.

b. Select Convection for the thermal condition Option.

c. Enter $5 \mathsf{W} / (\mathsf{m}^2 \mathsf{K})$ for the Heat Transfer Coefficient.

d. Enter 303 K for the Convection Temperature.

2. Set the wall conditions.

<!-- page: 641 -->

| Properties - wall |  |
|---|---|
| Name | wall |
| Type | Wall 4 |
| 3 selected [wall-ada...] |  |
| Boundary Zone |  |

Wall Condition Slip Specification Slip Model Friction Coefficient [kg/(m^2 s)] Temperature Dependence Pressure Dependence Wall Velocity

©Thermal Condition Option Heat Transfer Coefficient [W/(m^2 K)] Convection Temperature [K]

373

Display

Delete

a. Select wall under Fluid Boundary Conditions in the Outline View to review wall boundary conditions for the simulation.

b. Select Partial Slip for Slip Specification as the Boundary Zone.

c. Enter $7 \mathrm { e } 6 ~ \mathrm { k g } / ( \mathrm { m } ^ { 2 } \mathrm { s } )$ for the Friction Coefficient.

d. Select Convection for the thermal condition Option.

e. Enter $1 5 \mathrm { W / ( m ^ { 2 } K ) }$ for the Heat Transfer Coefficient.

f. Enter 373 K for the Convection Temperature.

3. Create the boundary condition for the guide.

<!-- page: 642 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p642_751.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p642_752.jpg)

a. Select Fluid Boundary Conditions in the Outline View, and click the New... button in the properties window, or right-click in the tree and add a new condition to the tree.

b. Rename the new condition to guide.

c. Set the Type to Wall.

d. Select guide as the Boundary Zone.

e. Select Free slip for Slip Specification.

f. Select Convection for the thermal condition Option.

g. Enter $10\ W/(m^{2}K)$ for the Heat Transfer Coefficient.

h. Enter 323 K for the Convection Temperature.

#### 3.6.3.6. Solution

Open the Solution branch of the Outline View (or use the Ribbon). Here, you can review problem setup and other solution properties. Most items indicate that current default values are appropriate.

Solution

Temperature Initializations

t=0 temperature-in-fluid-zone

Q Probes

① Derived Quantities✓

Methods

Calculation Activities

Outputs

Monitors

Run Calculation

1. Review your problem setup.

a. Select Run Calculation to see available options.

<!-- page: 643 -->

Check your simulation settings to see if a calculation can be performed. If the settings check is successful, click Calculate to begin calculating a solution. Once the solution is complete, click View Listing to see details of the simulation.

Run Calculation

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p643_753.jpg)

b. Click Check to review your simulation settings. The workspace will inform you as to whether or not your setup contains any problems and will provide guidance to solve any issues.

2. Calculate a solution.

a. Click Calculate to start the calculation.

b. Click the Plots tab to view the plot of the convergence monitors.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p643_754.jpg)

c. Once the calculations are complete, check the solution's listing in the Transcript tab to confirm its success. You can confirm that the solution proceeded as expected by looking for the following printed at the bottom of the listing file:

The computation succeeded.

<!-- page: 644 -->

**3. Save the work.**

Your work can be preserved using a "session" file - a Materials Processing workspace-specific case file (*.mprcas) that contains your settings and your results.

File → Write → Session..., entering inverse_extrusion as the name of the session.

#### 3.6.4. Results

Review results using the various tools in the Results section of the Outline View or the Ribbon where you can setup contours, vectors, and so on.

1. Click the Graphics tab to display the graphics window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p644_755.jpg)

2. Display an isometric view of the geometry by clicking the button in the graphics toolbar, then select Isometric from the drop-down.

3. Display the velocity distribution for the fluid zone.

Results → Quick-View → Velocity → fluid-zone

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.48%20Contours%20of%20Normal%20Component%20of%20Velocity.jpg)

Figure 3.48: Contours of Normal Component of Velocity

4. Repeat the previous step to create a Pressure contour for the fluid zone using the Quick-View in the ribbon.

<!-- page: 645 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.49%20Contours%20of%20Pressure.jpg)

Figure 3.49: Contours of Pressure

5. Repeat the previous steps to create a Temperature contour for the fluid zone using the Quick-View in the ribbon.

<!-- page: 646 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.50%20Contours%20of%20Temperature.jpg)

Figure 3.50: Contours of Temperature

The temperature plot shows that the temperature of the fluid has increased due to viscous dissipation. Additionally, heat exchange with the wall has caused the fluid to cool in the corners of the channel.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p646_759.jpg)

6. Display the geometry from the +Y direction by clicking the button in the graphics toolbar, then select From +Y Direction from the drop-down.

<!-- page: 647 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p647_760.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.51%20Contours%20of%20Temperature%20From%20+Y%20Direction.jpg)

Figure 3.51: Contours of Temperature From +Y Direction

From the +Y direction, the deformation of the die and the free jet can be seen.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p647_762.jpg)

7. Display the geometry from the +Z direction by clicking the button in the graphics toolbar, then select From +Z Direction from the drop-down.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.52%20Contours%20of%20Temperature%20From%20+Z%20Direction.jpg)

Figure 3.52: Contours of Temperature From +Z Direction

8. Display contours of velocity magnitude for the die lip.

H0*4 1000H Results → Graphics → Contour → New

<!-- page: 648 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.53%20Contour%20Properties.jpg)

Figure 3.53: Contour Properties

**a. Enter Die_lip for Name.**

b. For the Field, select VELOCITIES[].

c. For Surfaces, select the field to open the Surfaces dialog where you can select the relevant boundaries. Select extrudate-constant from the list and click OK to close the dialog.

<!-- page: 649 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.54%20Selecting%20Boundaries%20in%20the%20Surfaces%20Dialog.jpg)

Figure 3.54: Selecting Boundaries in the Surfaces Dialog

d. Click the Display button in the properties panel to view the die lip.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.55%20Die%20Lip%20Contours%20of%20Velocity%20Magnitude.jpg)

Figure 3.55: Die Lip Contours of Velocity Magnitude

e. In the properties panel, enable Draw Mesh, then select Mesh Outline from the Overlayed Mesh drop-down.

<!-- page: 650 -->

f. Click Display.

g. Use the Graphics window to adjust the view as shown in the following figure.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.56%20Contours%20of%20Velocity%20Magnitude.jpg)

Figure 3.56: Contours of Velocity Magnitude

The plot shows that the left part of the die has been enlarged and the right part has been reduced, relative to the extrudate shape. This is due to the slower fluid velocity in the left portion of the die and higher fluid velocity in the right portion. Additionally, the fluid in the left portion of the die is accelerated leading to the geometry reduction, while the fluid in the right portion of the die is slowed leading to geometry enlargement.

9. Create a YZ plane for observing the fluid velocity in the left portion of the die.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p650_768.jpg)

a. Select YZ Plane for Creation Mode.

b. Enter 0.01 m for X.

10. Create an additional YZ plane for observing the fluid velocity in the right portion of the die.

a. Select YZ Plane for Creation Mode.

<!-- page: 651 -->

b. Enter 0.075 m for X.

11. Display contours of velocity to observe the fluid velocity in the left portion of the die.

4 14 Results → Graphics → Contour → New

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.57%20Contour%20Properties.jpg)

Figure 3.57: Contour Properties

Display

Save Image...

Save Animation...

Delete

a. Enter velocity-left-block for Name.

b. For the Field, select VELOCITIES[Z].

c. For the Surfaces, select plane-1.

d. Click Display.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p651_770.jpg)

e. View the geometry from the +X direction by clicking the button in the graphics toolbar, then select From +X Direction from the drop-down.

<!-- page: 652 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.58%20Contours%20of%20Velocity-Z%20From%20+X%20Direction.jpg)

Figure 3.58: Contours of Velocity-Z From +X Direction

12. Display contours of velocity to observe the fluid velocity in the right portion of the die.

Results → Graphics → Contour → New

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.59%20Contour%20Properties.jpg)

Figure 3.59: Contour Properties

a. Enter velocity-right-block for Name.

b. For the Field, select VELOCITIES[Z].

<!-- page: 653 -->

c. For the Surfaces, select plane-2.

d. Click Display.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.60%20Contours%20of%20Velocity-Z%20From%20+X%20Direction.jpg)

Figure 3.60: Contours of Velocity-Z From +X Direction

13. Create a line surface for the left portion of the die.

H Results → Surfaces → Line → New

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.61%20Line%20Properties.jpg)

Figure 3.61: Line Properties

a. Set First Points as 0.01, 0.0125, and -0.2 m for X, Y, and Z, respectively.

b. Set Second Points as 0.01, 0.0125, and 0.35 m for X, Y, and Z, respectively.

<!-- page: 654 -->

14. Repeat the previous procedure to create a line surface for the right portion of the die, by entering 0.075, 0.005, -0.2, 0.075, 0.005, and 0.35 for First Point X, First Point Y, First Point Z, Second Point X, Second Point Y, and Second Point Z, respectively.

15. Create an XY plot to observe the fluid acceleration in the left and right portions of the die.

HOOHH Results → Plots → XY Plot → New

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.62%20XY%20Plot%20Properties.jpg)

Figure 3.62: XY Plot Properties

a. Select line-1 and line-2 for Lines.

b. Select Velocities[Z] for the Field.

c. Set the Plot Direction as 0, 0, and 1 for X Component, Y Component, and Z Component, respectively.

d. Expand the Curves category and select - - - - from the Pattern drop-down list.

e. Select * from the Symbol drop-down list, then enter 0.4 for the Size.

f. Click Plot.

<!-- page: 655 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.63%20XY%20Plot.jpg)

Figure 3.63: XY Plot

From the plot it can be seen that the fluid accelerates in the extrudate along line-1 (corresponding to the left block of the die), while the fluid slows down in the extrudate along line-2 (corresponding to the right block of the die).

#### 3.6.5. Summary

This tutorial introduced the concept of a 3D inverse extrusion problem using the Fluent Materials Processing workspace. You solved the problem using a simple geometry for the extrudate, made suitable assumptions about the physics of the problem, and analyzed the factors affecting the predicted die shape.

### 3.7. Mesh Superposition Technique

This tutorial is divided into the following sections:

3.7.1. Introduction

3.7.2. Problem Description

3.7.3. Setup and Solution

3.7.4. Results

3.7.5. Summary

#### 3.7.1. Introduction

This tutorial describes how to use the mesh superposition technique within the Fluent Materials Processing workspace (Fluent Materials Processing Workspace).

In this tutorial you will learn how to use the Fluent Materials Processing workspace to:

• Easily set up your simulation using the mesh superposition technique.

<!-- page: 656 -->

• Calculate the solution.

• Analyze the results and generate a scene of the fluid temperature distribution.

#### 3.7.2. Problem Description

This tutorial demonstrates the use of the mesh superposition technique in the Fluent Materials Processing workspace to analyze the flow of a non-isothermal fluid through a single rotating screw extrusion device.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.64%20Problem%20Description.jpg)

Figure 3.64: Problem Description

The flow domain consists of an extruder wall, screw, screw shaft, one inlet, and one outlet. These components are shown below in Figure 3.65: Flow Domain Components (p. 636). For the purpose of this description, a clipped surface of the extruder wall is displayed.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.65%20Flow%20Domain%20Components.jpg)

Figure 3.65: Flow Domain Components

The fluid enters into the extruder through an inlet shown below in Figure 3.66: Extruder Boundaries (p. 638) at a volume flow rate of $Q = 3 \times 10^{-5} m ^3 / s ,$ before encountering the solid steel rotating screw. The fluid has the following material properties:

• Viscosity: Bird-Carreau

<!-- page: 657 -->

$$ \eta ( \dot { \gamma } ) { = } \eta _ { 0 } [ 1 { + } ( \lambda \dot { \gamma } ) ^ { 2 } ] ^ { \frac { n - 1 } { 2 } } $$

with,

$$ - \eta _ { 0 } = 1 0 ^ { 5 } P a s $$

$$ - \lambda   =   1   s $$

$$ - n { = } 0 . 7 $$

• Density = 1200 kg $/ \mathrm { ~ m } ^ { 3 }$

• Thermal conductivity $=1\ W/m/K$

• Heat capacity $( \mathrm { C p } ) = 1 7 0 0 \mathrm { J } / \mathrm { k g } / \mathrm { K }$

<!-- page: 658 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.66%20Extruder%20Boundaries.jpg)

Figure 3.66: Extruder Boundaries

For simplicity, the screw is defined as an overlapping part by use of the mesh superposition technique. The mesh of the flow domain can be seen below in Figure 3.67: Mesh of the Flow Domain (p. 639).

<!-- page: 659 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.67%20Mesh%20of%20the%20Flow%20Domain.jpg)

Figure 3.67: Mesh of the Flow Domain

All nodes of the flow domain inside the screw will be constrained and their velocity will be imposed. The density, thermal conductivity, and heat capacity for solid steel will be applied on nodes of the flow domain that overlap with the screw, which is shown below in Figure 3.68: Screw Mesh (p. 639).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.68%20Screw%20Mesh.jpg)

Figure 3.68: Screw Mesh

#### 3.7.3. Setup and Solution

The following sections describe the setup and solution steps for this tutorial:

3.7.3.1. Preparation

3.7.3.2. Launching Ansys Fluent

3.7.3.3. Setup Your Simulation

3.7.3.4. General Properties

3.7.3.5. Material Properties

3.7.3.6. Cell Zone Properties

3.7.3.7. Boundary Condition Properties

3.7.3.8. Solution

#### 3.7.3.1. Preparation

To prepare for running this tutorial:

1. Download the SSE_thermal.zip file .

2. Unzip SSE_thermal.zip to your working directory.

<!-- page: 660 -->

3. The file, sse_thermal.msh can be found in the folder.

#### 3.7.3.2. Launching Ansys Fluent

1. Use the to start Ansys Fluent.

2. In the Fluent Launcher, set the Capability Level to Enterprise.

The mesh superposition technique (MST) in the Fluent Materials Processing workspace is only available with the Enterprise licensing level.

3. Select Materials Processing in the list of Fluent workspaces.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p660_782.jpg)

4. Click Start.

#### 3.7.3.3. Setup Your Simulation

Clicking Start in the Fluent Launcher opens the Fluent Materials Processing workspace.

<!-- page: 661 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p661_783.jpg)

1. Load the provided mesh file.

a. In the Setup properties, under Read, click the Mesh... button.

You can also use the File menu, and choose Read > Polyflow Mesh....

b. Locate and select the mesh file from your working folder (sse_thermal.msh).

c. Set the Mesh Length Unit to mm, and click Accept to close the dialog box.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p661_784.jpg)

2. Set up an extrusion simulation (using the Simulation category of the Setup Ribbon).

Setup → Simulation → Use Template...

This will display the Simulation Template dialog.

<!-- page: 662 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p662_785.jpg)

a. Set the Type to Compounding / Mixing.

b. Set the Mode to Extruder.

c. Set the Number of Moving Parts to 1.

d. Set the Duration to 3 seconds.

e. Enable the Thermal option.

**f. Click Apply.**

This will instruct the workspace to set up the appropriate objects and settings based on your selections.

**Note:**

Notice the Outline View's use of status icons. A green check mark indicates the properties of that object are satisfactory. A red 'x' indicates that attention is required for that object.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p662_786.jpg)

<!-- page: 663 -->

You can progress down the Outline View (or across the Ribbon) to complete your simulation settings using each object's property pages.

#### 3.7.3.4. General Properties

Click the General node in the Outline View to display general settings for the problem setup. For this tutorial, you can keep the default settings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p663_787.jpg)

#### 3.7.3.5. Material Properties

1. Edit the density and viscosity settings for the fluid material.

Setup → Materials → fluid

<!-- page: 664 -->

| Properties - fluid | < |
|---|---|
| Name | fluid |
| ©Density Law |  |
| Density [kg/m^3] | 1200 |
| ©Thermal Properties Thermal Expansion |  |
| Coefficient of Thermal Expansion [K^-1] |  |
| Reference Temperature [K] | 0 300 |
| ©Thermal Conductivity |  |
|  |  |
| Law | Constant |
| κ [W/(m K)] |  |
| ©Heat Capacity per Unit Mass |  |
| Law | Constant |
| Cp [J/(kg K)] | 1700 |

**Elastic Properties**

|  |  |  |
|---|---|---|
| ©Viscosity Law | Bird-Carreau |  |
| Shear Rate Dependence |  | 4 |
| Temperature Dependence | None |  |
| ©Bird-Carreau Law |  |  |
| Zero Shear Viscosity [Pa s] | 100000 |  |
| Time Constant [s] |  |  |
| Power Law Index | 0.7 |  |
| Infinite Shear Viscosity [Pa s] | 0 |  |

Simplified Viscoelastic Properties

Integral Viscoelastic Properties

Differential Viscoelastic Properties

Reinforcement Properties

Foaming Properties

Radiation Properties

©Viscosity Law in Porous Medium

| Export | Delete |
|---|---|

a. Expand the Density Law category.

a. Enter 1200 kg/m3 for the Density.

b. Expand the Thermal Properties category.

a. Under Thermal Conductivity, enter 1 W/(m K) for K.

b. Under Heat Capacity per Unit Mass, enter 1700 J/(kg K) for Cp.

c. Expand the Viscosity Law category.

a. Select Bird-Carreau from the Shear Rate Dependence drop-down list.

b. Under Bird-Carreau Law, enter 100000 Pa s for Zero Shear Viscosity, 1 s for Time Constant, and 0.7 for the Power Law Index.

2. Import a new material for the screw.

Click the Import from library button in the Materials property page. Alternatively, you can right-click on the Materials node, and select Import from library from the context menu.

<!-- page: 665 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p665_788.jpg)

Cancel

a. Select Miscellaneous for the Family

b. Select Steel_Solid_300K for the Material.

c. Click OK to close the dialog.

The new material will be added to the list of materials in the Outline View.

3. Remove the original solid material solid.

a. Select solid in the Outline View, right-click and select Delete from the context menu.

Setup → Materials → solid Delete

You will be prompted to make sure you want to remove the material. Click Yes to remove the material.

#### 3.7.3.6. Cell Zone Properties

In this portion of the tutorial, you will assign the fluid and moving part cell zones.

1. Define the cell zone properties for the fluid-zone.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p665_789.jpg)

Setup → Cell Zones → fluid-zone

<!-- page: 666 -->

Name

fluid-zone

Type

Fluid

Zones

1 selected [fluid]

Fluid Model

Multiple Materials

Generalized newtonian

Fluid Material(s)

©Heat Source Heat Source per Unit Volume [W/m^3]

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p666_790.jpg)

1 selected [fluid]

Volume Conservation Activation

©Radiation Activation

Disabled

Display

Delete

a. For Zones, select the field to open a selection dialog.

b. In the selection dialog, select fluid and click OK to keep the selection and close the dialog.

c. Retain the default selection of Generalized newtonian for Fluid Model .

2. Define the cell zone properties for the moving-part.

Setup → Cell Zones → moving-part

<!-- page: 667 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p667_791.jpg)

a. For Zones, select screw.

b. For the Solid Material, select Solid Steel.

c. Under Angular Velocity, enter -60 rpm for Omega.

#### 3.7.3.7. Boundary Condition Properties

1. Set the conditions for the inlet boundary.

<!-- page: 668 -->

Name

inlet

Type

Boundary Zone

Inflow

1 selected [inlet]

**©Inflow Condition**

Flow Specification

Volume flow

Method

Computed dynamically

Incoming Material

fluid

Volume Flow Rate [m^3/s]

3e-5

Allow Non-Zero Tangential Velocity

V

**©Thermal Condition**

Option

Temperature [K]

Temperature

353.15

Display

Delete

a. Select inlet under Fluid Boundary Conditions in the Outline View.

b. Select Volume flow for the Flow Specification.

c. For the Method, select Computed dynamically.

Due to the rotation of the extruder wall, computed dynamically is specified for the inflow condition, which will search the normal force to the inlet that must be set in order to obtain the prescribed volumetric flow rate.

d. For the Volume Flow Rate, enter $3 \mathrm { e } - 5 \mathrm { m } ^ { 3 } / \mathrm { s } .$

e. Under Thermal Condition, enter 353.15 K for the Temperature.

2. Set the conditions for the outlet boundary.

<!-- page: 669 -->

©Outflow Condition Flow Specification Gauge Pressure [Pa] Allow Non-Zero Tangential Velocity

Thermal Condition Option

Vanishing heat flux

Display

Delete

a. Select outlet under Fluid Boundary Conditions in the Outline View.

b. Select outlet for the Boundary Zone.

3. Set the conditions for the wall boundary.

| wall |
|---|
| Wall |
| 1 selected [wall] |

©Wall Condition Slip Specification Wall Velocity

| No slip |  |
|---|---|
| Stationary |  |
|  |  |

©Thermal Condition Option Heat Transfer Coefficient [W/(m^2 K)] Convection Temperature [K]

| Convection |  |
|---|---|
| 300 | 4 |
| 383.15 |  |

Display

Delete

a. Select wall under Fluid Boundary Conditions in the Outline View.

b. Select wall for the Boundary Zone.

c. Under Thermal Condition, select Convection for the Option.

d. Enter $3 0 0 \mathrm { W / ( m ^ { 2 } K ) }$ for the Heat Transfer Coefficient.

e. Enter 383.15 K for the Convection Temperature.

<!-- page: 670 -->

**4. Create a new boundary condition for the screw shaft.**

Name

shaft

Type

Wall

Boundary Zone

1 selected [shaft]

**©Wall Condition**

Slip Specification Wall Velocity

No slip

**©First Point of Axis**

Moving

X1 [m]

Y1 [m]

Z1 [m]

0 0 0

**©Second Point of Axis**

X2 [m]

Y2 [m]

0 0 1

©Angular Velocity Omega [rad/s]

©Translation Velocity Vx [m/s] Vy [m/s] Vz [m/s]

-6.2832

**Thermal Condition**

Option

Heat Transfer Coefficient [W/(m^2 K)]

Convection Temperature [K]

| Convection |
|---|
| 300 4 |
| 353.15 4 |

Display

Delete

a. Click Fluid Boundary Conditions in the outline view, then click New... in the properties window.

b. Enter shaft for the Name.

c. From the Type drop-down list, select Wall.

d. Select shaft as the Boundary Zone.

e. Select Moving for the Wall Velocity.

f. Under First Point of Axis, enter 0 m for X1, 0 m for Y1, and 0 m for Z1.

g. Under Second Point of Axis, enter 0 m for X2, 0 m for Y2, and 1 m for Z2.

h. Under Angular Velocity, enter -6.2832 rad/s for Omega.

<!-- page: 671 -->

Although the shaft is rotating at the same angular velocity as the screw, the units of angular velocity for rotating walls is specified in rpm while rad/s is used for moving parts.

i. Under Translation Velocity, enter 0 m/s for Vx, 0 m/s for Vy, and 0 m/s for Vz.

j. Under Thermal Condition, select Convection for the Option.

k. Enter 300 W/(m2 K) for the Heat Transfer Coefficient.

l. Enter 353.15 K for the Convection Temperature.

#### 3.7.3.8. Solution

Open the Solution branch of the Outline View (or use the Ribbon). Here, you can review problem setup and other solution properties. Most items indicate that current default values are appropriate.

**1. Set the Temperature Initializations.**

| Properties - temperature-in-fluid-zone |  |  |
|---|---|---|
| Name |  |  |
|  |  |  |
| Cell Zones | 1 selected [fluid-zo...] |  |
| Option | f(X,Y,Z) |  |
| Temperature T | A * { 1 + B*x + C*y + D*z } |  |
| A [K] | 353.15 |  |
| B [m^-1] | 0 |  |
| C [m^-1] | 0 |  |
| D [m^-1] | 0 |  |
| Display Delete |  |  |

a. Click temperature-in-fluid-zone under Temperature Initialization in the Outline View.

b. Enter 353.15 K for A.

2. Edit the solution Methods.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p671_792.jpg)

Solution → Methods

<!-- page: 672 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p672_793.jpg)

a. Enable the Decouple Computation of Temperature option.

b. Select Hybrid for Integration Rule for Transient Terms.

**3. Edit the Calculation Activities.**

Solution → Calculation Activities

| Properties - Calculation Activities |  |
|---|---|
| Iterations Criterion | Program controlled |
| Convergence Criterion | Program controlled |
| Divergence Criterion | Program controlled |
| Solver Type | Program controlled 4 |
| Use Double-Precision Buffer |  |
| ©Restart Options |  |
| Restart Type | No previous solution |
| ©Launch Options |  |
| Solver Arguments |  |
| Solver Keywords |  |
| Number of Processors |  |
| GPU | 5 |
| ©Transient Controls | none |
|  |  |
| Initial Time Step [s] | 0.05 |
| Minimum Time Step [s] | 1e-5 |
| Maximum Time Step [s] | 0.1 |
| Maximum Number of Time Steps | 1000 |
| Integration Scheme | Implicit Euler 4 |
| Tolerance Use Velocity for Precision Evaluation | 0.01 |
|  |  |

<!-- page: 673 -->

a. Under Launch Options, enter 5 for the Number of Processors.

b. Under Transient Controls, enter 0.05 s for the Initial Time Step.

4. Edit the solution Outputs.

**Solution → Outputs**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p673_794.jpg)

a. Enter 0.05 s for the Time Interval.

5. Review your problem setup.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p673_795.jpg)

Solution → Run Calculation

<!-- page: 674 -->

Check your simulation settings to see if a calculation can be performed. If the settings check is successful, click Calculate to begin calculating a solution. Once the solution is complete, click View Listing to see details of the simulation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p674_796.jpg)

a. Click Check to review your simulation settings. The workspace will inform you as to whether or not your setup contains any problems and will provide guidance to solve any issues.

6. Calculate a solution.

a. Click Calculate to start the calculation.

b. Click the Plots tab to view the plot of the convergence monitors.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p674_797.jpg)

c. Once the calculations are complete, check the solution's listing in the Transcript tab to confirm it's success. You can confirm that the solution proceeded as expected by looking for the following printed at the bottom of the listing file:

The computation succeeded.

**7. Save the work.**

<!-- page: 675 -->

Your work can be preserved using a "session" file - a Materials Processing workspace-specific case file (*.mprcas) that contains your settings and your results.

File → Write → Session..., entering sse_thermal as the name of the session

#### 3.7.4. Results

Review results using the various tools in the Results section of the Outline View or the Ribbon where you can create new surfaces, setup contours, and create scenes.

1. Display the temperature distribution on the inlet, outlet, and extruder wall.

Results → Graphics → Contour → New

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.69%20Temperature%20Contour%20Properties.jpg)

Figure 3.69: Temperature Contour Properties

a. Enter temperature for the Name.

b. For the Field, select TEMPERATURE.

c. For the Surfaces, select the field to open the Surfaces dialog where you can select the relevant boundaries. Select inlet, outlet, and wall from the list, then click OK to close the dialog.

<!-- page: 676 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.70%20Selecting%20Boundaries%20in%20the%20Surfaces%20Dialog.jpg)

Figure 3.70: Selecting Boundaries in the Surfaces Dialog

d. For the contour properties, keep the remaining defaults and click Display to see the temperature contour plot in the graphics window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.71%20Contours%20of%20Temperature.jpg)

Figure 3.71: Contours of Temperature

<!-- page: 677 -->

In the following steps, you will create new surfaces for displaying the temperature field, which will then be used to create a scene.

2. Create a new iso-surface on the domain.

Results → Sufaces New → Iso-Surface...

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.72%20Iso-Surface%20Properties.jpg)

Figure 3.72: Iso-Surface Properties

Save Image...

a. Enter x=0 for the Name.

b. For the Field, select Coordinates[X].

c. For Iso-Value, enter 0 m.

3. Create a new iso-clip for one half of the extruder wall.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p677_802.jpg)

Results → Sufaces New → Iso-Clip...

<!-- page: 678 -->

Figure 3.73: Iso-Clip x<0 Properties

Name

x<0

©Iso-Clip Settings

Field

Coordinates[X]

Surfaces

Minimum [m]

Maximum [m]

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.73%20Iso-Clip%20x·0%20Properties.jpg)

Figure 3.73: Iso-Clip x<0 Properties

1 selected [wall]

0

-0.021

Display

Save Image...

Delete

a. Enter x<0 for the Name.

b. For the Field, select Coordinates[X].

c. From the Surfaces list, select wall.

d. Enter -0.021 m for the Minimum.

e. Enter 0 m for the Maximum.

4. Repeat the previous step to create another iso-clip for the second half of the wall surface, with the Name of x>0, the Minimum set to 0 m, and the Maximum set to 0.021 m.

<!-- page: 679 -->

Figure 3.74: Iso-Clip x>0 Properties

Name

x>0

©Iso-Clip Settings

Field

Coordinates[X]

Surfaces

Minimum [m]

1 selected [wall]

Maximum [m]

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.74%20Iso-Clip%20x·0%20Properties.jpg)

Figure 3.74: Iso-Clip x>0 Properties

0.021

Display

Save Image...

Delete

5. Display the temperature distribution on the second half of the flow domain.

Results → Graphics → Contour → New

<!-- page: 680 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.75%20Temperature%20Contour%20Properties.jpg)

Figure 3.75: Temperature Contour Properties

a. Enter temperature-x-greater-than-0 for the Name.

b. For the Field, select TEMPERATURE.

c. For the Surfaces, select the field to open the Surfaces dialog where you can select the relevant boundaries. Select x>0, x=0, inlet, and outlet from the list, then click OK to close the dialog.

d. Deselect the Auto-Compute Range option.

<!-- page: 681 -->

e. Enter 350 K and 440 K for the Minimum Value and Maximum Value, respectively.

f. Expand the Color Map category.

g. Enter 100 for the Color Map Size.

h. From the Type list, select float.

i. Enter 0 for the Precision.

j. Disable the Automatically Skip Labels option, then enter 11 for Skip.

k. Click Display to see the temperature contour plot in the graphics window.

Figure 3.76: Contours of Temperature for Second Half of Flow Domain

Time = 3.000

Contours of TEMPERATURE

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.76%20Contours%20of%20Temperature%20for%20Second%20Half%20of%20Flow%20Domain.jpg)

Figure 3.76: Contours of Temperature for Second Half of Flow Domain

6. Repeat the previous step to create an additional contour plot for the other half of the extruder wall, with the Name of temperature-x-less-than-0 and only x<0 selected for Surfaces.

Figure 3.77: Contours of Temperature for the First Half of the Extruder Wall

Time = 3.000

Contours of TEMPERATURE

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.77%20Contours%20of%20Temperature%20for%20the%20First%20Half%20of%20the%20Extr.jpg)

Figure 3.77: Contours of Temperature for the First Half of the Extruder Wall

<!-- page: 682 -->

7. Create a new mesh object for the screw.

Results → Meshes New...

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.78%20Screw%20Mesh%20Properties.jpg)

Figure 3.78: Screw Mesh Properties

a. Enter screw for the Name.

b. From the Surfaces list, select screwsurf and shaft.

c. Disable the Edges option.

8. Using the newly created graphics objects, create a scene of the temperature field.

Results → Scenes New...

<!-- page: 683 -->

Figure 3.79: Scene Properties

|  |  |
|---|---|
|  |  |
|  |  |
|  |  |
|  |  |
|  |  |

<!-- page: 684 -->

a. Deselect any objects that are enabled by default within the list of Graphics Objects.

b. Under the deformed category in the list of Graphics Objects, enable screw, temperature-xgreater-than-0, and temperature-x-less-than-0.

c. For temperature-x-less-than-0, set the Transparency to 80.

d. Click Display to view the scene in the Graphics window.

9. Play the animation for the new scene.

**Results → Timestep**

i. To reset the timesteps, change the Current animation timestep value to 1. Alternatively, you can also move the slider all the way to the left, or click the Jump to Start button ( ).

ii. To start the animation, click the Play button ( ).

iii. To stop the animation, click the Stop button ( ).

Figure 3.80: Contours of Temperature: Timestep = 1

Time = 0.050

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.80%20Contours%20of%20Temperature·%20Timestep%20=%201.jpg)

Figure 3.80: Contours of Temperature: Timestep = 1

<!-- page: 685 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.81%20Contours%20of%20Temperature·%20Timestep%20=%2020.jpg)

Figure 3.81: Contours of Temperature: Timestep = 20

Time = 1.000

Figure 3.82: Contours of Temperature: Timestep= 40

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.82%20Contours%20of%20Temperature·%20Timestep=%2040.jpg)

Figure 3.82: Contours of Temperature: Timestep= 40

<!-- page: 686 -->

Figure 3.83: Contours of Temperature: Timestep = 60

Time = 3.000

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图3.83%20Contours%20of%20Temperature·%20Timestep%20=%2060.jpg)

Figure 3.83: Contours of Temperature: Timestep = 60

The results displayed above show that the extruder wall and the screw experience the greatest temperature rise and the temperature within the flow domain increases from inlet to outlet due to the generated heat. The heat is generated almost exclusively within the thin layer adjacent to the barrel wall, and it appears that the screw is the primary source heating the main stream of fluid.

#### 3.7.5. Summary

This tutorial introduced the use of the mesh superposition technique when using the Fluent Materials Processing workspace. You solved the problem using a 3D geometry of a single screw extrusion device and made suitable assumptions about the physics of the problem.

<!-- page: 687 -->

## Chapter 4: Fluent Material Processing Examples

This chapter include several Material Processing Examples for Ansys Fluent.

The information in this chapter is divided into the following sections:

4.1. Spinning Simulation of a Non-Symmetric Trilobal Viscoelastic Fiber

4.2. Reinforcements and Pantographing in Rubber Tire Molding

4.3. 3D Non-isothermal Flow with a Non-conformal Mesh

4.4. Extrusion of a Foamed Profile

4.5. Filling of a Sample

4.6. 3D Structure Interaction for Die

4.7.Thermal Simulation of the Internal Flow of a Fluid in a Channel with One Entry and Four Exits

4.8. Multilayer Film Casting

4.9. Extrusion of a Rubber Profile With a Metal Insert

4.10. Extrusion of a D-Fender

### 4.1. Spinning Simulation of a Non-Symmetric Trilobal Viscoelastic Fiber

This example is divided into the following sections:

4.1.1. Problem Description

4.1.2. Setup and Solution

#### 4.1.1. Problem Description

In the process of synthetic fiber spinning, a filament of polymer is stretched, usually at high speed, in order to achieve a fiber with a very small cross-section area. For fibers with a circular cross-section, the die shape is not an issue. Other fibers may have a more complex shape, presumably for the optical properties that can be produced. The tri-lobal fiber has again a well-known level of symmetry. For the purpose of generality, a fiber cross-section that has no symmetry is considered.

<!-- page: 688 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.1%20Non-symmetric%20Die%20Cross-section%20for%20a%20Tri-lobal%20Fiber.jpg)

Figure 4.1: Non-symmetric Die Cross-section for a Tri-lobal Fiber

Figure 4.1: Non-symmetric Die Cross-section for a Tri-lobal Fiber (p. 668), displays the cross section of the die used for the production of the tri-lobal fiber. In the present case, the length of all three lobes, measured from the center to the tip, are of 0.24, 0.27 and 0.30 mm, respectively for the vertical, the horizontal and the sloped lobe. The lobes width is 0.12 mm, while the curvature radius is 0.06 mm. In addition, the angular distribution of the lobes further enhances the (purposely selected) non-symmetric geometric shape.

This example is designed to illustrate the setup of a viscoelastic flow, and at the same time, to show the effects of viscoelasticity on the fiber shape. For describing the rheology of the melt, the Oldroyd-B model is purposely selected, which is known to exhibit a strong transient elongation viscosity. In a single mode context, the model involves three parameters: the relaxation time, the zero-shear viscosity, and the viscosity of a purely Newtonian component (solvent). For the relaxation time, the value 0.02 s is chosen. The value may appear low, but it is of a similar order of magnitude as the residence time of a fluid particle in the calculation domain. By doing so, a visible development of viscoelastic effects is allowed. For both viscosity factors, the values 80 and 20 Pa.s are selected, respectively.

The three-dimensional calculation domain is shown in Figure 4.2: Non-symmetric Tri-lobal Fiber Spinning: Calculation Domain and Boundaries (p. 669), along with the named selections for all of the boundaries. Note that zone and boundary names are intuitive, and this helps for setting up the case. Other names are certainly possible, preferably as long as you can unambiguously identify the several entities, for limiting the risk of mistakes. A flow rate Q is imposed at the inlet, slip conditions are applied on the die wall, free surface conditions are imposed on the free jet, while a take-up force is imposed at the outlet. It is also important to keep in mind that the geometric shape of the jet is a priori unknown. In the initial configuration, the cross section of the extruded fiber coincides with that of the die, while the jet would be straight.

<!-- page: 689 -->

**Figure 4.2: Non-symmetric Tri-lobal Fiber Spinning: Calculation Domain and Boundaries**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p689_814.jpg)

With SI units, the following numerical values are selected for the various data involved. A flow rate of $1 0 ^ { - 8 } \; \mathsf { m } ^ { 3 } / \mathsf { s }$ is imposed at the inlet while a take-up force of - $- 1 0 ^ { - 3 }$ N is applied at the exit of the computational domain. Eventually, slipping obeying Navier's law is assumed along the die wall, where the coefficient is set to $1 0 ^ { 7 }$ Pa.s/m

#### 4.1.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

4.1.2.1. Preparation

4.1.2.2. Mesh

4.1.2.3. Simulation Settings

4.1.2.4. Materials

4.1.2.5. Cell Zones

4.1.2.6. Boundary Conditions

4.1.2.7. Mesh Deformations

4.1.2.8. Solution Settings

4.1.2.9. Postprocessing

#### 4.1.2.1. Preparation

To prepare for running this example:

1. Download the Trilobal_VE.zip file .

2. Unzip $\mathtt { T r i l o b a l \_ V E . z i p }$ to your working directory.

The file, $\mathrm { T r } \bot \bot \mathrm { o b a } \bot \_ \mathrm { V E } \bot \mathrm { p o } \bot \mathrm { y } ,$ can be found in the folder.

<!-- page: 690 -->

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

#### 4.1.2.2. Mesh

Read in the mesh file.

Setup → Read → Mesh...

#### 4.1.2.3. Simulation Settings

For this example, choose a simulation template for extrusion. When using a template, the Fluent Materials Processing workspace creates a skeleton based on your choice, so that usually you only need to fill in the few fields. Typically, fluid material data need to be provided. Cell zones must be defined, boundary conditions must be assigned, mesh deformation algorithm (for the fiber part) must be specified, and the calculation of derived quantities must be activated as appropriate. Eventually, solver options have to be selected before running the calculation.

Setup → Simulation → Use Template...

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

1. Set the Type to Extrusion.

2. Set the Goal to Predict extrudate shape.

3. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

#### 4.1.2.4. Materials

Define the differential viscoelastic material properties for the fluid.

**Setup → Materials → fluid**

1. Expand the Differential Viscoelastic Properties in the properties view.

2. Set the Model to Oldroyd-B.

3. Set the Number of Relaxation Modes to 1.

4. Set the Additional Viscosity to 20 Pa s.

5. Set the Relaxation Time to 0.02 s.

6. Set the Partial Viscosity to 80 Pa s.

#### 4.1.2.5. Cell Zones

Define the cell zone properties for the fluid-zone.

<!-- page: 691 -->

**Setup → Cell Zones → fluid-zone**

1. Set the Zones to include die and fiber.

2. Set the Fluid Model to Differential viscoelastic.

3. Set the Fluid Material(s) to fluid.

#### 4.1.2.6. Boundary Conditions

Define the conditions for the various boundaries in the simulation.

1. Define conditions at the extrudate-exit.

Setup → Fluid Boundary Conditions → extrudate-exit a. Set the Boundary Zone to exit. b. Set the Flow Specification to Take-up force. c. Set the Take-up Force components Fx, Fy, and Fz to 0 N, 0 N, and -0.001 N, respectively.

2. Define conditions at the free-surface. Setup → Fluid Boundary Conditions → free-surface a. Set the Boundary Zone to freesurface. b. Set the Fixed Part to wall (the attachment line of the free surface).

3. Define conditions at the inlet.

Setup → Fluid Boundary Conditions → inlet a. Set the Boundary Zone to inlet. b. Set the Flow Specification to Volume flow. c. Set the Incoming Material to fluid. d. Set the Volume Flow Rate to 1e-8 m3/s.

4. Define conditions at the wall.

Setup → Fluid Boundary Conditions → wall a. Set the Boundary Zone to wall. b. Set the Slip Specification to Partial slip. c. Set the Slip Model to Navier law. d. Set the Friction Coefficient to 1e7 $\mathsf { k g } / \mathsf { m } ^ { 2 } \mathsf { s }$

<!-- page: 692 -->

#### 4.1.2.7. Mesh Deformations

Define the conditions for the various mesh deformations in the simulation, that is, the extrudate.

**Setup → Mesh Deformations → extrudate**

1. Set the Zones to fiber.

2. Set the Extrudate Deformation Method to Streamwise.

3. Set the Inlet Section to fiber-die.

4. Set the Outlet Section to exit.

#### 4.1.2.8. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define any derived quantities.

**Solution → Derived Quantities**

a. Select Stress if you want to have access to the total extra-stress tensor for subsequent examination.

b. Select any other quantities that are of interest.

2. Define any calculation activities.

**Solution → Calculation Activities**

a. Set the Number of Processors to 4.

b. For Convergence Strategies, select Free Surfaces and Moving Interfaces and Viscoelasticity.

3. Run the calculations.

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate.

With the current mesh, the calculation requires approximately one hour, and eight continuation steps until completion.

#### 4.1.2.9. Postprocessing

In this example, it is assumed that you are already familiar the graphical analysis tools of the workspace. Figure 4.3: Spinning of a Tri-lobal Viscoelastic Fiber - Velocity Distribution (p. 673) displays

<!-- page: 693 -->

contours of the velocity magnitude with a log scale together with the fiber shape. You can see that the velocity on the die wall is very low, resulting from the selected friction coefficient. Under the application of a take-up force $\mathrm{off} - 10^{-3} \mathrm{N},$ a fiber velocity of about 0.48 m/s is obtained at the end of the computational domain. Under the application of the same force, an inelastic material with identical viscosity would exhibit a velocity of about 1.8 m/s at the end of the computational domain. This visible reduction of the take-up velocity results from the fast-growing transient elongational viscosity of the Oldroyd-B model.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.3%20Spinning%20of%20a%20Tri-lobal%20Viscoelastic%20Fiber%20-%20Velocity%20D.jpg)

Figure 4.3: Spinning of a Tri-lobal Viscoelastic Fiber - Velocity Distribution

<!-- page: 694 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.4%20Spinning%20of%20a%20Tri-lobal%20Viscoelastic%20Fiber%20-%20Distributi.jpg)

Figure 4.4: Spinning of a Tri-lobal Viscoelastic Fiber - Distribution of the Axial Extra-stress Component

### 4.2. Reinforcements and Pantographing in Rubber Tire Molding

This example is divided into the following sections:

4.2.1. Problem Description

4.2.2. Setup and Solution

#### 4.2.1. Problem Description

This example demonstrates a simple simulation for the shaping of a rubber tire. A relatively simple geometric model is considered for the rubber assembly and for the mold. The assembly consists of four layers: the reinforced carcass, the sidewalls, the reinforcement belts, and the tread. For all four layers, a simple rheological model is considered for the rubber matrix. The carcass is reinforced with fabric cords while the reinforcement belts are merged into a single belt reinforced with two sets of wires. For modeling the fabric cords and wires, an orthotropic fluid model is used.

The concept of reinforced or orthotropic fluid model consists of an isotropic fluid matrix, which is reinforced by means of one or several systems of cords or wires. This reinforcement structure confers a specific orthotropic viscosity to the matrix: since the deformation is hindered along the direction of orthotropy. When deformations of the fluid system are significant, it may be necessary to update the orientation of the reinforcement system accordingly.

For the present purpose, tread patterns are omitted, and a simple mold geometry is proposed to enable a relatively fast simulation for a complex industrial application. In Figure 4.5: Problem Description: The Open Mold (a) and the Initial Assembly (b) (p. 675), both mold parts and the assembly are displayed in their respective initial configurations.. A cross section is made in the assembly for easily identifying the four layers considered. It is here assumed that the assembly is completed before being placed into the mold.

<!-- page: 695 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.5%20Problem%20Description·%20The%20Open%20Mold%20·a·%20and%20the%20Initial.jpg)

Figure 4.5: Problem Description: The Open Mold (a) and the Initial Assembly (b)

(a)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p695_818.jpg)

(b)

The mold and assembly are displayed with different scales. The four layers presently considered are the carcass (grey), the sidewalls (orange), the reinforcement belts (blue) and the tread (green).

In terms of reinforcements, fabric cords are embedded into the carcass along the axial direction. Two sets of wires are considered in the reinforcement belts with a well-defined initial relative angle. During shaping, the distribution of relative angle will change along with the deformation of the assembly. This mechanism is often referred to as pantographing.

In the present application, the outer diameter of the tire, the height and the width are of 736, 155 and 218 mm, respectively. Following the ETRTO norm (European Tyre and Rim Technical Organization) used in the rubber tire industry, the present tire model would be assigned the classification number 215/70R17.

For computational reasons, only a quarter of the geometry shown in Figure 4.5: Problem Description: The Open Mold (a) and the Initial Assembly (b) (p. 675) is considered and is displayed in Figure 4.6: Problem Description - One Quarter Geometry (p. 675).

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.6%20Problem%20Description%20-%20One%20Quarter%20Geometry.jpg)

Figure 4.6: Problem Description - One Quarter Geometry

A quarter of the geometry displays the open mold and the assembly, both mold and assembly are displayed with the same scale.

For all four layers considered here, the same rubber matrix is selected. Since the primary focus is the prediction of pantographing that occurs during tire molding, a simple Newtonian model is purposely selected for describing the fluid behavior. The rubber is characterized by a constant (Newtonian) viscosity of $1 0 ^ { 5 }$ Pa.s and a density of 1200 kg/m3.

<!-- page: 696 -->

The fabric cords in the carcass are initially oriented along the axis of the cylinder, and a reinforcement magnitude of $1 0 ^ { 7 }$ Pa.s is considered. The sets of cords in the reinforcement belts have an initial orientation of $+ 4 0 ^ { \circ }$ and $- 4 0 ^ { \circ }$ with respect to the traveling direction, respectively. A reinforcement magnitude of $1 0 ^ { 7 }$ Pa.s is also considered.

The process starts by shaping a pre-tire: this is performed by applying an axial motion to both extremities of the assembly via an appropriate time-dependent velocity boundary condition. For this, velocities of -0.028 and +0.028 m/s are assigned respectively at the top and at the bottom ring, and which linearly decreases to 0 within the time interval [2.95, 3.05].

Upon completion of this phase, the pre-tire is virtually inserted into the mold, which is then closed. Both molds are initially at a distance of 0.4 m with each other. Mold motion is imposed within the time interval [3.5, 4.05], with velocities of -0.4 and +0.4 m/s assigned respectively to the upper and lower mold within the time interval [3.55, 4.0] and with a linear variation from and to 0, respectively within the intervals [3.5, 3.55] and [4.0, 4.05]. For the contact treatment, default values of $1 0 ^ { 1 2 }$ are kept for the penalty and slipping coefficients while the penetration accuracy is set to $1 0 ^ { - 3 }$ m.

Together with these velocity conditions, a slight pre-blowing pressure is applied on the inner surface of the assembly to prevent possible buckling. Subsequently the blowing pressure is applied in order to shape the tire. More precisely, a pre-blowing pressure of 20,000 Pa is applied until time t=2.5 s. During the time interval $[ 2 . 6 , 4 . 7 ] ,$ , there is zero pressure and eventually, the shaping pressure increases from 0 up to $7 ~ 1 0 ^ { 5 }$ Pa within the time interval [4.7, 5.8], and keeps this value afterwards.

From the modeling point of view, four sub-domains are defined for the layers of the assembly, and two additional domains are created for the molds. Interface conditions are defined between successive layers of the assembly. Free surface boundary conditions with a time-dependent inflation pressure are considered for the inner surface of the assembly, while free surface conditions with contact are considered for the outer surface. At both extremities of the assembly, half of the area is treated as a free surface, while a time-dependent velocity is imposed on the other half.

The initial calculation domain for the assembly is discretized by means of 16000 elements (all layers considered). Both molds are discretized by means of about 6000 elements each. Since relatively large deformations are expected, adaptive meshing will be invoked after each sequence of 5 steps, this is set by default. A minimum element size of 0.01 m is selected.

#### 4.2.1.1. Concepts Covered in this Example

#### 4.2.1.1.1. Orthotropic Fluid Model

With the concept of reinforced fluid model or orthotropic fluid model, the following can be understood. A matrix of isotropic fluid is considered, that is reinforced along a given direction by means of rigid rods, fibers, fabric cords or wires. From this, it is quite natural to consider a constitutive model, which consists of a part for the unreinforced matrix and a part for the reinforcement structure. Hence, within the context of a fluid model, the reinforcement structure is described by means of the direction of orthotropy and a reinforcement magnitude along this direction. The reinforcement magnitude has the units of a viscosity and can be, for example, 100 times the zeroshear viscosity of the matrix. The reinforcement structure confers a specific orthotropic viscosity to the system. With one set of oriented reinforcement rods, deformation is hindered along the selected direction, while the matrix can still deform along the other directions. With two sets of reinforcement rods, the global behavior will be more intricate.

<!-- page: 697 -->

#### 4.2.1.1.2. Orientation of Reinforcements for Flat and Cylindrical Domains

For an object whose initial configuration is flat, specifying the initial orientation of the reinforcement cords or wires is relatively straightforward. This is also the case for a cylindrical object when the reinforcement cords or wires are initially oriented along its axis. For cylindrical objects involving helix-like reinforcement cords or wires, the orientation will be defined with respect to a plane perpendicular to the axis of the cylinder.

#### 4.2.1.1.3. Contact With a Solid Mold

Simulation of pressing case necessarily involves the prediction of contact that occurs between the processed material and a mold. Next to a mesh supporting the fluid domain, a mesh must also be defined for the mold. In isothermal situations, the mesh is needed for the geometry only, and the discretization can be coarse. When a heat exchange between fluid and mold is calculated, care must also be taken for the discretization of the mold.

#### 4.2.1.1.4. Adaptive Meshing

A Lagrangian representation is used for performing the simulation of pressing cases. In other words, finite elements will deform on the same way as the fluid, and at regular interval, a new finite element mesh has to be recreated. This is the purpose of adaptive meshing: it is activated by default with a set of parameters that you can adjust accordingly.

#### 4.2.1.1.5. Expressions Utilized

Based on the original problem description, you can see that five input data are a function of time. There is the axial velocity imposed at both extremities of the assembly, the velocity applied on both molds, and the shaping pressure. This section reviews these time-dependences.

The process starts by shaping a pre-tire: this is performed by applying an axial motion to both extremities of the assembly via an appropriate time-dependent velocity boundary condition. For this, ramp expressions are defined on the y-component of the velocity, which vary from -0.028 and +0.028 m/s respectively at the top and at the bottom ring to 0 within the time interval [2.95, 3.05]. The corresponding expressions for the upper and lower extremities of the assembly are respectively given by expression-1:

and expression-2:

Time dependent functions are also used for describing the motion assigned to the molds. Both molds are initially at a distance of 0.4 m with each other. Here, double-ramp expressions are defined on the y-velocity component of the molds: velocities vanish before time=3.5 s and beyond time=4.05 s, they are set to -0.4 and +0.4 m/s respectively to the upper and lower mold within the time interval [3.55, 4.0] s, while they linearly vary from 0 and to 0 within the remaining time

<!-- page: 698 -->

intervals [3.5, 3.55] and [4.0, 4.05] s, respectively. The corresponding expressions for the upper and lower molds are respectively given by expression-3:

and expression-4:

Eventually, a slight pre-blowing pressure is applied on the inner surface of the assembly to prevent possible buckling, and the blowing pressure is subsequently applied in order to shape the tire. More precisely, a pre-blowing pressure of 20,000 Pa is applied until time t=2.5 s where it then decreases down to 0 at time=2.6 s. At time=4.7 s, it increases again until time=5.8 s where it reaches a value of 7 105 Pa, which is then maintained. The corresponding expression for the pressure is given by the expression-5:

#### 4.2.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

<!-- page: 699 -->

4.2.2.10. Adaptive Meshing

4.2.2.11. Solution Settings

4.2.2.12. Postprocessing

#### 4.2.2.1. Preparation

To prepare for running this example:

1. Download the Tire_Manufacturing.zip file .

2. Unzip Tire_Manufacturing.zip to your working directory.

The file, tire_manufacturing.poly can be found in the folder.

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

#### 4.2.2.2. Mesh

Read in the mesh file.

Setup → Read → Mesh...

#### 4.2.2.3. Simulation Settings

For this example, choose a simulation template for pressing. When using a template, the Fluent Materials Processing workspace creates a skeleton based on your choice, so that usually you only need to fill in the few fields. In view of the complexity of the present pressing case, you will have to create several new fields and fill them accordingly. Typically, fluid material data need to be provided. Cell zones must be defined for the layers of the assembly as well as for the molds, including the motion of the molds, boundary, interface and contact conditions must be assigned, mesh deformation algorithm and adaptive meshing (for the assembly) must be specified, and the calculation of derived quantities must be activated as appropriate. Eventually, solver options must be selected before running the calculation.

Setup → Simulation → Use Template...

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

1. Set the Type to Pressing.

2. Set the Number of Moving Molds to 2.

3. Set the Duration to 6 seconds.

4. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

In particular, entries are created for the cell zones (including both molds), the fluid boundary conditions and contact conditions, as well as for the mesh deformations and the adaptive meshing.

<!-- page: 700 -->

#### 4.2.2.4. Materials

Here, you will define the materials for the simulation.

1. Define the material properties for the existing fluid (fluid).

**Setup → Materials → fluid**

a. Set the Name to carcass.

b. Expand the Density Law and set the Density to 1200 kg/m3.

c. Expand the Viscosity Law and set the Viscosity to 100000 (or 1e5) Pa s.

d. Expand the Reinforcement Properties and set the Number of Reinforcements to 1.

For the 1-st Reinforcement, set the following properties:

i. Set the Magnitude to 1e7 Pa s.

ii. Set the X-component of Reinforcement to 0.

iii. Set the Y-component of Reinforcement to 1.

2. Create a new material for the sidewall.

**Setup → Materials New...**

a. Set the Name to sidewall.

b. Expand the Density Law and set the Density to 1200 kg/m3.

c. Expand the Viscosity Law and set the Viscosity to 100000 (or 1e5) Pa s.

3. Create a new material for the belts.

**Setup → Materials New...**

a. Set the Name to belts.

b. Expand the Density Law and set the Density to 1200 kg/m3.

c. Expand the Viscosity Law and set the Viscosity to 100000 (or 1e5) Pa s.

d. Expand the Reinforcement Properties and set the Number of Reinforcements to 2.

e. For the 1-st Reinforcement, set the following properties:

i. Set the Magnitude to 1e7 Pa s.

ii. Set the Orientation to Cylindrical domain.

<!-- page: 701 -->

iii. Set the Cylinder Axis to Y-axis.

iv. Set the Angle of Reinforcement to 40.

f. For the 2-nd Reinforcement, set the following properties:

i. Set the Magnitude to 1e7 Pa s.

ii. Set the Orientation to Cylindrical domain.

iii. Set the Cylinder Axis to Y-axis.

iv. Set the Angle of Reinforcement to -40.

4. Create a new material for the tread.

**Setup → Materials New...**

a. Set the Name to tread.

b. Expand the Density Law and set the Density to 1200 kg/m3.

c. Expand the Viscosity Law and set the Viscosity to 100000 (or 1e5) Pa s.

#### 4.2.2.5. Cell Zones

Here, you will define specific cell zones in the simulation.

1. Define the cell zone properties for the existing fluid cell zone (fluid-zone).

**Setup → Cell Zones → fluid-zone**

a. Change the Name to Carcass.

b. Set the Zones to carcass.

c. Set the Fluid Material(s) to carcass.

d. Expand the Volume Conservation and deactivate it.

e. Expand the Matrix Reinforcement and activate it.

2. Define the cell zone properties for the first moving mold (moving-mold-1).

**Setup → Cell Zones → moving-mold-1**

a. Change the Name to Mold-down.

b. Set the Zones to molddown.

c. Expand Mold Motion and Translation Velocity and for Vy, and select expression from the drop-down list.

<!-- page: 702 -->

d. Enter the contents of expression-4.

3. Define the cell zone properties for the second moving mold (moving-mold-2).

Setup → Cell Zones → moving-mold-2

a. Change the Name to Mold-up.

b. Set the Zones to moldup.

c. Expand Mold Motion and Translation Velocity and for Vy, and select expression from the drop-down list.

d. Enter the contents of expression-3.

4. Define a new cell zone for the sidewall and set its properties.

Setup → Cell Zones New...

a. Change the Name to Sidewall.

b. Set the Zones to sidewall.

c. Set the Fluid Material(s) to sidewall.

d. Expand the Volume Conservation and deactivate it.

5. Define a new cell zone for the belts and set its properties.

Setup → Cell Zones New...

a. Change the Name to Belts.

b. Set the Zones to belts.

c. Set the Fluid Material(s) to belts.

<!-- page: 703 -->

d. Expand the Volume Conservation and deactivate it.

e. Expand the Matrix Reinforcement and activate it.

6. Define a new cell zone for the tread and set its properties.

**Setup → Cell Zones New...**

a. Change the Name to Tread.

b. Set the Zones to tread.

c. Set the Fluid Material(s) to tread.

d. Expand the Volume Conservation and deactivate it.

#### 4.2.2.6. Fluid Boundary Conditions

Define the conditions for the various fluid boundaries in the simulation.

1. Define conditions at the free-surface.

**Setup → Fluid Boundary Conditions → free-surface**

a. Change the Name to Inner.

b. Set the Boundary Zone to inner.

c. Expand Free Surface Conditions, and for Gauge Pressure, select expression from the dropdown list.

d. Enter the contents of expression-5.

2. Define a new fluid boundary condition for the bottom free surface and set its properties.

**Setup → Fluid Boundary Conditions New...**

a. Change the Name to FSbot.

b. Set the Type to Free surface.

c. Set the Boundary Zone to ringbot-carcass.

3. Define a new fluid boundary condition for the top free surface and set its properties.

<!-- page: 704 -->

Setup → Fluid Boundary Conditions New... a. Change the Name to FStop. b. Set the Type to Free surface. c. Set the Boundary Zone to ringtop-carcass.

4. Define a new fluid boundary condition for the outer sidewall free surface and set its properties. Setup → Fluid Boundary Conditions New... a. Change the Name to FSsidewall. b. Set the Type to Free surface. c. Set the Boundary Zone to outer-sidewall.

5. Define a new fluid boundary condition for the outer tread free surface and set its properties. Setup → Fluid Boundary Conditions New... a. Change the Name to FStread. b. Set the Type to Free surface. c. Set the Boundary Zone to outer-tread.

6. Define a new fluid boundary condition for yz symmetry plane and set its properties.

Setup → Fluid Boundary Conditions New...

a. Change the Name to Symm-x.

b. Set the Type to Symmetry.

c. Set the Boundary Zone to symmx-belts, symmx-carcass, symmx-sidewall, and symmxtread.

7. Define a new fluid boundary condition for xy symmetry plane and set its properties.

Setup → Fluid Boundary Conditions New...

a. Change the Name to Symm-z.

b. Set the Type to Symmetry.

c. Set the Boundary Zone to symmz-belts, symmz-carcass, symmz-sidewall, and symmztread.

8. Define a new fluid boundary condition for the bottom ring of the sidewall and set its properties.

<!-- page: 705 -->

Setup → Fluid Boundary Conditions New...

a. Change the Name to Ringbot.

b. Set the Type to Wall.

c. Set the Boundary Zone to ringbot-sidewall.

d. Under Wall Condition, set the Wall Velocity to Moving.

e. Under First Point of Axis, set the X1, Y1, and Z1 to $( \mathbf { 0 , } \mathbf { 0 , } \mathbf { 0 } )$ respectively.

f. Under Second Point of Axis, set the X2, Y2, and Z2 to (0,1,0) respectively.

g. Set the Angular Velocity to 0.

h. Under Translation Velocity:

i. Set Vx to 0.

ii. For Vy, select expression from the drop-down list, and enter the contents of expression-2:

iii. Set Vz to 0.

9. Define a new fluid boundary condition for the top ring of the sidewall and set its properties.

Setup → Fluid Boundary Conditions New...

a. Change the Name to Ringtop.

b. Set the Type to Wall.

c. Set the Boundary Zone to ringtop-sidewall.

d. Under Wall Condition, set the Wall Velocity to Moving.

e. Under First Point of Axis, set the X1, Y1, and Z1 to (0,0,0) respectively.

f. Under Second Point of Axis, set the X2, Y2, and Z2 to (0,1,0) respectively.

g. Set the Angular Velocity to 0.

h. Under Translation Velocity:

i. Set Vx to 0.

<!-- page: 706 -->

ii. For Vy, select expression from the drop-down list, and enter the contents of expression-1:

iii. Set Vz to 0.

#### 4.2.2.7. Interface Boundary Conditions

Here, you will define the conditions at the interface boundaries.

1. Create a new interface boundary condition between the sidewall and the carcass.

Setup → Interface Boundary Conditions New...

a. Set the Name to Int_carcass_sidewall.

b. Set the Type to Fluid-Fluid.

c. Set the Interface Zone to sidewall-carcass.

2. Create a new interface boundary condition between the sidewall and the belts. Setup → Interface Boundary Conditions New... a. Set the Name to Int_sidewall_belts. b. Set the Type to Fluid-Fluid. c. Set the Interface Zone to belts-sidewall.

3. Create a new interface boundary condition between the sidewall and the tread.

Setup → Interface Boundary Conditions New...

a. Set the Name to Int_sidewall_tread.

b. Set the Type to Fluid-Fluid.

c. Set the Interface Zone to tread-sidewall.

4. Create a new interface boundary condition between the belts and the tread.

Setup → Interface Boundary Conditions New...

a. Set the Name to Int_belts_tread.

b. Set the Type to Fluid-Fluid.

<!-- page: 707 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p707_820.jpg)

c. Set the Interface Zone to belts-tread.

#### 4.2.2.8. Contact Boundary Conditions

Here, you will define various contact boundary conditions for the simulation.

1. Define contact boundary conditions at the first moving mold contact-with-moving-mold-1.

**Setup → Contact Boundary Conditions → contact-with-moving-mold-1**

a. Change the Name to Sidewall_up.

b. Set the Fluid to Sidewall.

c. Set the Fluid Zone of Contact to outer-sidewall.

d. Set the Mold to Mold-up.

e. For the Mold Zone of Contact, select cup.

f. Set the Penetration Accuracy to 0.001 m.

2. Define contact boundary conditions at the second moving mold contact-with-moving-mold-2.

**Setup → Contact Boundary Conditions → contact-with-moving-mold-2**

a. Change the Name to Tread_up.

b. Set the Fluid to Tread.

c. Set the Fluid Zone of Contact to outer-tread.

d. Set the Mold to Mold-up.

e. For the Mold Zone of Contact, select cup.

f. Set the Penetration Accuracy to 0.001 m.

3. Create a new contact boundary condition for the outer sidewall and the mold.

**Setup → Contact Boundary Conditions New...**

a. Set the Name to Sidewall_down.

b. For the Fluid, select Sidewall.

c. For the Fluid Zone of Contact, select outer-sidewall.

d. For the Mold, select Mold-down.

e. For the Mold Zone of Contact, select cbottom.

f. Set the Penetration Accuracy to 0.001 m.

<!-- page: 708 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p708_821.jpg)

4. Create a new contact boundary condition for the outer tread and the mold.

Setup → Contact Boundary Conditions New...

a. Set the Name to Tread_down.

b. For the Fluid, select Tread.

c. For the Fluid Zone of Contact, select outer-tread.

d. For the Mold, select Mold-down.

e. For the Mold Zone of Contact, select cbottom.

f. Set the Penetration Accuracy to 0.001 m.

#### 4.2.2.9. Mesh Deformations

Define the conditions for the various mesh deformations in the simulation.

1. Define conditions at the existing fluid deformation (fluid-deformation).

Setup → Mesh Deformations → fluid-deformation

a. Change the Name to Carcass.

b. Set the Zones to carcass.

2. Create a new mesh deformation for the sidewall.

Setup → Mesh Deformations New...

a. Set the Name to Sidewall. b. For the Type, select Lagrangian. c. For the Zones, select sidewall.

3. Create a new mesh deformation for the belts.

Setup → Mesh Deformations New...

a. Set the Name to Belts.

b. For the Type, select Lagrangian.

c. For the Zones, select belts.

4. Create a new mesh deformation for the tread.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p708_822.jpg)

Setup → Mesh Deformations

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p708_823.jpg)

New...

<!-- page: 709 -->

a. Set the Name to Tread.

b. For the Type, select Lagrangian.

c. For the Zones, select tread.

#### 4.2.2.10. Adaptive Meshing

Here, you will set various adaptive meshing criteria.

**Setup → Adaptive Meshing**

1. Under the main properties for Adaptive Meshing, disable the Mapping feature.

2. Edit the existing adaptive meshing condition (condition-1).

a. Change the Name to condition-carcass.

b. For the Zones, select carcass.

c. Under Condition on Mesh Quality, set the Size to 0.01 m.

d. Disable the Condition on Contact by clearing the Enabled check box.

3. Create a new adaptive meshing condition for the sidewall.

Setup → Adaptive Meshing → Conditions New...

a. Set the Name to condition-sidewall.

b. For the Zones, select sidewall.

c. Enable the Condition on Mesh Quality by checking the Enabled check box, and set the Size to 0.01 m.

4. Create a new adaptive meshing condition for the belts.

Setup → Adaptive Meshing → Conditions New...

a. Set the Name to condition-belts.

b. For the Zones, select belts.

c. Enable the Condition on Mesh Quality by checking the Enabled check box, and set the Size to 0.01 m.

5. Create a new adaptive meshing condition for the tread.

Setup → Adaptive Meshing → Conditions New...

a. Set the Name to condition-tread.

<!-- page: 710 -->

b. For the Zones, select tread.

c. Enable the Condition on Mesh Quality by checking the Enabled check box, and set the Size to 0.01 m.

#### 4.2.2.11. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define specific solution methods.

**Solution → Methods**

Under Contact Parameters, set the Element Dilitation to User value, and set the User Dilitation to 1e-5 m.

2. Define any calculation activities.

**Solution → Calculation Activities**

Set the Number of Processors to 5.

**3. Run the calculations.**

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate.

With the current mesh, the calculation requires approximately one hour, and about 130 time steps are needed until completion.

#### 4.2.2.12. Postprocessing

Figure 4.7: Progression of the Assembly Shape (p. 691),displays a sequence of snapshots of the assembly at several instants during shaping of the toroidal pre-tire until final shaping in the mold achieved at time t=6 s. Carcass, sidewall and tread are displayed in grey, orange and green, respectively. The reinforcement belts are not visible since they are located under the tread.

<!-- page: 711 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.7%20Progression%20of%20the%20Assembly%20Shape.jpg)

Figure 4.7: Progression of the Assembly Shape

The shape of the assembly at various time steps during the simulation from the cylindrical assembly to the final tire (the mold is not displayed). The four layers presently considered are the carcass (grey), the sidewalls (orange), the reinforcement belts (blue – not displayed) and the tread (green).

Figure 4.8: Cross Section of the Final Tire Assembly (p. 691) displays a cross section in the final tire, where you also see the location and the final shape of the reinforcement belts shown in blue.

**Figure 4.8: Cross Section of the Final Tire Assembly**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p711_825.jpg)

<!-- page: 712 -->

The assembly tire shape at the end of the molding phase with a cross-section through the several layers. The four layers shown are the carcass (grey), the sidewalls (orange), the reinforcement belts (blue) and the tread (green).

Figure 4.9: Inspecting the Carcass and Belts (p. 692) displays the configuration of the fabric cords and of the reinforcement cords on a quarter of the tire upon molding completion. Figure 4.9: Inspecting the Carcass and Belts (p. 692) (a) shows a few cords in the carcass and in the reinforcement belts. The lines suggesting the cords have been created as surface streamlines obtained by integrating the anisotropy vector. It is important here to understand that these lines are not actual cords. A macroscopic model is used for predicting the orientations of cords, and these lines are only a sampling out of a continuum. Figure 4.9: Inspecting the Carcass and Belts (p. 692) (b) displays the relative angle between both sets of cords embedded in the reinforcement belts. It is obtained from the scalar product between two vectors a and b:

$$ \cos ( a , b ) = { \frac { { \underline { { a } } } \cdot { \underline { { b } } } } { \| { \underline { { a } } } \| \| { \underline { { b } } } \| } }\tag{4.1} $$

In the initial configuration of the assembly, the reinforcement cords embedded in the belts have a relative angle of $8 0 ^ { \circ } .$ Upon completion of molding, the relative angle exhibits a distribution ranging between $4 6 ^ { \circ }$ and $6 2 ^ { \circ } .$ A non-uniform pantographing has occurred, which originates from the deformation undergone by the belts. In particular, the diameter increase naturally leads to a reduction of the angle between the sets of cords. The slightly rugged aspect of the distribution of relative angle displayed in Figure 4.9: Inspecting the Carcass and Belts (p. 692) (b) is a consequence of the moderate discretization that was selected for the purpose of limiting the calculation time.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.9%20Inspecting%20the%20Carcass%20and%20Belts.jpg)

Figure 4.9: Inspecting the Carcass and Belts

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p712_827.jpg)

Fabric cords in the carcass and reinforcement cords in the belts (a). Relative angle between both sets of reinforcement cords in the belts (b). For clarity, the carcass (grey) and sidewalls (orange) are shown as well as the tread (transparent green).

### 4.3. 3D Non-isothermal Flow with a Non-conformal Mesh

This example is divided into the following sections:

4.3.1. Problem Description

4.3.2. Setup and Solution

<!-- page: 713 -->

#### 4.3.1. Problem Description

This example illustrates a non-isothermal flow of a Newtonian liquid using a non-conformal mesh technique. This technique allows you to create a connected simulation domain out of geometrically coincident but disconnected parts. This approach facilitates the meshing of the geometry as different parts can be meshed independently.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.10%20Sub-domains%20for%20the%203D%20Non-conformal%20Mesh.jpg)

Figure 4.10: Sub-domains for the 3D Non-conformal Mesh

The geometry representing the three-dimensional calculation domain is depicted in Figure 4.10: Subdomains for the 3D Non-conformal Mesh (p. 693) and consists of two disconnected sub-domains: the predie (in blue) and the die (in orange).

<!-- page: 714 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.11%20Boundaries%20for%20the%203D%20Non-conformal%20Mesh.jpg)

Figure 4.11: Boundaries for the 3D Non-conformal Mesh

The different named selections and boundaries are shown in Figure 4.11: Boundaries for the 3D Non-conformal Mesh (p. 694). The inlet is dark blue, the wall is light blue, the predieexit is yellow, the wall2 boundary is light orange, the dieexit in green, and the mesh is visible on dieentry Note that zone and boundary names are intuitive, and this helps for setting up the case.

<!-- page: 715 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.12%20Non-conformal%20Mesh%20on%20the%20Exit%20of%20the%20Predie%20and%20on%20th.jpg)

Figure 4.12: Non-conformal Mesh on the Exit of the Predie and on the Entry of the Die

Figure 4.12: Non-conformal Mesh on the Exit of the Predie and on the Entry of the Die (p. 695) displays the mesh on the exit of the predie (in yellow) and on the entry of the die (in thick blue), clearly demonstrating a non-conformal nature.

A flow rate Q is imposed at the inlet, no slip conditions are applied on the predie and die walls, an outlet is defined on the die outlet.

With SI units, the following numerical values are selected for the various data involved. A flow rate of $3 1 0 ^ { - 6 } \mathrm { m } ^ { 3 } / \mathrm { s }$ is imposed at the inlet. A temperature of 373.15 K is imposed at the inlet and along the wall of the predie. A heat flux by convection is imposed along the wall of the die with a transfer coefficient of 50 W/m^2 K and a convection temperature of 353.15 K. A vanishing velocity is imposed along the walls of the predie and the die. The temperature is initialized to 373.15 K on the whole calculation domain.

#### 4.3.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

4.3.2.1. Preparation

4.3.2.2. Mesh

4.3.2.3. Simulation Settings

4.3.2.4. Materials

4.3.2.5. Cell Zones

4.3.2.6. Boundary Conditions

4.3.2.7. Solution Settings

4.3.2.8. Postprocessing

<!-- page: 716 -->

#### 4.3.2.1. Preparation

To prepare for running this example:

1. Download the nonconformal3D.zip file .

2. Unzip nonconformal3D.zip to your working directory.

The file, nonconformal3D.poly, can be found in the folder.

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

#### 4.3.2.2. Mesh

Read in the mesh file.

**Setup → Read → Mesh...**

#### 4.3.2.3. Simulation Settings

For this example, choose a simulation template for internal flow. When using a template, the Fluent Materials Processing workspace creates a skeleton based on your choice, so that usually you only need to fill in the few fields. Typically, fluid material data need to be provided. Cell zones must be defined, boundary conditions must be assigned, and the calculation of derived quantities must be activated as appropriate. Eventually, solver options have to be selected before running the calculation.

**Setup → Simulation → Use Template...**

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

1. Set the Type to Internal Flow.

2. Enable the Thermal option.

3. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

#### 4.3.2.4. Materials

Define the material properties for the fluid.

**Setup → Materials → fluid**

1. Expand the Density Law in the properties view.

2. Set the Density to 1000 kg/m3.

3. Expand the Thermal Properties in the properties view.

4. Set the Thermal Conductivity coefficient K to 0.75 W/(m K).

<!-- page: 717 -->

5. Set the Heat Capacity per Unit Mass coefficient Cp to 2.5 J/(kg K).

6. Expand the Viscosity Law in the properties view.

7. Set the Viscosity constant value to 200 Pa s.

#### 4.3.2.5. Cell Zones

Define the cell zone properties for the fluid-zone.

**Setup → Cell Zones → fluid-zone**

1. Set the Zones to include predie.

Define the cell zone properties for a new fluid cell zone fluid-zone-1 (added using the Ribbon).

**Setup → Cell Zones → Cell zone → New → Fluid zone**

1. Set the Zones to include die.

2. Set the Fluid Material(s) to fluid.

#### 4.3.2.6. Boundary Conditions

Define the conditions for the various boundaries in the simulation.

1. Define conditions at the inlet.

**Setup → Fluid Boundary Conditions → inlet**

a. Set the Boundary Zone to inlet.

b. Set the Flow Specification to Volume flow.

c. Set the Volume flow rate to 3e-6 m3/s.

d. Set the Temperature to 373.15 K.

2. Define conditions at the outlet.

**Setup → Fluid Boundary Conditions → outlet**

a. Set the Boundary Zone to outlet.

3. Define conditions at the wall.

**Setup → Fluid Boundary Conditions → wall**

a. Set the Boundary Zone to wall.

b. Set the Thermal Condition to Temperature.

c. Set the Temperature to 373.15 K.

<!-- page: 718 -->

4. Add a new fluid boundary condition wall-1 (using the Ribbon).

一 Setup → Boundary Conditions → Fluid → New → Wall

a. Set the Boundary Zone to wall2.

b. Set the Thermal Condition to Heat flux and convection.

c. Set the Heat Transfer Coefficient to 50 $\mathsf{W}/(\mathsf{m}^2 \mathsf{K})$

d. Set the Convection Temperature to 353.15 K.

5. Add a new interface fluid-fluid-1 (using the Ribbon).

一 Setup → Boundary Conditions → Interface → New → Fluid-Fluid (non-conformal)

a. Set the Cell Zone 1 to fluid-zone.

b. Set the Boundary Zone 1 to predieexit.

c. Set the Cell Zone 2 to fluid-zone-1.

d. Set the Boundary Zone 2 to dieentry.

#### 4.3.2.7. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define the initial temperature.

**Solution → Temperature Initializations → temperature-in-fluid-zone**

a. Set the Cell Zones to fluid-zone.

b. Set the coefficient A to 373.15 K.

2. Add a new initial temperature initial-temperature-1 (using the Ribbon).

**Solution → Initializations → Initialize Temperature → New**

a. Keep the name as initial-temperature-1

b. Set the Cell Zones to fluid-zone-1.

c. Set the coefficient A to 373.15 K.

3. Define any derived quantities.

**Solution → Derived Quantities**

a. Review the pre-selected derived quantities.

b. Select any other quantities that are of interest.

<!-- page: 719 -->

4. Check the solution methods.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p719_831.jpg)

**Solution → Methods**

a. Make sure that the Upwinding in Energy Equation option is enabled.

5. Define any calculation activities.

**Solution → Calculation Activities**

a. Set the Number of Processors to 4.

b. For Convergence Strategies, keep the default settings.

6. Run the calculations.

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate.

#### 4.3.2.8. Postprocessing

In this example, it is assumed that you are already familiar the graphical analysis tools of the workspace.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.13%20Velocity%20Contours%20in%20the%20X=0%20Plane.jpg)

Figure 4.13: Velocity Contours in the X=0 Plane

<!-- page: 720 -->

Figure 4.13: Velocity Contours in the X=0 Plane (p. 699) displays contours of the velocity magnitude in the center of the die

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.14%20Temperature%20Contours%20in%20the%20X=0%20Plane%20·p.%20700·%20shows%20t.jpg)

Figure 4.14: Temperature Contours in the X=0 Plane (p. 700) shows temperature contours on the same cutting plane. It can be observed that the velocity and the temperature are continuous through the non-conformal interface.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.15%20Velocity%20Vectors%20in%20the%20X=0%20Plane.jpg)

Figure 4.15: Velocity Vectors in the X=0 Plane

<!-- page: 721 -->

Figure 4.15: Velocity Vectors in the X=0 Plane (p. 700) displays velocity vectors. Again, note that the non-conforming mesh has no visible impact on the velocity field.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.16%20ROOT_PRESSURE%20Contours%20in%20the%20X=0%20Plane.jpg)

Figure 4.16: ROOT_PRESSURE Contours in the X=0 Plane

Figure 4.16: ROOT_PRESSURE Contours in the X=0 Plane (p. 701) displays the pressure. As there are two defined fluid zones, there are two PRESSURE fields, one for the predie and a second for the die. The ROOT_PRESSURE field is an assembly of these two fields. A pressure overshoot along the border of the actual predie exit is an expected result, as well as the small pressure undershoot along the edge of the die entry.

<!-- page: 722 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.17%20CONTACT_V%20Contours%20on%20the%20predieexit%20Boundary.jpg)

Figure 4.17: CONTACT_V Contours on the predieexit Boundary

Eventually, Figure 4.17: CONTACT_V Contours on the predieexit Boundary (p. 702) shows that the portion of the predie exit that is overlapped by the die entry, whose border is visible in black, is actually seen in contact. The nodes not belonging to that portion of the boundary receive a vanishing velocity condition as can be seen in Figure 4.18: Velocity Contours on the predieexit Boundary (p. 703)

<!-- page: 723 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.18%20Velocity%20Contours%20on%20the%20predieexit%20Boundary.jpg)

Figure 4.18: Velocity Contours on the predieexit Boundary

### 4.4. Extrusion of a Foamed Profile

This example is divided into the following sections:

4.4.1. Problem Description

4.4.2. Setup and Solution

#### 4.4.1. Problem Description

Foamed polyethylene is extruded to obtain very light insulation parts. Polyethylene with dissolved gas enters through the inlet section and flows through the converging section and the die land. Next, throughout the extrudate, the material is free to deform. The physical foaming process occurs as soon as the mixture leaves the die or at least when the pressure is low enough for allowing the gas bubbles to grow and the dissolved gas to migrate towards the microscopic bubbles.

The Arefmanesh model ([1] (p. 713)) is used for predicting the bubble growth. The model assumes a purely viscous material, and that the time scale of gas diffusion is longer than that of bubble expansion. The model is such that all physics is lumped in a single transport equation that dictates the bubble radius R:

$$ \frac { d R } { d t }   =   b R ^ { \frac { \alpha - 1 } { a } }   \left\{ \frac { ( p _ { g }   -   p ) R   -   2 \Gamma } { 4 \mu } \right\} ^ { \frac { 1 } { \alpha } }\tag{4.2} $$

<!-- page: 724 -->

where $p _ { \mathbf { \mathrm { { g } } } }$ is the gas pressure and p is the matrix pressure. The parameter may play the role of surface tension and hence prevent a possibly infinite bubble growth. The quantity is a macroscopic viscosity of the foam. The power index a may add some non-linearities to the model but is set to 1 in this example. Eventually, parameter b is a booster if the foaming is not as large as expected: it is also set to 1 in this example.

On the other hand, the density $\rho$ of the mixture is given by:

$$ \rho { = } \frac { \rho _ { p } } { 1 { + } \frac { 4 } { 3 } N { \pi } { \cal R } ^ { 3 } }\tag{4.3} $$

where $\rho _ { \rho }$ is the density of the polymer matrix (without blowing agent, that is, with R equivalent to 0), and N is the number of cells per unit volume of gas/polymer mixture. Also, while foaming progresses, the macroscopic viscosity of our mixture decreases since the volume increase results only from gas expansion. Hence, with the bubble growth, the workspace assumes that the zero-shear viscosity of the mixture decreases in the same way as the density:

$$ \eta _ { _ { 0 } } { = } \frac { \eta _ { _ { p 0 } } } { 1 { + } \frac { 4 } { 3 } N \pi R ^ { 3 } }\tag{4.4} $$

where $\eta _ { p 0 }$ is the zero-shear viscosity of the polymer matrix (without blowing agent, that is, with R equivalent to 0).

The model does not necessarily predict an equilibrium bubble size: gas pressure decreases with increasing bubble radius but does not vanish. In actual cases, however, bubbles do not grow infinitely, since only a finite supply of gas is available for their growth, and bubbles attain equilibrium once the gas gets depleted in the polymer. Also, surface tension may eventually dominate over the remaining gas pressure.

In this example, this model is to be used for the determination of die lips shape used for the extrusion of foamed profiles. For this, a 3D profile is considered and is displayed in Figure 4.19: Required Extrudate Profile (p. 705). The objective is to calculate the die shape lips which will enable the extrusion of the required profile. The primary ingredient of the present example is physical foaming. In such an extrusion flow process, gas is dissolved in the polymer matrix, and will start to expand as soon as the polymer leaves the die, or at least as soon as the pressure in the polymer is low enough for the gas bubbles to expand. In order to achieve this, die lands are usually very short.

<!-- page: 725 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.19%20Required%20Extrudate%20Profile.jpg)

Figure 4.19: Required Extrudate Profile

Figure 4.20: Calculation Domain and Boundaries (p. 706) illustrates the initial computational domain. It consists of two subdomains, a short subdomain for the die land and a long subdomain for the extrudate. Four boundaries are considered: the inlet, the die wall, the extrudate surface and the exit of the calculation domain. The corresponding boundary conditions are a volumetric flow rate of 1.4e-5 $\mathrm { m } ^ { 3 }$ /s at the inlet, partial slipping along the die wall and obeying Navier's law with a coefficient of 1e7 $\mathsf { k g } / \mathsf { m } ^ { 2 }$ s, free surface conditions on the extrudate surface, and vanishing forces at the exit. Additional geometric information can be useful: the box surrounding the entire computational domain has the dimensions 80.5 mm x 50 mm x 212 mm, the length of the die land is 12 mm, the depth of the left- and right-hand grooves are 12 mm and 9.5 mm, respectively, while the width of the three horns are from left to right of 11 mm, 12 mm, and 12 mm.

Since physical foaming is being considered, a mixture of a polymer matrix and a (massless) blowing agent or gas is also to be considered. The viscosity $\eta _ { p }$ of the polymer matrix obeys the Bird-Carreau law given by

$$ \eta _ { p } ( \dot { \gamma } )   =   \eta _ { p 0 } \big [ 1   +   ( \lambda \dot { \gamma } ) ^ { 2 } \big ] ^ { \frac { n - 1 } { 2 } }\tag{4.5} $$

where $\eta _ { p 0 } = 1 7 4 5 0$ Pa s, = 1 s and n = 0.45. Also, the density ρ of the polymer matrix is $\rho _ { \mathsf { p } }$ $920\ kg/m ^3.$ Physical foaming originates from the inflation of a sufficiently large number of initially tiny gas bubbles under a pressure higher than the surrounding pressure in the matrix. One can assume that 2000 gas bubbles with an initial radius of 0.027 mm are injected into each volume unit $( \mathsf { m m } ^ { 3 } )$ of the matrix (leading to the initial astronomic number of 2e12 cells per $\mathbf { m } ^ { 3 } )$

<!-- page: 726 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.20%20Calculation%20Domain%20and%20Boundaries.jpg)

Figure 4.20: Calculation Domain and Boundaries

This example uses the Extrusion template, with the goal set to Determine die lip shape, in order to generate most of the objects needed for the simulation. For the fluid material, you should specify the density and the viscosity law of the polymer matrix, in addition to the foaming properties described above (initial gas radius, initial gas pressure, number of cells, etc.).

Initially, for the fluid zone, you specify the fluid domain and activate the foaming.

Next, you specify the boundary conditions as for any extrusion simulation. Note that you should also provide the initial bubble radius at the inlet condition. In the extrudate-exit object, all the edges have already been fixed (as an effect of the template's goal (of determining the die lip shape).

From there, you must update data for the mesh deformations (for the constant die section and extrudate) and delete the adaptive-die-section object (created by the template, but not required in this example).

Lastly, you should also activate the convergence strategies in order to handle all non-linearities present in this simulation: free surfaces and moving interfaces, viscosity and slip, and foaming.

#### 4.4.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

4.4.2.1. Preparation

4.4.2.2. Mesh

4.4.2.3. Simulation Settings

4.4.2.4. Materials

4.4.2.5. Cell Zones

<!-- page: 727 -->

4.4.2.6. Boundary Conditions

4.4.2.7. Mesh Deformations

4.4.2.8. Solution Settings

4.4.2.9. Postprocessing

#### 4.4.2.1. Preparation

To prepare for running this example:

1. Download the foamed_profile.zip file .

2. Unzip foamed_profile.zip to your working directory.

The mesh file, foamed_profile.poly, can be found in the folder.

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

#### 4.4.2.2. Mesh

Read in the mesh file.

**Setup → Read → Mesh...**

#### 4.4.2.3. Simulation Settings

For this example, choose a simulation template for extrusion. When using a template, the Fluent Materials Processing workspace creates a skeleton based on your choice, so that usually you only need to fill in the few fields. Typically, fluid material data need to be provided. Cell zones must be defined, boundary conditions must be assigned, and the calculation of derived quantities must be activated as appropriate. Eventually, solver options have to be selected before running the calculation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p727_840.jpg)

**H Setup → Simulation → Use Template...**

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

1. Set the Type to Extrusion.

2. Set the Goal to Determine die lip shape.

3. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

#### 4.4.2.4. Materials

Define the material properties for the fluid.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p727_841.jpg)

Setup → Materials → fluid

<!-- page: 728 -->

1. Expand the Density Law in the properties view.

2. Set the Density to 920 kg/m3.

3. Expand the Viscosity Law in the properties view.

4. Set the Shear Rate Dependence to Bird-Carreau.

5. Set the Zero Shear Viscosity to 17450 Pa s.

6. Set the Time Constant to 1 s.

7. Set the Power Law Index to 0.45.

8. Expand the Foaming Properties in the properties view.

9. Set the Initial Bubble Radius to 2.7e-5 m.

10. Set the Initial Gas Pressure to 2e5 Pa.

11. Set the Number of Cells per Unit Volume to 2e12.

12. Set the Surface Tension to 0.03 N/m.

13. Set the Viscosity to 500 Pa s.

#### 4.4.2.5. Cell Zones

Define the cell zone properties for the fluid-zone.

**Setup → Cell Zones → fluid-zone**

1. Set the Zones to include die and extrudate.

2. Under Foaming, click the Activation check box.

#### 4.4.2.6. Boundary Conditions

Define the conditions for the various boundaries in the simulation.

1. Define conditions at the extrudate-exit.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p728_842.jpg)

**Setup → Fluid Boundary Conditions → extrudate-exit**

a. Set the Boundary Zone to exit.

2. Define conditions at the free-surface.

**Setup → Fluid Boundary Conditions → free-surface**

a. Set the Boundary Zone to freesurf.

b. Set the Fixed Part to wall (the attachment line of the free surface).

<!-- page: 729 -->

3. Define conditions at the inlet.

**Setup → Fluid Boundary Conditions → inlet**

a. Set the Boundary Zone to inlet.

b. Set the Flow Specification to Volume flow.

c. Set the Volume flow rate to 1.4e-5 m3/s.

d. Set the Bubble Radius to 2.7e-5 m.

4. Define conditions at the wall.

**Setup → Fluid Boundary Conditions → wall**

a. Set the Boundary Zone to wall.

b. Set the Slip Specification to Partial Slip.

c. Set the Friction Coefficient to 1e7 kg/m2 s.

#### 4.4.2.7. Mesh Deformations

Define the conditions for the various mesh deformations in the simulation, that is, the constant die section and the extrudate. But first, the extra mesh deformation for the adaptive die section can be removed from the set up.

1. Remove the extra mesh deformation object.

**Setup → Mesh Deformations → adaptive-die-section**

Click the Delete button to remove this particular mesh deformation.

2. Set the conditions for the constant die section.

**Setup → Mesh Deformations → constant-die-section**

a. Set the Zones to die.

b. Set the Inlet Section to inlet.

c. Set the Outlet Section to extrudate-die (the interface between the die and the extrudate zones).

3. Set the conditions for the extrudate.

Setup → Mesh Deformations → extrudate

a. Set the Zones to extrudate.

b. Set the Inlet Section to extrudate-die.

<!-- page: 730 -->

**c. Set the Outlet Section to exit.**

#### 4.4.2.8. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define any derived quantities.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p730_843.jpg)

**Solution → Derived Quantities**

a. Review the pre-selected derived quantities.

b. Select any other quantities that are of interest.

2. Define any calculation activities.

**Solution → Calculation Activities**

a. Enable the Use Double-Precision Buffer option.

b. Under Continuation Controls, set the Minimum Step Size to 0.0001, the Maximum Step Size to 0.1, and the Maximum Number of Steps to 30.

c. Under Convergence Strategies, select Free Surfaces and Moving Interfaces, Viscosity and Slip, and Foaming.

**3. Run the calculations.**

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate. With the current mesh, the calculation requires approximately one hour, and fourteen continuation steps until completion.

#### 4.4.2.9. Postprocessing

With the help of convergence strategies, the calculation of the solution is relatively standard.

Figure 4.21: Die Lip Shape Determination for the Foamed Material (p. 711) displays the shape of the die lips that would be needed for extruding the desired extrudate profile for the foamed material. At first, you can see that the cross section of the die is significantly smaller than the initial section; the ratio of area cross sections is of about 1 to 7. This is a consequence of the foaming which essentially occurs after the material has exited the die. As expected, sharp angles are suggested in order to obtain the re-entrant corners of the profile. Also, you can observe the large cross-sections needed for obtaining the three horns of the profile. This is expected, since the average velocity in these regions is rather low. Of course, the calculated profile must be interpreted within the light of the selected rheological model and the slipping boundary conditions.

<!-- page: 731 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.21%20Die%20Lip%20Shape%20Determination%20for%20the%20Foamed%20Material.jpg)

Figure 4.21: Die Lip Shape Determination for the Foamed Material

In Figure 4.21: Die Lip Shape Determination for the Foamed Material (p. 711), the die profile is black while the required extrudate profile is blue.

Another instructive result may be seen in Figure 4.22: Die Lip Shape Determination for the Foamed Material (Velocity Distribution) (p. 711) that displays the velocity distribution on the boundary of the computational domain as obtained at the end of the continuation scheme. As can be seen, the magnitude of the velocity is significantly larger for the foamed material (exit section of the extrudate) than for the dense material (inlet section of the die); in particular, the maximum value of the velocity is of about 0.14 m/s.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.22%20Die%20Lip%20Shape%20Determination%20for%20the%20Foamed%20Material%20·V.jpg)

Figure 4.22: Die Lip Shape Determination for the Foamed Material (Velocity Distribution)

You can also examine the other calculated quantities. The first quantity is the bubble radius, which is displayed in Figure 4.23: Die Lip Shape Determination for the Foamed Material (Bubble Radius Distribution) (p. 712). As can be seen, the bubble radius increases from 0.027 mm (the value at the inlet) until approximately 0.22 mm at the exit of the calculation domain. In fact, the bubble radius

<!-- page: 732 -->

exhibits a non-uniform distribution at the exit of the computational domain, ranging from approximately 0.16 to 0.22 mm, with an area-average value of about 0.17 mm. As suggested in Figure 4.22: Die Lip Shape Determination for the Foamed Material (Velocity Distribution) (p. 711), you can observe that the largest bubbles are found close to the three horns of the profile. Indeed, the long residence time of particles flowing in those regions allows for the significant growth of the bubbles.

This significant change of bubble radius is obviously accompanied by a visible change in the density of the foamed material. This is visible in Figure 4.24: Die Lip Shape Determination for the Foamed Material (Density Distribution) (p. 713) that displays the distribution of the density on the boundary of the domain. At the entry, you can identify the value of $790\ kg/m ^3)$ , while at the exit there is the density ranging between 10 and $2 5 \mathrm { k g / m } ^ { 3 }$ with an average value of $22.5\ kg/m ^3.$ . The density ratio of the dense material to that of the foamed material is around 35. The calculation suggests that the bubble growth will cease beyond some distance with respect to the die exit. In actual industrial process, the limited amount of available foaming gas as well as thermal effects will obviously play a further role in bound the foaming.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.23%20Die%20Lip%20Shape%20Determination%20for%20the%20Foamed%20Material%20·B.jpg)

Figure 4.23: Die Lip Shape Determination for the Foamed Material (Bubble Radius Distribution)

<!-- page: 733 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.24%20Die%20Lip%20Shape%20Determination%20for%20the%20Foamed%20Material%20·D.jpg)

Figure 4.24: Die Lip Shape Determination for the Foamed Material (Density Distribution)

**References**

[1] A. Arefmanesh, S. G. Advani, and E. E. Michaelides. “A numerical study of bubble growth during low pressure structural foam molding process”. Polym. Eng. Sci.. 30. 1330–1337. 1990.

### 4.5. Filling of a Sample

This example is divided into the following sections:

4.5.1. Problem Description

4.5.2. Setup and Solution

#### 4.5.1. Problem Description

This example demonstrates the simulation of the isothermal filling of a simple 2D part using the Volume of Fluid (VOF) technique. As a reminder, this technique offers a means of simulating a fluid flow with one or several free surfaces and is popular for injection and filling-type problems. The VOF technique uses a time-dependent approach, which is applied on a fixed mesh, that is, the kinematic condition is not tracked, and the simulation domain is not deformed or remeshed.

Theoretically, a drawback of such a technique is that the location where the zero-force condition is applied does not correspond to a region on which natural boundary conditions apply. Consequently, additional approximations are required, beyond those typically employed as part of the finite element method. Because of the explicit nature of VOF algorithms, a so-called Courant type of limitation always occurs, and the time step is limited to a fraction of the time it takes to transport information through an individual element (or cell). It is common to require hundreds of time steps to compute an entire simulation. Because each of these time steps are performed on a fixed domain with an inexpensive

<!-- page: 734 -->

numerical technique, a VOF model can still require less CPU time than a simulation involving moving or deforming fluid domain, such as the Arbitrary Lagrangian-Eulerian (ALE) approach. The VOF model implemented here is intrinsically more robust than the ALE approach when modeling free surfaces that merge, separate, or are convoluted, and allows you to simulate problems that a deformationbased technique simply could not attack (for example, a complex cavity filling).

The volume of fluid method tracks a liquid fluid on a domain using material property variable, namely the fluid fraction. This variable is used to identify where the fluid is present, and is governed by a transport equation.

In the current example, consider the following material properties for the polymer, with $\rho = 1 0 0 0$ $\mathrm{kg/m^{3}} ; \eta = 1000$ Pa s. Inertia is taken into account. The geometry (see Figure 4.25: Geometry of the Test Sample (p. 714)) is similar to a test sample generally used in traction tests. The width is 2cm and the total length is 20.5 cm. The cavity is empty at the start of the simulation. The inlet of the computation domain is Boundary1 with a volume flow of $1.5\mathrm{e}-04\mathrm{~m}^{3}/\mathrm{s}$ is imposed. The outlet is Boundary4 where a zero pressure is applied: it corresponds to a vent from where the air escapes from the cavity in the actual process (but not simulated) and from where some polymer will escape in the last stage of filling. The walls are defined by Boundary2 and Boundary3 where one can assume no slippage along the walls. The filling of the sample should last less than 20 seconds. The simulation will stop as soon as the cavity is filled.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.25%20Geometry%20of%20the%20Test%20Sample.jpg)

Figure 4.25: Geometry of the Test Sample

#### 4.5.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

4.5.2.1. Preparation 4.5.2.2. Mesh 4.5.2.3. Simulation Settings 4.5.2.4. Materials 4.5.2.5. Cell Zones 4.5.2.6. Boundary Conditions 4.5.2.7. Solution Settings 4.5.2.8. Postprocessing

<!-- page: 735 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p735_849.jpg)

#### 4.5.2.1. Preparation

To prepare for running this example:

1. Download the filling_sample.zip file .

2. Unzip filling_sample.zip to your working directory.

The file, filling_sample.msh, can be found in the folder.

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

#### 4.5.2.2. Mesh

Read in the mesh file.

**Setup → Read → Mesh...**

When reading the mesh file, the Define Mesh Unit dialog box appears where you can set the Mesh Length Unit to cm. Click Accept to apply the new setting and dismiss the dialog box.

#### 4.5.2.3. Simulation Settings

For this example, choose a simulation template for filling. When using a template, the Fluent Materials Processing workspace creates a skeleton based on your choice, so that usually you only need to fill in the few fields. When using the template, you will note that under the General properties, the Calculation Type has been set to Volume of Fluid. To fulfill the setup, fluid material data must be provided, cell zones must be defined, and boundary conditions must be assigned. Eventually, solver options have to be selected before running the calculation.

**100014 Setup → Simulation → Use Template...**

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

1. Set the Type to Filling.

2. Set the Number of Inlets to 1.

3. Set the Number of Vents to 1.

4. Set the Duration to 20 s.

5. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

#### 4.5.2.4. Materials

Define the material properties for the fluid.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p735_850.jpg)

Setup → Materials → fluid

<!-- page: 736 -->

1. Expand the Density Law in the properties view.

2. Set the Density to 1000 kg/m3.

3. Expand the Viscosity Law in the properties view.

4. Set the Viscosity (of the Constant Law) to 1000 Pa s.

#### 4.5.2.5. Cell Zones

Define the cell zone properties for the fluid-zone.

**Setup → Cell Zones → fluid-zone**

1. Set the Zones to include subdomain1 and subdomain2.

#### 4.5.2.6. Boundary Conditions

Define the conditions for the various boundaries in the simulation.

1. Define conditions at the inlet.

**Setup → Fluid Boundary Conditions → inlet**

a. Set the Boundary Zone to boundary1.

b. Set the Flow Specification to Volume flow.

c. Set the Volume flow rate to 1.5e-4 m3/s.

2. Define conditions at the vent.

**Setup → Fluid Boundary Conditions → vent**

a. Set the Boundary Zone to boundary4.

3. Define conditions at the wall.

Setup → Fluid Boundary Conditions → wall

a. Set the Boundary Zone to boundary2-subdomain1, boundary2-subdomain2, boundary3- subdomain1, and boundary3-subdomain2.

#### 4.5.2.7. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define any derived quantities.

**Solution → Derived Quantities**

a. Review the pre-selected derived quantities.

<!-- page: 737 -->

b. Select any other quantities that are of interest.

**2. Define any calculation activities.**

**Solution → Calculation Activities**

a. Under Transient Controls, set the Initial Time Step to 0.1 s, the Minimum Time Step to 0.0001 s, the Maximum Time Step to 1 s, the Maximum Number of Steps to 1500, the Accuracy to 0.25, and the Filtering Threshold on Fluid Fraction to 0.1. The Stop Run When Cavity Full option should already be enabled.

**3. Run the calculations.**

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate. With the current mesh, the calculation requires approximately ten minutes, and 500 transient steps until completion.

#### 4.5.2.8. Postprocessing

Figure 4.26: Fluid Fraction Contour (for Time = 0.1, 0.5, 1.0, 2.0, 3.0, 4.0, 5.0, 6.0, and 7.0 seconds) (p. 718) and Figure 4.27: Fluid Fraction Contour (for Time = 8.0, 9.0, 10.0, 11.0, 12.0, 13.0, 14.0, 15.0, and 15.84 seconds) (p. 718) show the progressive filling of the cavity. The time required to fill it up completely is 15.84 s and is coherent with its volume (actually surface) and the imposed flow rate.

<!-- page: 738 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.27%20Fluid%20Fraction%20Contour%20·for%20Time%20=%208.0,%209.0,%2010.0,%2011.jpg)

Figure 4.27: Fluid Fraction Contour (for Time = 8.0, 9.0, 10.0, 11.0, 12.0, 13.0, 14.0, 15.0, and 15.84 seconds)

**FLUID_FRACTION 1.00e+00 5.00e-01 0.00e+00**

<!-- page: 739 -->

### 4.6. 3D Structure Interaction for Die

This example is divided into the following sections:

4.6.1. Problem Description

4.6.2. Setup and Solution

#### 4.6.1. Problem Description

This example illustrates the Fluid Solid Interaction capability of the Fluent Materials Processing workspace by modeling the deformation of an extrusion die. Some dies do indeed deform, especially when extruding thin polymer sheet.

The geometry is depicted in Figure 4.28: Zones (p. 720) and consists of three zones - diechannel for the fluid in the die, extrudate for the free jet and soliddie for the steel die itself.

<!-- page: 740 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.28%20Zones.jpg)

Figure 4.28: Zones

The different boundaries are shown in Figure 4.29: Boundaries (p. 721).

<!-- page: 741 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.29%20Boundaries.jpg)

Figure 4.29: Boundaries

A flow rate Q is imposed at the inlet of the die channel, no slip conditions are applied on the wall of the die channel, an extrudate-exit is defined on the end of the free jet, symmetry conditions are imposed on the vertical and the horizontal planes of symmetry and a free border is defined on the steel die surface.

With SI units, the following numerical values are selected for the various data involved.

A flow rate of $3 \times 10^{-7} m ^3/ s$ is imposed at the inlet.

The viscosity of the Newtonian fluid is 10000 Pa s.

The Young modulus of the steel die is $2 . 1 \times { { 1 0 } ^ { 1 1 } }$ Pa, while its Poisson coefficient is 0.3

<!-- page: 742 -->

Note that there is the assumption that inertia and gravity forces can be neglected.

#### 4.6.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

4.6.2.1. Preparation

4.6.2.2. Mesh

4.6.2.3. Simulation Settings

4.6.2.4. Materials

4.6.2.5. Cell Zones

4.6.2.6. Boundary Conditions

4.6.2.7. Mesh Deformations

4.6.2.8. Solution Settings

4.6.2.9. Postprocessing

#### 4.6.2.1. Preparation

To prepare for running this example:

1. Download the fsi3D.zip file .

2. Unzip fsi3D.zip to your working directory.

The file, fsi3D.msh, can be found in the folder.

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

#### 4.6.2.2. Mesh

Read in the mesh file.

**Setup → Read → Mesh...**

When reading the mesh file, the Define Mesh Unit dialog box appears where you can set the Mesh Length Unit to mm. Click Accept to apply the new setting and dismiss the dialog box.

#### 4.6.2.3. Simulation Settings

For this example, choose a simulation template for extrusion. When using a template, the Fluent Materials Processing workspace creates a skeleton based on your choice, so that usually you only need to fill in the few fields. Typically, fluid material data need to be provided, cell zones must be defined, boundary conditions must be assigned, and the calculation of derived quantities must be activated as appropriate. Eventually, solver options have to be selected before running the calculation.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p742_854.jpg)

Setup → Simulation → Use Template...

<!-- page: 743 -->

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

1. Set the Type to Extrusion.

2. Set the Goal to Predict extrudate shape.

3. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

#### 4.6.2.4. Materials

Define the materials for the simulation.

1. Define the material properties for the fluid.

**Setup → Materials → fluid**

a. Expand the Viscosity Law in the properties view.

b. Set the Viscosity (of the Constant Law) to 10000 Pa s.

2. Add another material from the materials library. In this case, you will use the Ribbon, but you can also use the Outline View context menu or by clicking a button in the Properties View.

**Setup → Materials → Material → New → Import from library**

This displays the Library of Materials dialog box.

a. Set the Family to Miscellaneous.

b. Set the Material to Steel_Solid_300K.

c. Click OK to close the dialog box.

Check the properties for Solid Steel and confirm that under the material's Elastic Properties, the Young Modulus is 2.1e+11 Pa and that the Poisson Coefficient is set to 0.3.

#### 4.6.2.5. Cell Zones

Define cell zone properties for your simulation.

1. Define the cell zone properties for the fluid-zone.

**Setup → Cell Zones → fluid-zone**

Set the Zones to include diechannel and extrudate.

2. Add a new solid cell zone using the Ribbon.

*4 H00 Setup → Cell Zones → Cell zone → New → Solid zone

Set the properties for the new solid cell zone (solid-zone-1)

<!-- page: 744 -->

a. Set the Zones to soliddie.

b. Set the Solid Model to Elastic.

c. Set the Solid Material to Solid Steel.

#### 4.6.2.6. Boundary Conditions

Define the conditions for the various boundaries in the simulation.

1. Define conditions at the extrudate-exit.

**Setup → Fluid Boundary Conditions → extrudate-exit**

a. Set the Boundary Zone to exit.

2. Define conditions at the free-surface.

**Setup → Fluid Boundary Conditions → free-surface**

a. Set the Boundary Zone to freesurface.

b. Set the Fixed Part to soliddie-diechannel (the die channel wall and the interface between the fluid and the steel die).

3. Define conditions at the inlet.

Setup → Fluid Boundary Conditions → inlet

a. Set the Boundary Zone to inlet-diechannel.

b. Set the Flow Specification to Volume flow.

c. Set the Volume flow rate to 3.7e-7 m3/s.

4. Remove the extra wall fluid boundary condition (wall).

**Setup → Fluid Boundary Conditions → wall**

Click the Delete button to remove this particular condition.

5. Define a new fluid boundary condition (symmetry-1, using the Ribbon) and set its properties.

Setup → Boundary Conditions → Fluid → New → Symmetry

Set the properties for the new fluid boundary condition (symmetry-1)

a. Set the Boundary Zone to symmetry1-diechannel, and symmetry1-extrudate.

6. Define a new fluid boundary condition (symmetry-2, using the Ribbon) and set its properties.

NOO Setup → Boundary Conditions → Fluid → New → Symmetry

<!-- page: 745 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p745_855.jpg)

Set the properties for the new fluid boundary condition (symmetry-2)

a. Set the Boundary Zone to symmetry2-diechannel, and symmetry2-extrudate.

7. Define a new solid boundary condition (free-1, using the Ribbon) and set its properties.

Setup → Boundary Conditions → Solid → New → Free

Set the properties for the new solid boundary condition (free-1)

a. Set the Boundary Zone to diesurface.

8. Define a new solid boundary condition (symmetry-1, using the Ribbon) and set its properties.

Setup → Boundary Conditions → Solid → New → Symmetry

Set the properties for the new solid boundary condition (symmetry-1)

a. Set the Boundary Zone to symmetry1-soliddie, and symmetry2-soliddie.

9. Define a new solid boundary condition (normal-displacement-1, using the Ribbon) and set its properties.

Setup → Boundary Conditions → Solid → New → Normal Displacement

Set the properties for the new solid boundary condition (normal-displacement-1)

a. Set the Boundary Zone to inlet-soliddie.

b. Set the Normal Displacement to 0 m.

c. Enable the Allow Non-Zero Tangential Displacement option.

10. Define a new interface boundary condition (fluid-solid-1, using the Ribbon) and set its properties.

Setup → Boundary Conditions → Interface → New → Fluid-Solid (conformal)

Set the properties for the new interface boundary condition (fluid-solid-1)

a. Set the Interface Zone to soliddie-diechannel.

#### 4.6.2.7. Mesh Deformations

Define the conditions for the two mesh deformation regions.

1. Define the conditions on the extrudate.

**Setup → Mesh Deformations → extrudate**

a. Set the Zones to extrudate.

b. Set the Inlet Section to extrudate-diechannel.

<!-- page: 746 -->

c. Set the Outlet Section to exit.

2. Define a new mesh deformation (extrudate-1, using the Ribbon) and set its properties.

Setup → Mesh Deformations → Mesh deformation → New → Extrudate

Set the properties for the new mesh deformation (extrudate-1)

a. Set the Zones to diechannel.

b. Set the Inlet Section to inlet-diechannel.

c. Set the Outlet Section to extrudate-diechannel.

#### 4.6.2.8. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define any derived quantities.

**Solution → Derived Quantities**

a. Review the pre-selected derived quantities.

b. Select any other quantities that are of interest.

2. Define any calculation activities.

**Solution → Calculation Activities**

a. Under Convergence Strategies, enable both the Free Surfaces and Moving Interfaces and the Fluid-Structure Interaction (FSI) options.

**3. Run the calculations.**

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate.

#### 4.6.2.9. Postprocessing

In this example, it is assumed that you are already familiar the graphical analysis tools of the workspace. Figure 4.30: Displacement Contours on the Die Surface (p. 727) displays the magnitude of deformation on the outer surface of the steel die, while Figure 4.31: Displacement Vectors on the Die Channel Wall (p. 728) shows the deformation of the fluid-solid interface.

<!-- page: 747 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.30%20Displacement%20Contours%20on%20the%20Die%20Surface.jpg)

Figure 4.30: Displacement Contours on the Die Surface

<!-- page: 748 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.33%20Pressure%20Contours%20on%20the%20Fluid%20Domain%20·p.%20729·%20display.jpg)

Figure 4.33: Pressure Contours on the Fluid Domain (p. 729) displays the pressure drop in the die and allows you to visualize the shape of the free jet. Its deformation results from the velocity rearrangement after the die exit and the deformation of the die lip itself.

<!-- page: 749 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.33%20Pressure%20Contours%20on%20the%20Fluid%20Domain.jpg)

Figure 4.33: Pressure Contours on the Fluid Domain

Lastly, Figure 4.34: Free Surface (p. 730) and Figure 4.35: Extrudate Exit (p. 730) compares the free surface and the extrudate final cross section with their shape before and after the calculation, the latter being also the initial die lip shape (undeformed in yellow deformed in black).

<!-- page: 750 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.35%20Extrudate%20Exit.jpg)

Figure 4.35: Extrudate Exit

### 4.7.Thermal Simulation of the Internal Flow of a Fluid in a Channel with One Entry and Four Exits

This example is divided into the following sections:

4.7.1. Problem Description

4.7.2. Setup and Solution

<!-- page: 751 -->

#### 4.7.1. Problem Description

Internal flows of high-viscosity materials are often characterized by important pressure drops and temperature rise, the latter originating from viscous heating. The simulation of such internal flows can therefore be useful, for example, in order to evaluate the stresses that will be applied to a given flow device. This example demonstrates the thermal simulation of the internal flow of a high-viscosity fluid into a distributor with one inlet and four outlets. The pressure field is examined and one will note that the four outlet flow rates will not be identical, despite the apparent symmetry of the flow. Indeed, under well-known conditions, it can reasonably be assumed that the distribution of material is well balanced. However, geometric effects may affect the temperature distribution, and consequently, the ideal balance of material distribution is no longer guaranteed.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.36%20Example%20of%20a%20Internal%20Flow.jpg)

Figure 4.36: Example of a Internal Flow

First consider the bifurcations channel as represented in Figure 4.36: Example of a Internal Flow (p. 731), that consists of one inlet (I) and four outlets (O1 to O4). The box surrounding the geometry has the dimensions 88 x 26 x 4 mm. In particular, the radius of the channel is 2 mm. The path along the central geometric line is identical from the inlet to each outlet. However, when considering the paths close to the wall, differences are found, affecting the global flow, and consequently, the flow rates at the individual outlets.

One can assume that the fluid obeys the behavior of a generalized Newtonian material, and its shearrate and temperature dependences of the viscosity are respectively described by means of the Bird-Carreau and Arrhenius laws, with the following parameters:

• Shear-rate dependence: Bird-Carreau: $\eta _ { 0 } = 1 0 ^ { 4 } \; \mathsf { P a } \; \mathsf { s } , \lambda = 0 . 5 \; \mathsf { s } , \mathsf { a n d } \; \mathsf { n } = 0 . 4$

• Arrhenius, vertical and horizontal shifts:

$$ \frac{E_{a}}{R}=3000\textsf{K},T_{\alpha}=453.15\textsf{K} $$

• For the other parameters of the fluid, there are

– density $\rho = 10^{3} \mathrm{~kg/m^{3}}$

– thermal conductivity $k = 0.5\ W/m/K$

<!-- page: 752 -->

– heat capacity $C_{p}=2000\mathrm{~J/kg/K}$

Fluid enters through the inlet at a rate of $1.5 \times 10^{-6} m ^3/ s ,$ and with a temperature of 453.15 K. Standard outflow boundary conditions are selected at all four exits. Slipping is imposed along the wall, and it obeys the asymptotic law characterized by upper shear stress. Temperature dependence is defined on the upper shear stress value and is described by the Arrhenius law. One can write the following relationship for the tangential force $f _ { s }$ as a function of the tangential velocity $\nu _ { s }$ and the temperature T:

$$ f_{s}=-k\left[1-\exp\left(-\frac{V_{s}}{V_{c}}\right)\right]\cdot\exp\left[\frac{E_{a}}{R}\left(\frac{1}{T}-\frac{1}{T_{a}}\right)\right]\tag{4.6} $$

In this relationship, you can identify the asymptotic law for the dependence with respect to the tangential velocity: it actually bounds the tangential stress. You can also see the Arrhenius function for the temperature dependence, that suggests a decrease of the upper tangential stress limit when temperature increases. The following numerical values are selected for the several parameters:

k = 105 Pa, = 0.002 m/s

$\frac { E _ { a } } { R } = 3 0 0 0 \; \mathsf { K } ,$ and $T _ { \alpha } = 4 5 3 . 1 5 \textsf { K }$

#### 4.7.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

4.7.2.1. Preparation

4.7.2.2. Mesh

4.7.2.3. Simulation Settings

4.7.2.4. Materials

4.7.2.5. Cell Zones

4.7.2.6. Boundary Conditions

4.7.2.7. Solution Settings

4.7.2.8. Postprocessing

#### 4.7.2.1. Preparation

To prepare for running this example:

1. Download the Bifurcations.zip file .

2. Unzip Bifurcations.zip to your working directory.

The file, Bifurcations_channel.msh, can be found in the folder.

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

<!-- page: 753 -->

#### 4.7.2.2. Mesh

Read in the mesh file.

Setup → Read → Mesh...

When reading the mesh file, the Define Mesh Unit dialog box appears where you can set the Mesh Length Unit to m. Click Accept to apply the new setting and dismiss the dialog box.

#### 4.7.2.3. Simulation Settings

For this example, choose a simulation template for internal flow. When using a template, the Fluent Materials Processing workspace creates a skeleton based on your choice, so that usually you only need to fill in the few fields. Typically, fluid material data need to be provided. Cell zones must be defined, boundary conditions must be assigned, and the calculation of derived quantities must be activated as appropriate. Eventually, solver options have to be selected before running the calculation.

**Setup → Simulation → Use Template...**

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

1. Set the Type to Internal Flow.

2. Enable the Thermal option.

3. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

#### 4.7.2.4. Materials

Define the thermal generatlized Newtonian material properties for the fluid.

**Setup → Materials → fluid**

1. Expand the Density Law in the properties view.

2. Set the Density to 1000 kg/m3.

3. Expand the Thermal Properties in the properties view.

4. Set the Thermal Conductivity coefficient K to 0.5 W/(m K).

5. Set the Heat Capacity per Unit Mass coefficient Cp to 2000 J/(kg K).

6. Expand the Viscosity Law in the properties view.

7. Set the Shear Rate Dependence to Bird-Carreau.

8. Set the Temperature Dependence to Arrhenius .

9. Set the Zero Shear Viscosity to 10000 Pa s.

<!-- page: 754 -->

10. Set the Time Constant to 0.5 s.

11. Set the Power Law Index to 0.4.

12. Set the Ea/R to 3000 K.

13. Set the Reference Temperature to 453.15 K.

14. Set the Shift to Vertical and horizontal.

#### 4.7.2.5. Cell Zones

Define the cell zone properties for the fluid-zone.

**Setup → Cell Zones → fluid-zone**

1. Set the Zones to include channel.

2. Set the Fluid Model to Generalized newtonian.

3. Set the Fluid Material(s) to fluid.

#### 4.7.2.6. Boundary Conditions

Define the conditions for the various boundaries in the simulation.

1. Define conditions at the inlet.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p754_861.jpg)

**Setup → Fluid Boundary Conditions → inlet**

a. Set the Boundary Zone to inlet.

b. Set the Flow Specification to Volume flow.

c. Set the Incoming Material to fluid.

d. Set the Volume Flow Rate to 1.5e-6 m3/s.

e. Set the Temperature to 453.15 K.

2. Define conditions at the outlet.

**Setup → Fluid Boundary Conditions → outlet**

a. Set the Boundary Zone to outlet1.

b. Set the Flow Specification to Pressure.

c. Set the Gauge Pressure to 0 Pa.

d. Under Thermal Condition, set the Option to Vanishing heat flux.

3. Add a new fluid boundary condition (outlet-2).

<!-- page: 755 -->

**Setup → Fluid Boundary Conditions New...**

a. Change the Name to outlet-2.

b. Set the Type to Outflow.

c. Set the Boundary Zone to include outlet2.

d. Set the Flow Specification to Pressure.

e. Set the Gauge Pressure to 0 Pa.

f. Under Thermal Condition, set the Option to Vanishing heat flux.

4. Add a new fluid boundary condition (outlet-3).

**Setup → Fluid Boundary Conditions New...**

a. Change the Name to outlet-3.

b. Set the Type to Outflow.

c. Set the Boundary Zone to include outlet3.

d. Set the Flow Specification to Pressure.

e. Set the Gauge Pressure to 0 Pa.

f. Under Thermal Condition, set the Option to Vanishing heat flux.

5. Add a new fluid boundary condition (outlet-4).

**Setup → Fluid Boundary Conditions New...**

a. Change the Name to outlet-4.

b. Set the Type to Outflow.

c. Set the Boundary Zone to include outlet4.

d. Set the Flow Specification to Pressure.

e. Set the Gauge Pressure to 0 Pa.

f. Under Thermal Condition, set the Option to Vanishing heat flux.

6. Define conditions at the wall.

Setup → Fluid Boundary Conditions → wall

a. Set the Boundary Zone to wall.

b. Set the Slip Specification to Partial slip.

<!-- page: 756 -->

c. Set the Slip Model to Asymptotic law .

d. Set the Friction Coefficient to 100000 Pa.

e. Set the Scaling Factor to 0.002.

f. Set the Temperature Dependence to Arrhenius law.

g. Set the Ea/R to 3000 K.

h. Set the Reference Temperature to 453.15 K.

i. Set the Wall Velocity to Stationary.

j. Under Thermal Condition, set the Option to Insulated.

#### 4.7.2.7. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define the initial temperature.

**Solution → Temperature Initializations → temperature-in-fluid-zone**

a. Set the Cell Zones to fluid-zone.

b. Set the coefficient A to 453.15 K.

2. Define any calculation activities.

**Solution → Calculation Activities**

a. Set the Number of Processors to 4.

b. For Convergence Strategies, select Flow at Inlet.

**3. Run the calculations.**

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate. With the current mesh, the calculation requires approximately four minutes, and six continuation steps until completion.

#### 4.7.2.8. Postprocessing

In this example, it is assumed that you are already familiar the graphical analysis tools of the workspace.

<!-- page: 757 -->

Figure 4.37: Temperature Field on the Wall of the Flow Channel With One Inlet and Four Outlets (p. 737) displays the temperature distribution on the domain boundary, as obtained at the end of the calculation. The first striking observation is that one does not find a similar temperature development along the four branches of the flow domain. The rational for this is that the flow paths differ. At the first bifurcation, high wall temperature is convected on the upper part of the wall, while lower center temperature is convected on the lower part of the wall. A similar mechanism is found for the subsequent bifurcations. As a result, the highest temperature is found at the outside exits, while the inner exits exhibit a lower average temperature.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.37%20Temperature%20Field%20on%20the%20Wall%20of%20the%20Flow%20Channel%20With.jpg)

Figure 4.37: Temperature Field on the Wall of the Flow Channel With One Inlet and Four Outlets

Figure 4.38: Temperature Field at all Four Outlets of the Flow Channel (p. 737) displays the temperature distributions at all four outlet sections. One can see that the outlet sections 1 and 4 exhibit the highest average temperature, respectively 457.6 and 457.2 K, while the outlet sections 2 and 3 exhibit the lowest average temperature, respectively 456.6 and 455.5 K. Also, to some extent, the distribution at each outlet is the fingerprint of the flow splitting. For example, a close inspection of the distribution at outlet 1 suggests that the fluid on the left-hand side has undergone the longest path, thus with the longest viscous heating, while the fluid on the right-hand side has undergone one flow splitting, at the last bifurcation. A similar comment can be made for the temperature distribution at outlet 4. For outlets 2 and 3, the average temperatures are lower, because the fluid that flows through them has mainly seen two stream splittings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.38%20Temperature%20Field%20at%20all%20Four%20Outlets%20of%20the%20Flow%20Chan.jpg)

Figure 4.38: Temperature Field at all Four Outlets of the Flow Channel

<!-- page: 758 -->

It is expected for all exit flow rates to be identical, for example, a quarter of the inlet flow rate. However, when viewing the temperature dependence of the viscosity, the flow distribution among the four exits is also affected. In the transcript, at the end of each continuation step, you can find the actual flow rate calculated along each boundary surface. When inspecting the values for the last continuation step, you will see that the flow rate at the second outlet is less than the flow rate at the first outlet and the flow rate at the third outlet is less than the flow rate at the fourth outlet. This is seen in Table 4.1: Relative Outlet Flow Rates at all Four Outlets (p. 738) which lists the ratio of all exit flow rates to the expected ideal one defined as a quarter of the inlet flow rate. You can see a relative difference of up to 6% between the flow rate at outlet 1 with respect to outlet 3.

Table 4.1: Relative Outlet Flow Rates at all Four Outlets

| Outlet | Relative Flow Rate(%) |
|---|---|
| 1 | 103.13 |
| 2 | 100.00 |
| 3 | 97.35 |
| 4 | 99.52 |

### 4.8. Multilayer Film Casting

This example is divided into the following sections:

4.8.1. Problem Description

4.8.2. Setup and Solution

#### 4.8.1. Problem Description

This example describes how to setup and solve a multi-layer film casting simulation where the rheology of the fluid layers is governed by multi-mode Double-Convected Pom-Pom models [DCPP] and the thermal effects are considered.

<!-- page: 759 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.39%20Example%20of%20a%20Multi-layer%20Film%20Casting.jpg)

Figure 4.39: Example of a Multi-layer Film Casting

As shown in Figure 4.39: Example of a Multi-layer Film Casting (p. 739)., the calculation domain is a square whose side length is 1 m. The other quantities are provided in the MKS system of units. As can be seen at first, next to velocity and thickness unknowns, temperature field is also calculated, since entry temperature and cooling are incorporated into the model. Here, it is considered that both fluid layers exit the slit die with an average velocity (V) of 0.1 m/s, and with a temperature (T) of 473.15 K. The thickness of both layers $( \mathsf { h } _ { 1 } , \mathsf { h } _ { 2 } )$ is of 0.002 m and 0.001 m, respectively. Along the outlet section, a normal velocity of 0.8m/s is imposed. To help convergence, an expression is defined to make this velocity to progressively increase from 0.1 to 0.8 m/s.

A specific attribute of the DCPP model is that it involves the simultaneous calculation of macromolecular orientation and stretch. These quantities obey first-order differential equations and thus require boundary conditions at the inlet of the calculation domain, which describe the melt state when leaving the slit die of the film casting process. The present situation considers that the individual layers exhibit a moderate amount of anisotropy $( \mathsf { S } _ { 1 } , \mathsf { S } _ { 2 } )$ and stretch $( \Lambda _ { 1 } , \Lambda _ { 2 } )$ at the slit die exit.

The rheology of both fluid layers is described respectively with two and three modes. The linear and non-linear data for both modes are listed in Table 4.2: Properties of Both Fluids: Material Parameters for the Multi-mode DCPP Model (p. 739). For both fluid layers, a purely viscous component $( \eta _ { \mathrm { n } } )$ is added to the extra-stress tensor. Since cooling is involved in the present calculation, the temperature dependence of the rheological properties is invoked, as well as other relevant parameters. They are listed in Table 4.3: Properties of Both Fluids: Parameters for Momentum and Energy Equation (p. 740).

Table 4.2: Properties of Both Fluids: Material Parameters for the Multi-mode DCPP Model

| Mode | Layer 1 |  | Layer 1 |  |  |
|---|---|---|---|---|---|
| 1 | 2 | 1 | 2 | 3 |  |
| G [Pa] | 601 | 60.1 | 402 | 40.2 | 4.02 |
| [s] | 2.1 | 0.21 | 2.2 | 0.22 | 0.022 |
| [s] | 0.81 | 0.081 | 0.82 | 0.082 | 0.0082 |

<!-- page: 760 -->

| Mode | Layer 1 |  | Layer 1 |  |  |
|---|---|---|---|---|---|
| 1 | 2 | 1 | 2 | 3 |  |
| q | 4.1 | 2.1 | 4.1 | 2.2 | 1.2 |
|  | 0.151 | 0.251 | 0.252 | 0.262 | 0.272 |
| [Pa s] | 20.1 |  | 20.2 |  |  |

Table 4.3: Properties of Both Fluids: Parameters for Momentum and Energy Equation

|  | Layer1 | Layer1 |
|---|---|---|
| Density: \rho [ \mathsf { k g } / \mathsf { m } ^ { 3 } ] | 1000 | 1100 |
| Heat Conductivity: k \mathsf{W/m/^{\circ}C]} | 0.5 | 0.55 |
| Heat Capacity: C_{p}\left[\mathrm{J/kg/^{\circ}C}\right] | 2000 | 2300 |
| Activation Energy \frac { \mathsf { L R } { : } \frac { E _ { a } } { R } } | 4000 | 5000 |
| Ref. Temperature: T _ { \alpha } [ { } ^ { \circ } \mathsf { C } ] | 473.15 | 473.15 |

For performing the numerical simulation, the mesh shown in Figure 4.40: Film Casting: Finite Element Mesh (p. 740) is used, and it is characterized by 180 elements, with small elements in the vicinity of the starting point of the free border.

**Figure 4.40: Film Casting: Finite Element Mesh**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p760_865.jpg)

Streamline upwinding is used for integrating the convective terms in the constitutive and energy equations, as well as for integrating the kinematic equation of the free border. As shown in Figure 4.39: Example of a Multi-layer Film Casting (p. 739), evolution schemes are applied on the take-up velocity as well as on the heat transfer coefficient. A linear function is applied to the heat transfer coefficient, while a ramp function is applied on the take-up velocity which increases from 0.1 to 0.8:

$$ V _ { n } = i f ( t i m e < = 0 , 0 . 1 ) , i f ( t i m e > = 1 , 0 . 8 , 0 . 1 + 0 . 7 * t i m e ) )\tag{4.7} $$

<!-- page: 761 -->

**Stretching and anisotropy boundary conditions**

For the case of the DCPP model used within a film casting simulation, care is required when imposing the boundary conditions for the viscoelastic variables at the inlet of the calculation domain. The inlet is identified as the border where the thickness condition is imposed. Here, instead of imposing values for all components of the orientation tensor, anisotropy described in terms of orientation and factor is given, as well as stretching amplitude. Imposing boundary conditions for the viscoelastic unknowns (orientation and stretching) is optional. If conditions are imposed, three data are required:

• the direction of anisotropy of the orientation tensor (x or y),

• the anisotropy factor ranging between 0 (isotropic) and 1 (anisotropic),

• the inlet stretching.

By default, the anisotropy direction is along the x-axis, the anisotropy factor is 0, while the stretching is 1. This corresponds to a situation where the melt has not undergone deformation in the die before being extended in the film drawing. Actually, the flow in a die is dominated by shear, which may certainly affect the orientation tensor, while stretching will remain close to unity. Therefore, a typical inlet boundary condition for film casting would involve a non-zero anisotropy factor and a unit stretching. You can change this according to your needs.

On the basis of the value entered for the anisotropy direction and anisotropy factors, the value of the orientation tensor S at the inlet can be evaluated and assigned as $S _ { \mathsf { a a } } { = } ( 2 s { + } 1 ) / 3 , S _ { b b } { = } S _ { \mathsf { z z } } { = } ( 1 { - } s ) / 3$ (where a is the selected direction of anisotropy, while b is perpendicular to it in the plane of the film). The component $S _ { x y } { = } 0$ . If s=0 (isotropic), all three components of S are set to 1/3. If s=1 (100% anisotropy), then $S _ { a a } { = } 1$ , while the other components vanish. Any value between 0 and 1 is valid.

For the stretching variable, recommended values should be at least equal to unity. Values lower than unity are of course permitted but would probably not match the physics undergone in the die.

When a multi-layer system is defined, inlet boundary conditions can be defined independently for each layer, as it is already the case for the thickness. In the case of multi-mode model for a given layer, all modes will undergo the same selected inlet conditions.

**Stress condition at the inlet of the calculation domain**

It is worth mentioning that the solver exhibits better performances when reasonable inlet boundary conditions are selected for the viscoelastic unknowns of the DCPP model in film casting. Some situations have been reported to perform better when stresses are not imposed at the inlet of the calculation domain. In particular, this is the case when the rheology does not involve any additional purely viscous component.

#### 4.8.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

4.8.2.1. Preparation

4.8.2.2. Mesh

4.8.2.3. Simulation Settings

4.8.2.4. General

<!-- page: 762 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p762_866.jpg)

4.8.2.5. Materials

4.8.2.6. Cell Zones

4.8.2.7. Layers

4.8.2.8. Boundary Conditions

4.8.2.9. Mesh Deformations

4.8.2.10. Solution Settings

4.8.2.11. Postprocessing

#### 4.8.2.1. Preparation

To prepare for running this example:

1. Download the Film_VE.zip file .

2. Unzip Film_VE.zip to your working directory.

The file, Film_VE.msh, can be found in the folder.

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

#### 4.8.2.2. Mesh

Read in the mesh file.

**Setup → Read → Mesh...**

When reading the mesh file, the Define Mesh Unit dialog box appears where you can set the Mesh Length Unit to m. Click Accept to apply the new setting and dismiss the dialog box.

#### 4.8.2.3. Simulation Settings

For this example, choose a simulation template for film casting. When using a template, the Fluent Materials Processing workspace creates a skeleton based on your choice, so that usually you only need to fill in the few fields. Typically, fluid material data for each layer need to be provided. Cell zones must be defined, boundary conditions must be assigned, mesh deformations must be defined, and the calculation of derived quantities must be activated as appropriate. Eventually, solver options have to be selected before running the calculation.

**Setup → Simulation → Use Template...**

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

1. Set the Type to Film Casting.

2. Set the Number of Layers to 2.

3. Enable the Thermal option.

<!-- page: 763 -->

4. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

#### 4.8.2.4. General

Define some general properties for the simulation.

**Setup → General**

• Set the Calculation Type to Continuation.

#### 4.8.2.5. Materials

Define the thermal differential viscoelastic material properties for first layer (fluid-1).

**Setup → Materials → fluid-1**

1. Expand the Density Law in the properties view.

2. Set the Density to 1000 kg/m3.

3. Expand the Thermal Properties in the properties view.

4. Set the Thermal Conductivity property K to 0.5 W/(m K).

5. Set the Heat Capacity per Unit Mass property Cp to 2000 J/(kg K).

6. Expand the Differential Viscoelastic Properties in the properties view.

7. Set the Model to POMPOM.

8. Set the Number of Relaxation Modes to 2 .

9. Set the Additional Viscosity to 20.1 Pa s.

10. Under Mode 1:

a. Set the Relaxation Time for Reorientation to 2.1 s.

b. Set the Relaxation Time for Stretching to 0.81.

c. Set the Shear Modulus to 601 Pa.

d. Set the Number of Arms to 4.1.

e. Set the Xi to 0.151.

**11. Under Mode 2:**

a. Set the Relaxation Time for Reorientation to 0.21 s.

b. Set the Relaxation Time for Stretching to 0.081.

c. Set the Shear Modulus to 60.1 Pa.

<!-- page: 764 -->

d. Set the Number of Arms to 2.1.

e. Set the Xi to 0.251.

12. Under Thermal Dependency:

a. Set the Temperature Dependence to Arrhenius.

b. Set the Ea/R to 4000 K.

c. Set the Reference Temperature to 453.15 K.

Define the thermal differential viscoelastic material properties for second layer (fluid-2).

**Setup → Materials → fluid-2**

1. Expand the Density Law in the properties view.

2. Set the Density to 1100 kg/m3.

3. Expand the Thermal Properties in the properties view.

4. Set the Thermal Conductivity property K to 0.55 W/(m K).

5. Set the Heat Capacity per Unit Mass property Cp to 2300 J/(kg K).

6. Expand the Differential Viscoelastic Properties in the properties view.

7. Set the Model to POMPOM.

8. Set the Number of Relaxation Modes to 3 .

9. Set the Additional Viscosity to 20.2 Pa s.

10. Under Mode 1:

a. Set the Relaxation Time for Reorientation to 2.2 s.

b. Set the Relaxation Time for Stretching to 0.82.

c. Set the Shear Modulus to 402 Pa.

d. Set the Number of Arms to 4.2.

e. Set the Xi to 0.252.

**11. Under Mode 2:**

a. Set the Relaxation Time for Reorientation to 0.22 s.

b. Set the Relaxation Time for Stretching to 0.082.

c. Set the Shear Modulus to 40.2 Pa.

d. Set the Number of Arms to 2.2.

<!-- page: 765 -->

e. Set the Xi to 0.262.

**12. Under Mode 3:**

a. Set the Relaxation Time for Reorientation to 0.022 s.

b. Set the Relaxation Time for Stretching to 0.0082.

c. Set the Shear Modulus to 4.02 Pa.

d. Set the Number of Arms to 1.2.

e. Set the Xi to 0.272.

**13. Under Thermal Dependency:**

a. Set the Temperature Dependence to Arrhenius.

b. Set the Ea/R to 5000 K.

c. Set the Reference Temperature to 473.15 K.

#### 4.8.2.6. Cell Zones

Define the cell zone properties for the fluid-zone.

**Setup → Cell Zones → fluid-zone**

1. Set the Zones to include subdomain1.

2. Set the Fluid Model to Differential viscoelastic.

3. Set the Surface Heat Source to Convection.

4. Set the Heat Transfer Coefficient to expression and enter $100^{\ast}\mathrm{time}\ W/(\mathrm{m}^2\ K)$

5. Set the Convection Temperature to 283.15 K.

#### 4.8.2.7. Layers

Define the properties for the various layers in the simulation.

1. Define layer properties for layer-of-fluid-1.

**Setup → Layers → layer-of-fluid-1**

a. Set the Zones to include boundary4.

b. Set A to 0.002 m.

c. Enable Stress Condition Activation.

d. Set Direction of Anisotropy to X.

<!-- page: 766 -->

e. Set Anisotropy Factor to 0.1.

f. Set Stretching to 1.05.

2. Define layer properties for layer-of-fluid-2.

**Setup → Layers → layer-of-fluid-2**

a. Set the Zones to include boundary4.

b. Set A to 0.001 m.

c. Select Stress Condition Activation.

d. Set Direction of Anisotropy to X.

e. Set Anisotropy Factor to 0.05.

f. Set Stretching to 1.025.

#### 4.8.2.8. Boundary Conditions

Define the conditions for the various boundaries in the simulation.

1. Define fluid boundary conditions at the inlet.

**Setup → Fluid Boundary Conditions → inlet**

a. Set the Boundary Zone to boundary4.

b. Under Inflow Condition:

i. Set the Normal Velocity to 0.1 m/s.

ii. Deselect the Allow Non-Zero Tangential Velocity option.

c. Under Thermal Condition:

a. Set the Option to Temperature.

b. Set the Temperature to 473.15 K.

2. Define conditions at the outlet.

**Setup → Fluid Boundary Conditions → outlet**

a. Set the Boundary Zone to boundary2.

b. Under Outflow Condition:

i. Set the Flow Specification to Velocity.

ii. Set the Normal Velocity drop-down menu to expression, and enter the following: IF(time <= 0, 0.1, IF(time >= 1, 0.8, 0.1 + 0.7 * time)).

<!-- page: 767 -->

iii. Select the Allow Non-Zero Tangential Velocity option.

c. Under Thermal Condition, set the Option to Vanishing heat flux.

3. Define conditions for free-surface-1.

**Setup → Fluid Boundary Conditions → free-surface-1**

a. Set the Boundary Zone to boundary1.

b. Under Free Surface Condition:

i. Set the Fixed Part to boundary4.

ii. Set the Direction of Displacement to Y.

c. Under Thermal Condition, set the Option to Insulated.

4. Define conditions for free-surface-2.

**Setup → Fluid Boundary Conditions → free-surface-2**

a. Change the Name to Symmetry.

b. Set the Type to Symmetry.

c. Set the Boundary Zone to boundary3.

#### 4.8.2.9. Mesh Deformations

Define the conditions for the various mesh deformations in the simulation.

1. Set the conditions for the fluid deformation.

**Setup → Mesh Deformations → fluid-deformation**

a. Set the Zones to subdomain1.

b. Set the Inlet Section to boundary4.

c. Set the Outlet Section to boundary2.

#### 4.8.2.10. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define the initial temperature.

**Solution → Temperature Initializations → temperature-in-fluid-zone**

a. Set the Cell Zones to fluid-zone.

b. Set the coefficient A to 473.15 K.

<!-- page: 768 -->

2. (optional) Define a probe for the lower right side of the domain.

Solution → Probes New...

a. Set the Name to Neck.

b. Set the X to 1.

c. Set the Mode to moving node.

3. (optional) Define a probe for the upper right side of the domain.

Solution → Probes New...

a. Set the Name to Symm.

b. Set the X to 1.

c. Set the Y to 1.

d. Set the Mode to fixed geometric location.

4. Define any calculation activities.

**Solution → Calculation Activities**

a. Set the Number of Processors to 4. b. Set the Initial Step Size to 0.01.

5. Define the outputs.

**Solution → Outputs**

Set the Fields Visualization to Standard + special fields.

6. Run the calculations.

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate.

Ten continuation steps are needed for reaching the desired take-up velocity. In particular, the first continuation steps involve a relatively small step, which eventually increases until the upper-limit is reached.

<!-- page: 769 -->

#### 4.8.2.11. Postprocessing

In this example, some graphical analysis tools will be set up to assist in studying the results of the simulation. Of interest in this example are the simulation results as obtained at the end of the continuation scheme when the required take-up velocity is reached as well as the required heat flux on the film surface.

1. Define graphics LIC settings.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p769_867.jpg)

Results → Graphics → LIC Settings

Set the Vector Field to VELOCITIES.

2. Define contour plots of horizontal velocity.

**Results → Graphics → Contours New...**

a. Set the Name to Horizontal Velocity.

b. Set the Field to VELOCITY[X].

c. Set the Surfaces to subdomain1.

d. Select the Contour Lines option.

e. Deselect the Auto-Compute Range option.

f. Set the Minimum Value to 0.1 m/s.

g. Expand the Color Map settings and set the Size to 20.

h. Click the Display button to see the contour plot in the Graphics window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.41%20Contours%20of%20Velocities.jpg)

Figure 4.41: Contours of Velocities

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p769_869.jpg)

Contours of VELOCITIES[X]

<!-- page: 770 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p770_870.jpg)

Figure 4.41: Contours of Velocities (p. 749) displays the horizontal velocity distribution at the end of the continuation scheme. As can be seen, it starts from 0.1 and increases until the assigned value of 0.8. Also, this result shows the shape of the film as well with the resulting neck-in. It is important to note that both fluid layers obey a unique velocity field and undergo thus the same shape deformation.

3. Define contour plots of temperature.

Results → Graphics → Contours New...

a. Set the Name to Temperature.

b. Set the Field to TEMPERATURE.

c. Set the Surfaces to subdomain1.

d. Select the Contour Lines option.

e. Expand the Color Map settings:

i. Set the Size to 20.

ii. Set the Precision to 4.

f. Click the Display button to see the contour plot in the Graphics window.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.42%20Contours%20of%20Temperature.jpg)

Figure 4.42: Contours of Temperature

Contours of TEMPERATURE

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p770_872.jpg)

Figure 4.42: Contours of Temperature (p. 750) displays the temperature distribution obtained at the end of the continuation scheme. It shows a decrease of about 20.7 °K. The temperature field is also unique for both fluid layers.

4. Define contour plots of the first layer thickness.

<!-- page: 771 -->

a. Set the Name to Thickness Layer-1.

b. Set the Field to THICKNESS_1.

c. Set the Surfaces to subdomain1.

d. Select the Contour Lines option.

e. Under Range:

i. Deselect the Auto-Compute Range option.

ii. Set the Minimum Value to 0.0 m.

iii. Set the Maximum Value to 0.002 m.

f. Expand the Color Map settings and set the Size to 20.

g. Click the Display button to see the contour plot in the Graphics window.

Figure 4.43: Contours of Thickness (1)

Contours of THICKNESS_1

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.43%20Contours%20of%20Thickness%20·1.jpg)

Figure 4.43: Contours of Thickness (1)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p771_874.jpg)

5. Define contour plots of the second layer thickness.

Results → Graphics → Contours → Thickness-Layer-1 Copy...

a. Change the Name to Thickness Layer-2.

b. Change the Field to THICKNESS_2.

c. Under Range:

i. Set the Minimum Value to 0.0 m.

ii. Set the Maximum Value to 0.002 m.

<!-- page: 772 -->

d. Click the Display button to see the contour plot in the Graphics window.

**Figure 4.44: Contours of Thickness (2)**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p772_875.jpg)

Contours of THICKNESS_2

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p772_876.jpg)

Each fluid layer carries its own thickness distribution. Figure 4.43: Contours of Thickness (1) (p. 751) and Figure 4.44: Contours of Thickness (2) (p. 752) display the thickness distribution of each layer, obtained at the end of the continuation scheme. As can be seen, the thickness decreases along the horizontal direction. In the present situation, both thickness distributions exhibit a similar development. This originates from the fact that they start with uniform boundary conditions at the inlet to the calculation domain, with different values. As is typical in film casting, the thickness distribution exhibits higher values along the free border; in the literature this is referred to as edge-beading or dog-bone effect. It is interesting to note that the thickness distributions are essentially free of oscillations.

6. Define contour plots of the first layer extra stress.

Results → Graphics → Contours New...

a. Set the Name to st11 Layer-1.

b. Set the Field to STRESSES_1_XX.

c. Set the Surfaces to subdomain1.

d. Select the Contour Lines option.

e. Under Range:

i. Deselect the Auto-Compute Range option.

ii. Set the Minimum Value to 0.0 Pa.

iii. Set the Maximum Value to 5500 Pa.

f. Expand the Color Map settings and set the Size to 20.

<!-- page: 773 -->

g. Click the Display button to see the contour plot in the Graphics window.

Figure 4.45: Contours of Extra Stresses (Layer 1)

Contours of STRESSES_1_XX

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.45%20Contours%20of%20Extra%20Stresses%20·Layer%201.jpg)

Figure 4.45: Contours of Extra Stresses (Layer 1)

7. Define contour plots of the second layer extra stress.

Results → Graphics → Contours → st11 Layer-1 Copy...

a. Change the Name to st11 Layer-2.

b. Change the Field to STRESSES_2_XX.

c. Under Range:

i. Set the Minimum Value to 0.0 Pa.

ii. Set the Maximum Value to 5500 Pa.

d. Click the Display button to see the contour plot in the Graphics window.

<!-- page: 774 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.46%20Contours%20of%20Extra%20Stresses%20·Layer%202.jpg)

Figure 4.46: Contours of Extra Stresses (Layer 2)

Eventually, it is interesting to examine the development of the extra-stress component along the horizontal direction (corresponding to the stretching). Since each layer is characterized by its individual rheology, each layer also sees its own stress development. Figure 4.45: Contours of Extra Stresses (Layer 1) (p. 753) and Figure 4.46: Contours of Extra Stresses (Layer 2) (p. 754) display the distribution of the extra-stress component along the stretching direction, for both layers. As can be observed, the stress-component increases along the stretching direction; this results from the simultaneous neck-in and thickness decrease.

### 4.9. Extrusion of a Rubber Profile With a Metal Insert

This example is divided into the following sections:

4.9.1. Problem Description

4.9.2. Setup and Solution

#### 4.9.1. Problem Description

You will simulate the 3D non-isothermal extrusion of a rubber profile reinforced with a metal insert in this example. The heat transfer that occurs between the extruded rubber and the moving insert is the focus. Because rubber has a high viscosity, the heat effect may play a visible part in the process. Consider a small-sized object reinforced with a flat n-shaped metal insert as an example. The flow simulation including conjugated heat transfer with a moving element does not include any special difficulties: it is a steady simulation in which convection is added to the heat conduction problem for the metal insert.

The computational domain for the fluid and the metal insert is shown in Figure 4.47: 3D Non-isothermal Extrusion of a Rubber Profile Reinforced With a Metal Insert. Left: Calculation Domain With Die Region (Blue), Extrudate (Light Blue), Metal Insert (Grey). Right Above: Open View of the Domain. Right Below: Boundaries With, From Left to Right, Inlet (Orange), Die Wall (Blue), Interface With Metal Insert (Grey),

<!-- page: 775 -->

Extrudate Wall (Light Blue), Outlet (Light Orange) (p. 755). Geometrically, the computation domain is encompassed by a box with dimensions of $1 3 \times 4 . 3 \times 5 0$ mm.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p775_879.jpg)

The calculation domain involves two subdomains, a rubber flow (inside the die and in the free jet), and a subdomain for the metal insert. Boundaries and boundary conditions are explained as follows: the rubber enters the domain with a flow rate of 1500 \mathsf { m m } ^ { 3 } / s (1.5  E-6   m ^3/ s ) and a temperature of { \sf 1 1 0 } \; ^ { \circ } { \sf C } , while the metal insert enters with a velocity of 4 0 mm/s (0.04 m/s) and a temperature of 5 0 \; ^ { \circ } \mathsf { C } . The rubber slips along the die wall and the metal insert. It is assumed that the slipping obeys the asymptotic law with an upper shear stress value of 0.4 MPa and a critical velocity parameter of 1 mm/s (0.001 m / s ) . The velocity of the metal insert is considered at the interface. It is also assumed that the die temperature is controlled via a heat transfer coefficient of 200 W / m ^ { 2 } / ^ { \circ } C with a distant temperature of 6 0 ~ ^ { \circ } \mathsf { C } . We also assume that the extrudate is rapidly cooled down into water, and that the heat exchange is described via a heat transfer coefficient of 1000 W / m ^ { 2 } / ^ { \circ } C with a distant temperature of 2 0 \; ^ { \circ } \mathsf { C } . Eventually, usual conditions are imposed at the interface between the rubber and the metal insert.

Consider the following data for rubber material qualities. For rheology, it is assumed that the shearrate and temperature dependences of viscosity obey the Bird-Carreau and Arrhenius laws, respectively:

$$ \eta ( \dot { \gamma } , T ) = \eta _ { 0 } \left[ 1 + \left( \lambda \dot { \gamma } \right) ^ { 2 } \right] ^ { \frac { n - 1 } { 2 } } \exp \left[ \frac { \alpha } { T - T _ { 0 } } - \frac { \alpha } { T _ { 0 } - T _ { 0 } } \right]\tag{4.8} $$

with

$$ \eta _ { 0 } = 1 0 ^ { 6 } \left[ P a . s \right] , \lambda = 1 0 \left[ s \right] , n = 0 . 2\tag{4.9} $$

$$ \alpha = 2500\left[^{\circ}C\right],\ T_{\alpha}=110\left[^{\circ}C\right],\ T_{0}=-273.15\left[^{\circ}C\right]\tag{4.10} $$

You also have

$$ \rho { = } 1 0 0 0   [ k g \big / m ^ { 3 } ]\tag{4.11} $$

<!-- page: 776 -->

$$ \kappa { = } 0 . 5   [ W \big / m \big / { } ^ { \circ } C ]\tag{4.12} $$

$$ C_{p}{=}2000\left[J/kg/^{\circ}C\right]\tag{4.13} $$

For the metal insert, only properties involved into the energy equation are needed:

$$ \rho { = } 7 5 0 0 \: [ k g \big / m ^ { 3 } ]\tag{4.14} $$

$$ \kappa { = } 1 0 0   [ W \big / m \big / { } ^ { \circ } C ]\tag{4.15} $$

$$ C_{p}{=}1000\left[J/kg/^{\circ}C\right]\tag{4.16} $$

The discretization for the rubber domain and the metal insert is shown in Figure 4.48: Finite Element Discretization (p. 756). The rubber region's finite element mesh has around 27000 hex and wedge elements, whereas the metal insert has approximately 8800 hex elements.

**Figure 4.48: Finite Element Discretization**

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p776_880.jpg)

In this example, you will utilize the Extrusion Type Simulation Template using the Predict extrudate shape Goal to build the majority of the objects required for the simulation.

<!-- page: 777 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p777_881.jpg)

You must provide the density and viscosity law of the polymer matrix under Setup → Materials → fluid.

Then, like with any extrusion simulation, provide the boundary conditions.

Data for the mesh deformations for the extrudate should be updated. The adaptive-die-section object (created by the template but irrelevant in this example) should be deleted.

Finally, activate the convergence algorithms to handle all of the non-linearities in this simulation such free surfaces and moving interfaces, viscosity and slip, and foaming.

#### 4.9.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

4.9.2.1. Preparation

4.9.2.2. Mesh

4.9.2.3. Simulation Settings

4.9.2.4. Materials

4.9.2.5. Cell Zones

4.9.2.6. Boundary Conditions

4.9.2.7. Mesh Deformations

4.9.2.8. Solution Settings

4.9.2.9. Postprocessing

#### 4.9.2.1. Preparation

To prepare for running this example:

1. Download the metal_insert.zip file .

2. Unzip metal_insert.zip to your working directory.

<!-- page: 778 -->

The file, metal_insert.poly, can be found in the folder.

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

#### 4.9.2.2. Mesh

Read in the mesh file.

Setup → Read → Mesh...

#### 4.9.2.3. Simulation Settings

Select an extrusion simulation template for this example. When you choose a template, the Fluent Materials Processing workspace generates a skeleton based on your selection, so you typically only need to fill up a few fields. Typically, fluid material data must be supplied. Cell zones must be created, boundary constraints provided, and a mesh deformation method (for extrudate section) specified. Before conducting the calculation, solver options must be selected.

Setup → Simulation → Use Template...

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

1. Set the Type to Extrusion.

2. Set the Goal to Predict extrudate shape.

3. Enable the Conjugate Heat Transfer option.

4. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

#### 4.9.2.4. Materials

Define the material properties for the fluid.

**Setup → Materials → fluid**

1. Expand the Thermal Properties in the properties view.

2. Set the Thermal Conductivity property K to 0.5 W/(m K).

3. Set the Heat Capacity per Unit Mass property Cp to 2000 J/(kg K).

4. Expand the Viscosity Law in the properties view.

5. Set the Shear Rate Dependence to Bird-Carreau.

6. Set the Temperature Dependence to Arrhenius.

7. Set the Zero Shear Viscosity to 1000000 Pa s.

<!-- page: 779 -->

8. Set the Time Constant to 10 s.

9. Set the Power Law Index to 0.2.

10. Set Ea/R to 2500 K.

11. Set the Reference Temperature to 383 K.

Define the material properties for the solid.

**Setup → Materials → solid**

1. Expand the Density Law in the properties view.

2. Set the Density to 7500 kg/m3.

3. Expand the Thermal Properties in the properties view.

4. Set the Thermal Conductivity property K to 100 W/(m K).

5. Set the Heat Capacity per Unit Mass property Cp to 1000 J/(kg K).

#### 4.9.2.5. Cell Zones

Define the cell zone properties for the fluid-zone.

**Setup → Cell Zones → fluid-zone**

1. Set the Zones to include die and extr.

Define the cell zone properties for the solid-zone.

**Setup → Cell Zones → solid-zone**

1. Set the Zones to include insert.

2. Enable Activation under Solid Motion.

3. Set Vz to 0.04 m/s.

#### 4.9.2.6. Boundary Conditions

Define the fluid boundary conditions.

1. Define fluid boundary conditions at the extrudate-exit.

**Setup → Fluid Boundary Conditions → extrudate-exit**

a. Set the Boundary Zone to outlet-extr.

2. Define conditions for free-surface.

Setup → Fluid Boundary Conditions → free-surface

<!-- page: 780 -->

a. Set the Boundary Zone to frees.

b. Set the Fixed Part to wall (the attachment line of the free surface).

c. Set the Thermal Condition to Convection.

d. Set the Heat Transfer Coefficient to 1000 W/(m2 K).

e. Set the Convection Temperature to 293 K.

3. Define conditions at the inlet.

Setup → Fluid Boundary Conditions → inlet

a. Set the Boundary Zone to inlet-die.

b. Set the Flow Specification to Volume flow.

c. Set the Method to Computed dynamically to compute the inflow in the same solver sequence as the main flow.

d. Set the Volume flow rate to 1.5e-6 ${ \sf m } ^ { 3 } / { \sf s } .$

e. Set the Temperature to 383 K.

4. Define a new fluid boundary condition.

Setup → Boundary Conditions → Fluid → New → Wall

a. Change the Name to wall.

b. Set the Boundary Zone to wall.

c. Set the Slip Specification to Partial slip.

d. Set the Slip Model to Asymptotic law.

e. Set the Friction Coefficient to 400000 Pa.

f. Set the Scaling Factor to 0.001 m/s.

g. Set Thermal Condition to Convection.

h. Set the Heat Transfer Coefficient to 200 $W / ( \mathsf { m } ^ { 2 }$ K).

i. Set the Convection Temperature to 333 K.

Define the solid boundary conditions.

1. Define a new solid boundary condition.

Setup → Boundary Conditions → Solid → New → Temperature

a. Change the Name to inlet.

<!-- page: 781 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p781_882.jpg)

b. Set the Boundary Zone to inlet-insert.

c. Set the Temperature to 323 K.

2. Define a new solid boundary condition.

**Setup → Boundary Conditions → Solid → New → Insulated**

a. Change the Name to outlet.

b. Set the Boundary Zone to outlet-insert.

Define the interface boundary conditions.

1. Define condition at the interface.

**Setup → Interface Boundary Conditions → fluid-solid-interface**

a. Set the Interface Zone to insert-die and insert-extr.

b. Set the Wall Condition to Partial slip.

c. Set the Slip Model to Asymptotic law.

d. Set the Friction Coefficient to 400000 Pa.

e. Set the Scaling Factor to 0.001 m/s.

#### 4.9.2.7. Mesh Deformations

Define the conditions for the various mesh deformations in the simulation.

1. Define the mesh deformation conditions for the extrudate.

**Setup → Mesh Deformations → extrudate**

a. Set the Zones to extr.

b. Set the Extrudate Deformation Method to Elastic.

c. Set the Inlet Section to extr-die.

d. Set the Outlet Section to outlet-extr.

e. Set the No Displacement on Section to insert-extr.

#### 4.9.2.8. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define the initial temperature.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p781_883.jpg)

**Solution → Temperature Initializations → temperature-in-fluid-zone**

<!-- page: 782 -->

a. Set the coefficient A to 383 K.

2. Define the initial temperature.

**Solution → Temperature Initializations → temperature-in-solid-zone**

a. Set the coefficient A to 323 K.

3. Define the derived quantities.

**Solution → Derived Quantities**

a. Select any quantities that are of interest.

4. Decouple the temperature calculation.

**Solution → Methods**

a. Enable the Decouple Computation of Temperature.

5. Define any calculation activities.

**Solution → Calculation Activities**

a. Set the Solver Type to AMF direct solver + secant (as the decoupling of the temperature calculation will increase the number of iterations, one chooses cheaper iterations).

b. For Convergence Strategies, select Free Surfaces and Moving Interfaces, Viscosity and Slip and Thermal Effects.

**6. Run the calculations.**

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate.

With the current mesh, the calculation takes around an hour and six continuation steps to complete.

#### 4.9.2.9. Postprocessing

The calculation of the solution is relatively straightforward when using convergence algorithms.

In Figure 4.49: Velocity Magnitude on Outer Boundaries (Left) and on Some Cutting Planes and on the Metal Insert (Right) (p. 763), the velocity contours on the outer boundaries of the calculation domain are shown, and on the other side, the velocity contours on several cross-section planes (Z=-0.01 (inlet), -0.005, 0.000 (die exit), 0.005, 0.0125, 0.023, and 0.04 (extrudate exit)) and the metal insert are shown.

<!-- page: 783 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.49%20Velocity%20Magnitude%20on%20Outer%20Boundaries%20·Left·%20and%20on%20S.jpg)

Figure 4.49: Velocity Magnitude on Outer Boundaries (Left) and on Some Cutting Planes and on the Metal Insert (Right)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.50%20Contours%20of%20Local%20Shear-Rate%20on%20Outer%20Boundaries%20·Left.jpg)

Figure 4.50: Contours of Local Shear-Rate on Outer Boundaries (Left) and on Some Cutting Planes and on the Metal Insert (Right)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p783_886.jpg)

<!-- page: 784 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.52%20Contours%20of%20Temperature%20on%20Outer%20Boundaries%20·Left·%20and.jpg)

Figure 4.52: Contours of Temperature on Outer Boundaries (Left) and on Some Cutting Planes and on the Metal Insert (Right) (p. 764) displays the temperature contours.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.52%20Contours%20of%20Temperature%20on%20Outer%20Boundaries%20·Left·%20and_2.jpg)

Figure 4.52: Contours of Temperature on Outer Boundaries (Left) and on Some Cutting Planes and on the Metal Insert (Right)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.53%20Contours%20of%20Temperature%20in%20Planes%20Cutting%20the%20Metal%20In.jpg)

Figure 4.53: Contours of Temperature in Planes Cutting the Metal Insert (p. 765) shows temperature contours appearing on a series of cross-sections with a spacing of 5 mm.

<!-- page: 785 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.53%20Contours%20of%20Temperature%20in%20Planes%20Cutting%20the%20Metal%20In_2.jpg)

Figure 4.53: Contours of Temperature in Planes Cutting the Metal Insert

### 4.10. Extrusion of a D-Fender

This example is divided into the following sections:

4.10.1. Problem Description

4.10.2. Setup and Solution

#### 4.10.1. Problem Description

Profile extrusion is sometimes assisted by a guiding device, such as a conveyor belt or conveyor rollers. This is often the case in rubber extrusion where the heavy profiles are transported towards subsequent stages of the manufacturing process, while the high viscosity prevents a visible sagging over a reasonable time interval.

Including a guiding device in a simulation must be done with caution to avoid modeling conflicts within the flow governing equations. On the one hand, the kinematic equation that defines the extrudate shape, and on the other hand, a position requirement given by the guiding device, cause such a conflict.

The position of the extrudate on the guiding device is determined by the balance between the gravity acting downwards and the reaction from the device acting upward.

<!-- page: 786 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.54%20Simulation%20of%20the%20Extrusion%20of%20a%20Heavy%20Profile%20Assiste.jpg)

Figure 4.54: Simulation of the Extrusion of a Heavy Profile Assisted by Conveyor Rollers. The Fluid Flows From Right to Left. Important Components Are the Die Wall (Green), the Extrudate (Grey) and the Conveyor Rollers (Brown)

Figure 4.54: Simulation of the Extrusion of a Heavy Profile Assisted by Conveyor Rollers. The Fluid Flows From Right to Left. Important Components Are the Die Wall (Green), the Extrudate (Grey) and the Conveyor Rollers (Brown) (p. 766) depicts a typical extrusion line for the fabrication of a heavy Dshaped rubber fender, which includes a number of conveyor rollers. The processed material flows through the die (green) from right to left, while the extrudate with a D-shaped cross-section (grey) develops at the die outlet. The extrudate falls onto the conveyor rollers (brown) due to gravity along the-y direction, which rotate around their respective axes at a speed that suits the process requirements.

The calculating domain includes a portion of the die channel and an extrudate region. It is bounded by six boundaries, each of which has the following conditions. The fluid material enters the computational domain via the inlet, at the right extremity of the die, in the upper-right corner of the image. Inside the D-shaped die channel, it flows from right to left with appropriate boundary conditions along both the inner and outer walls. The free surface conditions apply on both the inner and outer bundaries of the extrudate as it is drawn downwards by gravity onto the conveyor rollers at the die exit. A take-up velocity compatible to the rotation velocity of the conveyor rollers is imposed at the calculation domain's exit. The current conveyor consists of five rollers that rotate at an angular velocity that matches the take-up velocity.

Figure 4.55: Cross Section of the Die Channel and Location of the Conveyor Rollers (p. 767) depicts a cross-section of the die channel as well as the location of the conveyor rollers beneath it. The shape resembles a D fender profile and is made out of a hollow half disk with a radius of 0.1 m and a wall thickness of 0.025 m. The box enclosing the entire computational domain (die channel and extrudate without rollers) measures 0.2x0.1x1.550 [m]. The die channel has a width of 0.2 m and a maximum height of 0.1 m. The conveyor rollers are situated 0.02 m below the die channel exit, as shown in Figure 4.55: Cross Section of the Die Channel and Location of the Conveyor Rollers (p. 767). There are five cylindrical rollers in a horizontal sequence, separated by 0.2 m between two succeeding cylinder axis. The rollers can be defined one by one, or as a series; the latter way is preferred when the rollers are positioned at regular interval. Finally, the die and extrudate lengths are 0.5 and 1.05 m, respectively.

<!-- page: 787 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.55%20Cross%20Section%20of%20the%20Die%20Channel%20and%20Location%20of%20the%20C.jpg)

Figure 4.55: Cross Section of the Die Channel and Location of the Conveyor Rollers Ansys

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p787_893.jpg)

The fluid density and viscosity are $1200\ kg/m ^3$ and $1 0 ^ { 5 }$ Pa.s respectively. The inlet mass flow rate is 0.65 kg/s and a take-up velocity of 0.05 m/s is applied at the exit section, while each roller rotates with an angular velocity of 1 rad/s. Therefore, the tangential velocity matches the take-up velocity at the exit of the computational domain. The gravity (along the y-direction) has a value $- 9 . 8 1 ~ \mathrm { m / s ^ { 2 } } .$ Vanishing velocity is assumed along the die wall. However, for the sake of convergence, this condition is replaced by a linear slipping law with a high coefficient and continuation, partial slipping is assumed on the conveyor rollers.

Although a simple rheology is selected for the fluid, the flow involves non-linearities and large element deformations as well. Hence, appropriate convergence strategies and continuation approach will be used. Default convergence strategy for moving boundaries, as well as an expression on the gravity and on the slipping coefficient defined on the die wall are applied.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.56%20Finite%20Element%20Mesh.jpg)

Figure 4.56: Finite Element Mesh

Figure 4.56: Finite Element Mesh (p. 767) shows a sketch of the presently selected mesh. It consists of around 75000 hexahedra elements with a mapped distribution. Relatively small elements are chosen

<!-- page: 788 -->

all along the extrudate to properly represent any sagging deformations that may occur between two succeeding rollers. Smaller elements are also chosen around the die exit. The entry and exit cross sections each include approximately 580 quadrilateral pieces.

#### 4.10.2. Setup and Solution

The following sections describe the setup and solution steps for this example:

4.10.2.1. Preparation

4.10.2.2. Mesh

4.10.2.3. Simulation Settings

4.10.2.4. Materials

4.10.2.5. Cell Zones

4.10.2.6. Boundary Conditions

4.10.2.7. Mesh Deformations

4.10.2.8. Solution Settings

4.10.2.9. Postprocessing

#### 4.10.2.1. Preparation

To prepare for running this example:

1. Download the d_fender.zip file .

2. Unzip d_fender.zip to your working directory.

The file, d_fender.poly, can be found in the folder.

3. Use Fluent Launcher to start the Fluent Materials Processing workspace, with the Capability Level set to Enterprise.

#### 4.10.2.2. Mesh

Read in the mesh file.

Setup → Read → Mesh...

#### 4.10.2.3. Simulation Settings

Select an extrusion simulation template for this example. When you choose a template, the Fluent Materials Processing workspace generates a skeleton based on your selection, so you typically only need to fill up a few fields. Typically, fluid material data must be supplied. Cell zones must be created, boundary constraints provided, and a mesh deformation method (for extrudate section) specified. Before conducting the calculation, solver options must be selected.

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p788_895.jpg)

Setup → Simulation → Use Template...

This displays the Simulation Template dialog box, where you can specify particular details for the type of simulation.

<!-- page: 789 -->

1. Set the Type to Extrusion.

2. Set the Goal to Predict extrudate shape.

3. Click Apply to close the dialog box. The workspace will set up the various requirements for the specified simulation type.

**Setup → General**

This displays the Properties - General panel.

1. Set the Calculation Type to Continuation.

2. Enable the Include Gravity Effects option.

3. Click the arrow to the right of Gy [m/s^2] and select expression.

4. Set Gy to -9.81 * time [m/s^2]. This outlines a gradual involvement of gravity, where time represents a pseudo-time.

#### 4.10.2.4. Materials

Define the material properties for the fluid.

**Setup → Materials → fluid**

1. Expand the Density Law in the properties view.

2. Set the Density to 1200 kg/m3.

3. Expand the Viscosity Law in the properties view.

4. Set the Viscosity to 100000 [Pa s].

#### 4.10.2.5. Cell Zones

Define the cell zone properties for the fluid-zone.

**Setup → Cell Zones → fluid-zone**

1. Set the Zones to include die and extrudate.

#### 4.10.2.6. Boundary Conditions

Define the fluid boundary conditions.

1. Define fluid boundary conditions at the extrudate-exit.

**Setup → Fluid Boundary Conditions → extrudate-exit**

a. Set the Boundary Zone to exit.

<!-- page: 790 -->

b. Set Flow Specification to Take-up velocity. c. Set Vx to 0.0 [m/s]. d. Set Vy to 0.0 [m/s]. e. Set Vz to 0.05 [m/s].

2. Define conditions for free-surface. Setup → Fluid Boundary Conditions → free-surface a. Set the Boundary Zone to outerfs. b. Set the Fixed Part to outerwall (the attachment line of the free surface).

3. Define conditions at the inlet. Setup → Fluid Boundary Conditions → inlet a. Set the Boundary Zone to inlet. b. Set the Flow Specification to Mass flow. c. Set the Mass Flow Rate to 0.65 kg/s.

4. Define conditions at the wall.

**Setup → Fluid Boundary Conditions → wall**

a. Set the Boundary Zone to innerwall and outerwall.

b. Set the Slip Specification to Partial slip.

c. Set the Slip Model to Navier law.

d. Click the arrow to the right of Friction Coefficient and select expression.

e. Set the Friction Coefficient to 1e8 * time Pa. This defines a progressive rise in friction, where time represents a pseudo-time.

5. Define a new fluid boundary condition.

**Setup → Boundary Conditions → Fluid → New → Free surface**

a. Change the Name to free-surface-2.

b. Set the Boundary Zone to innerfs.

c. Set the Fixed Part to innerwall (the attachment line of the free surface).

Define the guiding devices

1. Define a new guiding device.

<!-- page: 791 -->

Setup → Boundary Conditions → Guiding Device → New → Roller Conveyor

a. Set the Number of Rollers to 5.

b. Set the Radius to 0.05 [m].

c. Set Xo to -0.2 [m].

d. Set Yo to -0.07 [m].

e. Set Zo to 0.2 [m].

f. Set Xe to 0.2 [m].

g. Set Ye to -0.07 [m].

h. Set Ze to 0.2 [m].

i. Set Dx to 0.0 [m].

j. Set Dy to 0.0 [m].

k. Set Dz to 0.2 [m].

l. Set Omega to 1 [rad/s].

m. Set Free Surfaces to outerfs.

n. Set the Slipping Coefficient to 1000 [kg/(m^2 s)].

o. Set the Penalty Coefficient to 1.e7 [kg/(m^2 s^2)].

Click Display in order to see the roller conveyor

<!-- page: 792 -->

**Figure 4.57: Display of the Roller Conveyor with respect to initial position of the extrudate**

Viewport-1

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p792_896.jpg)

#### 4.10.2.7. Mesh Deformations

Define the conditions for the various mesh deformations in the simulation.

1. Define the mesh deformation conditions for the extrudate.

Setup → Mesh Deformations → extrudate

a. Set the Zones to extrudate.

b. Set the Inlet Section to extrudate-die.

c. Set the Outlet Section to exit.

#### 4.10.2.8. Solution Settings

Define any particular solution-based settings in the simulation.

1. Define the derived quantities.

**Solution → Derived Quantities**

a. Select any quantities that are of interest.

2. Define any calculation activities.

**Solution → Calculation Activities**

<!-- page: 793 -->

a. Set the Solver Type to AMF direct solver + secant.

b. For Convergence Strategies, select Free Surfaces and Moving Interfaces.

3. Run the calculations.

The setup is now ready and it can now be checked, and the calculation can start.

**Solution → Run Calculation**

a. Click Check to perform a final check of the setup and the coherence of the data.

b. If there are no errors or warnings, click Calculate.

#### 4.10.2.9. Postprocessing

The calculation converges in seven steps and around forty minutes using the free surface convergence strategy and the continuation approach.

The first piece of relevant information is the overall pressure drop of about 350 bars that develops over the 0.5-m long die channel. This very high value is most likely due to the high and constant viscosity of the melt, as well as to the nearly sticking boundary conditions assumed on the die walls. Actual materials such as uncured rubber do exhibit shear-thinning as well as wall slippage. Also, a typical wall shear rate inside the die is of about 10 s -1 with -1 as an exponent. This originates from the relatively low velocity involved which is required by the large dimensions of the extruded profile. To examine the results, inspect the calculated fields on the boundary of the calculation domain, as well as in several cross-sections perpendicular to the main flow direction, defined with an interval of 0.125 m from the inlet (located at z = -0.5 m) to the domain exit (located at z = 1.05 m).

Figure 4.58: Velocity Magnitude on Extrudate and on Some Cutting Planes in the Die (p. 774) depicts the distributions of the fluid's velocity magnitude on the extrudate's outside border as well as the various cross sections defined within the die. The very low velocity of the fluid along the die walls can be identified since the walls are supposed to have almost zero velocity. You will also notice that the conveyor rollers drag the fluid, which is particularly obvious in sections of the free surface where the velocity magnitude is developed and equals the actual tangential velocity of 0.05 m/s at the rollers' surface.

<!-- page: 794 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.58%20Velocity%20Magnitude%20on%20Extrudate%20and%20on%20Some%20Cutting%20Pl.jpg)

Figure 4.58: Velocity Magnitude on Extrudate and on Some Cutting Planes in the Die

Figure 4.59: Velocity Distribution on All Cross-Sections (p. 775) shows the distributions of the fluid's velocity magnitude in all cross sections defined inside the die and extrudate. Figure 4.60: Velocity Vectors on All Cross Sections on All Cross-Sections (p. 776) shows the corresponding velocity vectors. Here you can observe how the extrudate shape evolves and eventually attains the velocity of the conveyor rollers. If the contact with the conveyor rollers had a zero-slipping coefficient (for example, full slipping), the extrudate shape would spread over a greater distance.

<!-- page: 795 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.59%20Velocity%20Distribution%20on%20All%20Cross-Sections.jpg)

Figure 4.59: Velocity Distribution on All Cross-Sections

<!-- page: 796 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.60%20Velocity%20Vectors%20on%20All%20Cross%20Sections%20on%20All%20Cross-Se.jpg)

Figure 4.60: Velocity Vectors on All Cross Sections on All Cross-Sections

<!-- page: 797 -->

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p797_900.jpg)

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/图4.61%20Final%20Shape%20and%20Position%20of%20the%20Extrudate%20With%20Respect.jpg)

Figure 4.61: Final Shape and Position of the Extrudate With Respect to the Rollers

It is possible to display the final extrudate and the five rollers. Transparency of the extrudate allows to observe the contact between the outer free surface and conveyor rollers.

<!-- page: 798 -->

Figure 4.62: Final Shape and Position of the Extrudate With Respect to the Rollers Displayed in CFD-Post

![](Fluent%20Workspaces%20Tutorials_Ansys_2024%20R2_2024---图片/整页图-p798_902.jpg)
