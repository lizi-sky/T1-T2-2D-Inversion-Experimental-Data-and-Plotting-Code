[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25173399.svg)](https://doi.org/10.5281/zenodo.25173399)

# T1–T2 2D Inversion: Experimental Data and Plotting Code

This repository provides the experimental data and MATLAB plotting code for
Figs. 4–8 of the paper "A Robust Deep Learning Network for 2D TD-NMR Rapid High-Throughput Characterization of Shale Oil Reservoirs", enabling reproduction of the result
figures.

## Environment

- MATLAB R2023b (verified on 23.2.0.2365128)
- Minimum **R2018b** (`plot_stone_spectrum.m` uses `xline`, introduced in R2018b)
- No third-party toolbox required

## Directory structure

```
.
├── README.md
├── LICENSE                 # MIT (code)
├── LICENSE-DATA            # CC-BY-4.0 (data)
├── .gitignore
└── data_en/
    ├── draw_tongji.m
    ├── draw_moni.m
    ├── draw_rongye.m
    ├── draw_stone.m
    ├── plot_T1T2_spectrum.m     # called by draw_moni.m
    ├── plot_stone_spectrum.m    # called by draw_stone.m
    ├── experimental_data/
    │   ├── three_component_solution_experiment/
    │   └── pressurized_oil_saturated_shale/
    │       ├── raw_signal/
    │       ├── CRGVT/
    │       ├── DLEMLR/
    │       └── MUPEN2D/
    └── comparison_data/
        ├── simulated_core_three_component/
        └── statistical_simulation/
```

## How to run

**Important:** the scripts load data via paths relative to `data_en/`, so you
must `cd` into `data_en/` first.

```matlab
cd <repo_path>/data_en

draw_tongji     % 6 histograms (SNR=5,10,20,30,40,50) + 1 mean-relative-error line
draw_moni       % per SNR (10/20/40): 3 T1-T2 spectra + 1 T2/T1 projection
draw_rongye     % 3 T1-T2 spectra + 1 T2/T1 projection
draw_stone      % per dataset: 1 3D echo plot + 3 T1-T2 spectra
```

## Script-to-figure mapping

| Script | Output | Paper figure |
|---|---|---|
| `draw_tongji.m` | relative-error histograms ×6, mean relative error vs SNR line | Fig. 4 (histograms), Fig. 5 (line) |
| `draw_moni.m` | simulated-core T1-T2 spectra & projections (SNR=10/20/40) | Fig. 6 |
| `draw_rongye.m` | three-component solution T1-T2 spectra & projection | Fig. 7 |
| `draw_stone.m` | pressurized shale 3D echo & T1-T2 spectra | Fig. 8 |

> Verify the figure numbers against the paper; each script opens multiple figures.

## Data description

- `experimental_data/pressurized_oil_saturated_shale/raw_signal/`: raw CPMG signals (field `S`, 32 echoes × 1500 samples).
- `*_syg.mat` = CRGVT result, `*_syox.mat` = DLEMLR result, `*_upen.mat` = MUPEN2D result; each holds a `result` field (100×100 T1-T2 spectrum).
- `comparison_data/statistical_simulation/SNR=*/relative_errors_*.mat`: relative errors (1000 samples) per SNR.
- **Large training data** `train_input.npy` / `train_label.npy` (~1.4 GB; shapes 1000×32×1500 and 1000×100×100) are **not** included in this repository; they are hosted at <Zenodo / IEEE DataPort>, see below.

## Data Availability Statement

The data and plotting code that support the findings of this study are openly
available on GitHub at <https://github.com/<user>/<repo>> (DOI: <10.5281/zenodo.xxxxxxx>).
The large training datasets (`train_input.npy` / `train_label.npy`, ~1.4 GB) are
hosted separately at <Zenodo / IEEE DataPort>, DOI: <...>.

## Citation

To cite this data and code, please reference:
<paper citation>

## License

- Code (`*.m`): MIT License (see `LICENSE`)
- Data (`*.mat`): CC-BY-4.0 (see `LICENSE-DATA`)
