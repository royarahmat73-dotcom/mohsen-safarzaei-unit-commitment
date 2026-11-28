# Unit Commitment and Economic Dispatch --- MATLAB Research Code

**Repository owner:** Mohsen Safarzaei\
**Repository:** `mohsen-safarzaei-unit-commitment`

## Overview

This repository contains MATLAB source code for a research
implementation addressing the Unit Commitment (UC) problem and
associated Economic Dispatch (ED) calculations. The inspected source
includes a particle-swarm-based search procedure, commitment-schedule
modification and repair routines, generator operating constraints, and
generation-cost calculations.

This repository is provided as a code sample for academic review. The
descriptions below are based on static inspection of source files. They
do not claim that every scenario has been independently executed or
numerically validated during this repository preparation.

## Repository structure

The repository is organized into the following scenario folders:

-   `1-(10unit)`
-   `2-(17unit)`
-   `3-(26unit-0.5%LOLP)`
-   `4-(26unit-1%LOLP)`
-   `5-(26unit-1.5%LOLP)`
-   `6-(twopoint)`
-   `7-(26unit-twopoint&0.5%)`

The folder names are retained from the original project structure. For
each scenario, inspect its `main.m` entry point and supporting MATLAB
functions.

## Method components identified in the inspected source

The inspected 10-unit implementation includes:

-   Initialization of generator data and candidate commitment schedules.
-   Economic priority ordering of generating units.
-   A PSO velocity update with inertia, cognitive, and social terms.
-   A stochastic binary commitment-schedule modification routine.
-   Minimum up-time and minimum down-time handling.
-   Decommitment and schedule-repair routines.
-   Economic Dispatch calculations using quadratic generator cost
    functions.
-   Hot-start and cold-start cost calculations.

The inspected PSO velocity update uses a linearly decreasing inertia
weight and limits velocity to a prescribed interval. The position-update
routine modifies binary on/off states stochastically and then applies
further schedule adjustments.

## Starting point

For a selected scenario:

1.  Open the corresponding scenario folder.
2.  Locate its `main.m` file.
3.  Review the parameter definitions and supporting functions in that
    folder.
4.  In MATLAB, set that scenario folder as the working directory and
    ensure its supporting files are on the MATLAB path before running
    the script.

The inspected 10-unit `main.m` specifies a 24-hour scheduling horizon,
10 generating units, 10 particles, and 50 iterations. These settings
apply to that inspected script and should not be assumed to apply to
every scenario.

## Software and execution status

-   **Language:** MATLAB (`.m` source files).
-   **MATLAB release/toolbox requirements:** Not yet documented; confirm
    these against the functions used in each scenario and the target
    MATLAB installation.
-   **Execution status:** Source files have been inspected statically. A
    clean end-to-end execution and reproduction of reported numerical
    results have not been confirmed during this repository preparation.
-   **Numerical validation:** This README makes no benchmark,
    convergence, or performance claims.

## Important implementation note

The source includes separate routines for particle evaluation and final
schedule processing. Before relying on numerical outputs, validate the
execution flow, feasibility checks, Economic Dispatch convergence, and
final-schedule selection in MATLAB, and compare the results with the
associated research records.

## Authorship and contribution

See [`CONTRIBUTION.md`](CONTRIBUTION.md) for the developer's
contribution statement. The author should review and approve that
statement before academic submission.

## Citation

Add the complete bibliographic details of the associated thesis, paper,
or research project when available. Do not cite this repository as a
published paper unless a corresponding publication exists.
