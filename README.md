# Understanding Electric Scooter Safety Through Driver's Lens Using Protection Motivation Theory

## Overview

This repository contains the dataset and R code associated with a study examining the factors influencing drivers' intentions to adopt cautious driving behaviours around electric scooter (e-scooter) users.

Drawing on Protection Motivation Theory (PMT), the study investigates the role of threat and coping appraisals using survey data collected from 474 licensed drivers. The analysis employs Partial Least Squares Structural Equation Modelling (PLS-SEM) using the `seminr` package in R.

The repository supports research transparency, reproducibility and further investigation of driver behaviour and micromobility safety.

## Associated Publication

Sodha, K. S., Hall, O., Ali, Y., & Ali, N. (2026).
Understanding electric scooter safety through driver's lens
using protection motivation theory. *Cities, 173*, 107017.

https://doi.org/10.1016/j.cities.2026.107017

## Repository Contents

| File | Description |
|---|---|
| `PLS-SEM.R` | R script for data processing and PLS-SEM analysis. |
| `df.csv` | Dataset containing psychological, demographic and behavioural variables used in the study. |
| `README.md` | Repository documentation and instructions for running the analysis. |

## Requirements

The analysis requires R and the `seminr` package.

To install the required package, run:

    install.packages("seminr")

## Running the Analysis

1. Download or clone this repository.
2. Open `PLS-SEM.R` in RStudio.
3. Set the working directory to the repository folder.
4. Install the required R packages.
5. Run the script.

Alternatively, execute the following command in R:

    source("PLS-SEM.R")

## Citation

If you use the data or code from this repository in your
research, please cite the associated publication.

## Contact

For questions regarding the dataset, analytical methods or
research findings, please contact the authors using the
contact information provided in the published article.
