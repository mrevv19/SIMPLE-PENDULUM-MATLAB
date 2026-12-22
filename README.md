# SIMPLE PENDULUM ANALYSIS IN MATLAB

Estimates the acceleration due to gravity (g) by fitting T² against the length L of a simple pendulum.

## Theory

For small angles, T = 2π√(L/g), so T² = (4π²/g)·L. If a is the slope of the fitted line, g = 4π²/a and Δg = (4π²/a²)·Δa.

## Files

| File | Description |
|---|---|
| `pental_matlab.m` | MATLAB script, with the data inside |
| `table_data_pendule_simple.xlsx` | Data and results table |
| `pendulum_report.pdf` | Short report |

## How to run

1. Download the repository.
2. Open `pental_matlab.m` in MATLAB (R2018b or later).
3. Press **Run**.

To use other measurements, edit the vectors `L` (metres) and `t` (seconds for 10 oscillations). The program prints the results (in Spanish) and shows three figures.

## Results

- Linear fit of T² against L
- Slope: 4.030 ± 0.011 s²/m
- g = 9.797 ± 0.026 m/s²
- Relative error: 0.13 %

The uncertainty comes only from the linear fit; instrumental uncertainties are not propagated.

## Author

Mechanical Engineering student.
