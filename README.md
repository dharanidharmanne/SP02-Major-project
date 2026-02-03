# Signal Processing Methods for Enhancement of Pulse Oximeter Signals

## Overview

This repository contains the research, implementation, and documentation for a major project focused on enhancing the quality of photoplethysmographic (PPG) signals acquired from pulse oximeters. The primary objective is to reduce Motion Artifacts (MA)—noise caused by voluntary or involuntary patient movement—to ensure accurate and reliable blood oxygen saturation () estimation.

The project employs **Empirical Mode Decomposition (EMD)** as a core signal processing technique to decompose corrupted PPG signals into meaningful Intrinsic Mode Functions (IMFs), effectively isolating noise from vital physiological data.

## Key Features

* **Motion Artifact Reduction:** Utilizes EMD to filter in-band noise that conventional filtering techniques often fail to address.
* **Real-time Data Acquisition:** Implementation using the **MAX30102 sensor kit** for capturing Red and IR PPG signals.
* **Automated Analysis:** MATLAB-based scripts for normalization, signal decomposition, and  calculation.
* **Validated Results:** Achieved an average  estimation accuracy of **95%** across various testing conditions.

## Repository Structure

The project is organized into two primary phases:

### Phase 1: Conceptualization & Initial Design

* **ABSTRACT.pdf**: Project overview, requirements, and foundational references.
* **CONSENT LETTER.pdf**: Project authorization and administrative documentation.
* **MAJOR PROJECT CODE PHASE-1.pdf**: Initial algorithmic implementations.
* **Presentations**: Slides covering registration and early-stage progress.

### Phase 2: Implementation, Testing & Publication

* **MATLAB FILES/**: Contains the core processing engine.
* `EWT1.m`: Main script for signal loading, normalization, and EMD application.
* `PPG.m` & `VPP.m`: Signal visualization and processing utilities.
* `RahulPPG.mat`: Sample raw data acquired from the MAX30102 module.


* **IEEE CONFERENCE DETAILS/**: Documentation related to the publication of this research at the 7th International Conference on Communication and Electronics Systems (ICCES 2022).
* `IEEE PAPER.pdf`: The full published manuscript.


* **FINAL REPORT/**: Comprehensive documentation of the project's methodology, experimental results, and conclusion.

## Requirements

### Hardware

* **MAX30100/MAX30102 Sensor Kit**: For acquiring raw IR and Red PPG signals.
* **Microcontroller Interface**: To bridge the sensor data to a workstation.

### Software

* **MATLAB**: Required for executing signal processing algorithms and spectral analysis.

## How to Use

1. **Data Acquisition**: Connect the MAX30102 module and record PPG data. Save the output as a `.csv` or `.mat` file.
2. **Pre-processing**: Run the MATLAB scripts to remove the DC component and normalize the signal.
3. **Decomposition**: Use the `emd` command to generate Intrinsic Mode Functions.
4. ** Estimation**: The system selects the appropriate IMF and applies a peak detection algorithm to calculate the oxygen saturation level using calibrated equations.

## Publication

This work was presented at:
**7th International Conference on Communication and Electronics Systems (ICCES 2022)**

* **Paper Title:** Signal Processing Method for Enhancement of Pulse Oximeter Signals
* **Authors:** Rahul Bejgam, Alguri Swaapnik, Manne Dharanidhar, Merugu Vamshi, and Dr. K. Ashoka Reddy
* **Venue:** Coimbatore, India

## Contributors

* **Rahul Bejgam** (B18EC003)
* **Swaapnik A** (B18EC019)
* **Dharanidhar M** (B18EC027)
* **Vamshi M** (B18EC002)
* **Supervisor:** Dr. K. Ashoka Reddy, Professor, Dept. of ECE, KITSW

## Acknowledgments

The authors thank the **Kakatiya Institute of Technology & Science (KITS), Warangal** for providing the laboratory facilities and support necessary to complete this research.
