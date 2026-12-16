# abba-bench-c17

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Standard: ISO C17](https://img.shields.io/badge/Standard-ISO%20C17-00599C.svg)]()
<!-- Replace with your Zenodo DOI badge after upload:
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.XXXXXXX.svg)](https://doi.org/10.5281/zenodo.XXXXXXX)
-->

**Reproducible artifact for ZND-01:** *"An Adversarial Benchmarking Protocol for Low-Level C/SIMD Systems: ABBA Interleaving, IQR Dispersion Gates, and Failure Taxonomy"* (R. Morbeck, Merun Labs, Brasília, DF, Brazil).

## Overview

A minimal, zero-dependency ISO C17 reference implementation demonstrating:
1. **Bit-exact functional parity** checked before timing begins;
2. **Symmetric `ABBA` interleaving** (`r = 15` rounds, canceling first-order linear thermal/DVFS drift);
3. **Non-parametric paired medians & relative IQR gate (`rIQR <= 5.0%`)**;
4. **Live Class A regression detection**: comparing `Kernighan`, `SWAR-1x`, and manual 4-way unrolled `SWAR-U4` over $N = 262{,}144$ `uint32_t` integers ($1.0\,\text{MiB}$).

## Quick Reproduction

### Linux / macOS (GCC or Clang)
```bash
make test
```

### Windows (MSVC x64 Developer Command Prompt)
```bat
build_msvc.bat
```

## Reference Results (`MSVC 18 x64 /O2`, `r = 15` ABBA)

| Kernel / Paired Ratio | Median | `rIQR` | Gate (`<= 5%`) |
| :--- | :---: | :---: | :---: |
| `Kernighan` (unpaired, $n=30$) | `3,804.70 us` | `1.52%` | PASS |
| `SWAR-1x` (unpaired, $n=30$) | `219.95 us` | `9.37%` | NOISY |
| **Paired `ABBA` (`SWAR-1x / Kern`)** | **`17.13x`** | **`2.89%`** | **PASS** |
| **Paired `ABBA` (`SWAR-U4 / 1x`)** | **`0.75x`** | `5.34%` | **CLASS A (Regression)** |

## Papers & Bitcoin Blockchain Provenance

- **Bilingual Preprints (`CC BY 4.0`):** [English (`EN`)](paper/ZND-01_Adversarial_Benchmarking_ABBA_IQR_EN.pdf) · [Português (`PT-BR`)](paper/ZND-01_Auditoria_Adversarial_Benchmarks_ABBA_IQR_PT-BR.pdf)
- **Prior-Art Anchoring (Bitcoin Block `#980410`):** Independent cryptographic timestamps (`.ots` OpenTimestamps proofs + RegistrarObra certificates in 8 languages for the papers and English for the `v1.0.0` source snapshot) are included in [`proof/registrarobra/`](proof/registrarobra/README.md) ([TX `1805b786…`](https://mempool.space/tx/1805b786c795e3be4f6c78ef1cd86e7b90c4c04162be86f6d902458f685c3748)).

## Methodology Note

*AI-Accelerated Research:* Conception, architecture, experimental hypotheses, engineering decisions, and full accountability belong to the human author (R. Morbeck, Merun Labs). AI coding and editorial assistants were used to accelerate drafting, typesetting, and bilingual editing; all benchmarks and outputs were executed deterministically on real hardware and are independently reproducible with `make test` or `build_msvc.bat`.

## License

Code is released under the **MIT License** (`LICENSE`). Accompanying bilingual papers (`EN` and `PT-BR`) in `paper/` and on Zenodo are licensed under **CC BY 4.0**.
