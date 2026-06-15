# Bidirectional Battery Energy Storage System

## Overview

This repository contains an academic project on the design and simulation of a **5 kW bidirectional battery energy storage interface** for grid-connected applications. The system is based on a three-phase grid-side converter, an LCL filter, a regulated DC-link, and an isolated Dual Active Bridge (DAB) DC-DC converter.

The project demonstrates bidirectional power flow between a battery system and the electrical grid. In charging mode, power flows from the grid to the battery. In discharging mode, stored battery energy is transferred back to the DC-link and then injected into the grid.

This work was completed as part of the **Advanced Power Electronics** course at **Lappeenranta–Lahti University of Technology LUT**.

## Project Objectives

The main objectives of this project were to:

* Design a bidirectional 5 kW battery energy storage interface.
* Select a suitable converter topology for grid-connected battery operation.
* Design passive components including the DC-link capacitor, LCL filter, DAB leakage inductance, and damping resistor.
* Develop control strategies for DC-link voltage regulation and DAB power transfer.
* Select suitable semiconductor devices based on voltage, current, and thermal stress analysis.
* Validate charging and discharging operation through simulation.

## System Architecture

The system consists of the following main stages:

1. **Three-phase grid-side converter**

   * Two-level voltage source inverter.
   * Enables bidirectional power exchange with the grid.
   * Uses dq-axis current control and DC-link voltage regulation.

2. **LCL filter**

   * Reduces high-frequency switching harmonics.
   * Improves grid current quality.

3. **DC-link**

   * Provides an intermediate energy buffer between the grid-side converter and the DAB converter.
   * Nominal DC-link voltage: 570 V.

4. **Dual Active Bridge DC-DC converter**

   * Provides galvanic isolation.
   * Enables bidirectional power transfer between the DC-link and the battery.
   * Controlled using phase-shift modulation.

5. **Battery system**

   * Operates in both charging and discharging modes.
   * Battery-side voltage is approximately 390–430 V during simulation.

## Main Design Parameters

| Parameter                   |                  Value |
| --------------------------- | ---------------------: |
| Rated power                 |                   5 kW |
| Grid voltage                | 400 V line-to-line RMS |
| DC-link voltage             |                  570 V |
| Switching frequency         |                 10 kHz |
| DAB transformer turns ratio |                570/430 |
| DAB leakage inductance      |                0.81 mH |
| DC-link capacitance         |                   2 mF |
| Converter-side inductance   |                 5.1 mH |
| Grid-side inductance        |                 5.1 mH |
| Filter capacitance          |                   5 µF |
| Damping resistance          |                 7.54 Ω |

## Semiconductor Selection

The semiconductor devices were selected based on voltage and current stress analysis.

| Converter stage     | Selected device            | Device type   | Voltage rating | Current rating |
| ------------------- | -------------------------- | ------------- | -------------: | -------------: |
| Grid-side converter | Infineon FF450R12IE4       | IGBT module   |         1200 V |          450 A |
| DAB primary side    | Infineon FF17MR12W1M1H_B11 | MOSFET module |         1200 V |           50 A |
| DAB secondary side  | Infineon FF17MR12W1M1H_B11 | MOSFET module |         1200 V |           50 A |

Thermal performance was checked using Infineon IPOSIM. The simulated junction temperatures remained low, approximately 42–43 °C, indicating that the selected devices were thermally suitable for the simulated operating conditions.

## Simulation Results

The system was simulated in both charging and discharging modes.

### Battery Charging

During charging operation:

* Battery state of charge increased gradually.
* Battery current settled to a stable negative value according to the chosen current sign convention.
* Battery voltage remained stable around 390 V.
* The DC-link voltage recovered after the initial transient and stabilized near the reference value.

### Battery Discharging

During discharging operation:

* Battery state of charge decreased gradually.
* Battery current settled to a stable discharge value.
* Battery voltage remained nearly constant.
* The DC-link voltage showed an initial transient drop and then recovered smoothly to approximately 572–573 V.

The simulation results confirmed that the proposed topology and control strategy can support stable bidirectional power transfer between the battery and the grid.

## Repository Structure

```text
.
├── README.md
├── report/
│   └── Final_APE_Report.pdf
├── figures/
│   ├── battery_charge.png
│   ├── charge_dc_link_voltage.png
│   ├── battery_discharge.png
│   └── discharge_dc_link_voltage.png
└── simulation/
    └── simulation_files_placeholder
```

## Limitations

This project is based on simulation and analytical design. No hardware prototype was implemented. Some practical effects, such as electromagnetic interference, detailed dead-time effects, and experimental validation, were outside the scope of this work.

Future improvements could include:

* Experimental hardware validation.
* More detailed thermal and loss modelling.
* Improved DC-link transient response.
* Advanced DAB control strategies.
* EMI analysis and practical PCB/layout considerations.

## Authors

* Fatemeh Kholardi
* David Rybàk
* Hesam Vahib
* Olga Virtaniemi

## License

This repository is shared for academic and educational purposes. Please check course and university policies before reusing or redistributing the material.

## Citation

If you use this project, please cite the archived Zenodo version of this repository.

```bibtex
@misc{battery_energy_storage_project,
  title        = {Bidirectional Battery Energy Storage System},
  author       = {Kholardi, Fatemeh and Rybàk, David and Vahib, Hesam and Virtaniemi, Olga},
  year         = {2026},
  note         = {Academic project, Advanced Power Electronics, LUT University},
  howpublished = {GitHub repository and Zenodo archive}
}
```
