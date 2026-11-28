# MATLAB Research Code: Unit Commitment, Wind Uncertainty and Reliability

**Author:** Mohsen Safarzaei  
**Research context:** M.Sc. thesis, *A New Method for Unit Commitment Problem Considering Demand Response* (2015)  
**Primary language:** MATLAB

> **Review status:** This repository documentation is based on a static inspection of the submitted ZIP archive. The scripts have not yet been executed in MATLAB. The run instructions below describe the visible script flow and must be confirmed by an execution test before being presented as a verified, reproducible workflow.

## 1. Research overview

The submitted MATLAB archive contains implementations and test cases related to:

- Unit Commitment (UC) for 10-, 17- and 26-unit generation systems;
- a binary particle-swarm-based optimization workflow, with the update routines `Modifyvelocity.m` and `Modifyposition5.m`;
- economic dispatch and start-up cost calculations;
- generator scheduling constraints, including minimum up/down time and reserve-related repair routines;
- reliability calculations, including LOLP and EUP routines in the 26-unit cases;
- separate wind-speed and wind-power calculation scripts using a Two-Point Estimation workflow.

The archive is associated with the Master's thesis named above. It should not be assumed that every folder is one fully integrated end-to-end simulation: the wind-estimation scripts are stored separately from the Unit Commitment `main.m` scripts.

## 2. Archive inventory

The ZIP archive contains **169 files**:

- 160 MATLAB `.m` files;
- 6 Excel `.xls` files;
- 3 Excel `.xlsx` files.

The main folders are:

```text
1-(10unit)/
2-(17unit)/
3-(26unit-0.5%LOLP)/
4-(26unit-1%LOLP)/
5-(26unit-1.5%LOLP)/
6-(twopoint)/
    points.xlsx
    wind1/
        twopoint.m
        windoutput.m
        wind1.xlsx
    wind2/
        twopoint.m
        windoutput.m
        wind2.xlsx
7-(26unit-twopoint&0.5%)/
    point1/
    point2/
    point3/
    point4/
    point5/
```

Each of the folders `1-(10unit)` through `5-(26unit-1.5%LOLP)` contains a `main.m` script and supporting MATLAB functions. The five `point` subfolders under `7-(26unit-twopoint&0.5%)` also contain their own `main.m` scripts and supporting functions.

## 3. Main scripts and test cases

There is no single top-level `main.m` for the entire archive. The visible entry scripts are:

| Folder | Main script | Configuration indicated by folder |
|---|---|---|
| `1-(10unit)` | `main.m` | 10-unit UC |
| `2-(17unit)` | `main.m` | 17-unit UC |
| `3-(26unit-0.5%LOLP)` | `main.m` | 26-unit case, 0.5% LOLP label |
| `4-(26unit-1%LOLP)` | `main.m` | 26-unit case, 1% LOLP label |
| `5-(26unit-1.5%LOLP)` | `main.m` | 26-unit case, 1.5% LOLP label |
| `7-(26unit-twopoint&0.5%)/point1` | `main.m` | 26-unit point 1 case |
| `7-(26unit-twopoint&0.5%)/point2` | `main.m` | 26-unit point 2 case |
| `7-(26unit-twopoint&0.5%)/point3` | `main.m` | 26-unit point 3 case |
| `7-(26unit-twopoint&0.5%)/point4` | `main.m` | 26-unit point 4 case |
| `7-(26unit-twopoint&0.5%)/point5` | `main.m` | 26-unit point 5 case |

The `main.m` scripts initialize the test data and call supporting routines for initialization, commitment, particle updates, dispatch, cost evaluation and (in the reliability-oriented cases) reliability calculations.

## 4. Key MATLAB modules

The following roles are indicated by the source filenames and their calls from the main scripts:

| File(s) | Role indicated by the implementation |
|---|---|
| `initialization.m` | Initializes unit data, load profiles, optimization variables and initial particles |
| `Modifyvelocity.m` | Updates particle velocities |
| `Modifyposition5.m` | Updates binary particle positions and associated cost data |
| `updatepbest.m` | Updates personal/global best solutions |
| `comparepbest.m` | Compares initial candidate solutions |
| `commitment.m` | Builds an initial commitment schedule |
| `decommitment.m`, `decommitment2.m` | Decommitment/repair procedures |
| `min_d_t_repair.m` | Minimum up/down-time schedule repair |
| `changesomepriority.m` | Modifies scheduling priority |
| `EDC.m`, `EDC2.m` | Economic dispatch calculations |
| `stccalculate.m` | Start-up/transition cost calculation |
| `Rel.m`, `reliability.m` | Reliability-related calculations in the relevant 26-unit cases |
| `twopoint.m` | Estimates wind-speed points and associated weights from wind input data |
| `windoutput.m` | Converts wind-speed values read from the intermediate workbook into wind power output |

These descriptions are based on static source inspection. Mathematical correctness and numerical outputs have not yet been independently verified.

## 5. Running the Unit Commitment cases

1. Extract the archive while preserving the folder structure.
2. Open MATLAB.
3. Set the MATLAB **Current Folder** to one of the case folders listed in Section 3.
4. Confirm that the folder contains `main.m` and its supporting `.m` files.
5. Run:

```matlab
main
```

6. Review the command-window output and generated figures.

For example, to inspect the 10-unit case, set the Current Folder to `1-(10unit)` and run `main`.

For the 26-unit cases, use the corresponding folder. The folder labels indicate the intended LOLP case, but the labels and computed numerical results must be checked by running the scripts and comparing the outputs with the thesis.

**Important:** Do not add all case folders to the MATLAB path simultaneously without checking for duplicate function names. Many folders contain files with identical names but potentially different implementations. Run one case folder at a time in a clean MATLAB session.

## 6. Running the wind-estimation scripts

The wind-estimation code is separated into two folders:

- `6-(twopoint)/wind1/`
- `6-(twopoint)/wind2/`

Each folder contains its own `twopoint.m`, `windoutput.m`, and wind input workbook (`wind1.xlsx` or `wind2.xlsx`).

The visible script sequence is:

1. Set the Current Folder to `6-(twopoint)/wind1` (or `wind2`).
2. Run:

```matlab
twopoint
```

3. Then run:

```matlab
windoutput
```

The `twopoint.m` script reads wind data from the corresponding Excel workbook and writes intermediate values to a workbook named `rx2.xls`. The `windoutput.m` script subsequently reads `rx2.xls` and writes calculated wind power values into that workbook.

**Missing-file / integration note:** `rx2.xls` is referenced as an intermediate output but is not included in the submitted ZIP archive. It is expected to be generated by running `twopoint.m` first. The wind-estimation scripts are not visibly called by the Unit Commitment `main.m` scripts in this archive. Therefore, the current archive does not by itself demonstrate a fully automated wind-estimation-to-Unit-Commitment execution chain.

## 7. Data files and generated outputs

The archive includes Excel workbooks such as:

- `wind1.xlsx` and `wind2.xlsx` for wind input data;
- `barname.xls` and `LOLP.xls` in some of the point-case folders;
- `points.xlsx` in the `6-(twopoint)` parent folder.

Some `main.m` scripts write schedules and/or LOLP values to Excel workbooks. In particular, the `point1` and `point2` scripts reference `barname.xls` and `LOLP.xls`, while `point3` references `barname.xls`. These workbooks are not present in every point folder. Their role and required worksheet names should be checked before running those cases.

## 8. Software requirements and compatibility

The source code uses MATLAB scripts and Excel read/write functions. The wind-estimation scripts visibly call:

- `wblfit`
- `wblrnd`
- `skewness`
- `xlsread`
- `xlswrite`

The availability of `wblfit` and `wblrnd` should be checked against the installed MATLAB toolboxes. Excel read/write behaviour may also depend on MATLAB release and operating-system configuration.

The exact MATLAB release and complete toolbox requirements have not yet been established. No claim of compatibility with a specific MATLAB version is made at this stage.

## 9. Current verification status

| Item | Status |
|---|---|
| ZIP inventory and folder structure | Inspected |
| Presence of case-specific `main.m` scripts | Confirmed by archive inspection |
| Supporting function filenames and visible calls | Inspected |
| Wind input workbooks | Present in the two wind folders |
| Intermediate `rx2.xls` | Not included; generated by `twopoint.m` according to visible code |
| End-to-end integration of wind output with UC main scripts | Not demonstrated by the submitted scripts |
| Rapid Demand Response acceptance-function implementation in this ZIP | Not identified in the static scan |
| MATLAB execution and numerical reproduction | Not yet tested |
| Comparison against thesis tables and figures | Pending |

## 10. Associated academic work

**Master's thesis**

*A New Method for Unit Commitment Problem Considering Demand Response.*  
M.Sc. in Electrical Power Engineering, Graduate University of Advanced Technology, 2015.

**Related peer-reviewed publication**

Safarzaei, M. (2021). “Comfort loss associated with automated demand response for multi-objective optimal power flow.” *International Journal of Electrical Power & Energy Systems*, 128, 106672.  
https://doi.org/10.1016/j.ijepes.2020.106672

The 2021 publication is a separate research work. Its comfort-loss formulation and MOEA/D-SF-based multi-objective OPF study should not be confused with the ERBPSO Unit Commitment code in this archive.

## 11. Contact

**Mohsen Safarzaei**  
Electrical Power Engineering  
For academic correspondence, please use the contact details provided in the applicant's CV.
