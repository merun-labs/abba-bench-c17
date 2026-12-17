# abba-bench-c17

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![Standard: ISO C17](https://img.shields.io/badge/Standard-ISO%20C17-00599C.svg)]()
[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25294442.svg)](https://doi.org/10.5281/zenodo.25294442)

**Reproducible artifact for ZND-01 (`v1.2.0`):** *"An Adversarial Benchmarking Protocol for Low-Level C/SIMD Systems"* (R. Morbeck, Merun Labs, Brasília, DF, Brazil · [ORCID 0009-0009-8291-4263](https://orcid.org/0009-0009-8291-4263)).

## Overview (`v1.2.0` — ACM / IEEE / USENIX Empirical Grade)

A zero-dependency ISO C17 reference implementation demonstrating:
1. **Bit-exact functional parity** checked before any timing begins (including sub-100 ns batched inputs);
2. **Symmetric `ABBA` interleaving** (`r = 15` rounds, Core 2 thread pinning, canceling first-order linear thermal/DVFS drift);
3. **Complete non-parametric inference**: paired medians, deterministic `B = 4,000` **95% percentile bootstrap CIs**, **exact two-sided $2^{15}$ Wilcoxon signed-rank $p$-values**, **Cliff's $\delta$ effect size**, and a fail-closed **`rIQR <= 5.0%` gate**;
4. **Sub-100 ns micro-batching** (`B = 100,000` single-word calls) and **3-compiler disassembly root-cause proof** exposing how manual 4-way unrolling (`SWAR-U4`) swings across `MSVC 19.50` (`0.756x` regression), `GCC 13.3.0` (`~2.39x` SLP win), and `GCC 15.2.0` (`0.997x` parity).

## Quick Reproduction

### Linux / macOS (GCC or Clang)
```bash
make test
```

### Windows (MSVC x64 Developer Command Prompt)
```bat
build_msvc.bat
```

## Dual-Silicon Bare-Metal Results (`r = 15` ABBA, Core 2 pinned; v1.2 Linux log in [`results/linux_arrow_lake_v12.txt`](results/linux_arrow_lake_v12.txt))

| Host / Compiler | Kernel / Paired Ratio | Median | 95% Boot CI | `rIQR` | Wilcoxon $p$ | Cliff $\delta$ | Gate |
| :--- | :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **AMD Zen 2 / MSVC 19.50** | `ABBA SWAR-1x / Kern` | **`17.637x`** | `[17.159, 17.709]` | **`2.87%`** | `6.10e-05` | `+1.00` | **PASS** |
| **AMD Zen 2 / MSVC 19.50** | `ABBA SWAR-U4 / 1x` | **`0.756x`** | `[0.752, 0.759]` | **`1.11%`** | `6.10e-05` | `-1.00` | **REGR. (0 SIMD)** |
| **AMD Zen 2 / MSVC 19.50** | `ABBA 1w SWAR/Kern` (`B=100k`) | **`8.835x`** | `[8.693, 8.875]` | **`1.83%`** | `6.10e-05` | `+1.00` | **PASS** |
| **Intel Arrow Lake / GCC 15.2** | `ABBA SWAR-1x / Kern` (R1 DVFS) | **`42.623x`** | `[42.269, 42.733]` | **`1.11%`** | `6.10e-05` | `+1.00` | **PASS (`12.6%→1.1%`)** |
| **Intel Arrow Lake / GCC 15.2** | `ABBA SWAR-U4 / 1x` (R2) | **`0.997x`** | `[0.993, 0.998]` | **`0.51%`** | `8.36e-03` | `-0.72` | **PARITY (Both SIMD)** |
| **Intel Arrow Lake / GCC 15.2** | `ABBA 1w SWAR/Kern` (`B=100k`) | **`10.601x`** | `[10.533, 10.698]` | **`1.36%`** | `6.10e-05` | `+1.00` | **PASS** |

## Papers & Bitcoin Blockchain Provenance

- **Bilingual Preprints (`v1.2`, `CC BY 4.0`):** [English (`EN`)](paper/ZND-01_Adversarial_Benchmarking_ABBA_IQR_EN.pdf) · [Português (`PT-BR`)](paper/ZND-01_Auditoria_Adversarial_Benchmarks_ABBA_IQR_PT-BR.pdf)
- **v1.2.0 Bare-Metal Linux Verification (`results/linux_arrow_lake_v12.txt`):** Confirmed `SWAR-1x/Kern = 42.747x` (`rIQR 2.49%`), `SWAR-U4/1x = 0.997x` (`rIQR 0.26%`, exact Wilcoxon directly on $\ln S_k$: $p = 1.51 \times 10^{-2}$), round-convergence sweep `R_CONVERGENCE_PAIR1`, and `batch_lcg_bits = 1,600,993` at $B=10^5$.
- **Prior-Art Anchoring (Bitcoin Block `#980410`):** Independent cryptographic timestamps (`.ots` OpenTimestamps proofs + RegistrarObra certificates in 8 languages for `v1.0` papers and English for the `v1.0.0` source snapshot) are archived in [`proof/registrarobra/`](proof/registrarobra/README.md) ([TX `1805b786…`](https://mempool.space/tx/1805b786c795e3be4f6c78ef1cd86e7b90c4c04162be86f6d902458f685c3748)).

## Methodology Note

*AI-Accelerated Research:* Conception, architecture, experimental hypotheses, engineering decisions, and full accountability belong to the human author (R. Morbeck, Merun Labs). AI coding and editorial assistants were used to accelerate drafting, typesetting, and bilingual editing; all benchmarks and outputs were executed deterministically on real bare-metal hardware and are independently reproducible with `make test` or `build_msvc.bat`.

## License

Code is released under the **MIT License** (`LICENSE`). Accompanying bilingual papers (`EN` and `PT-BR`) in `paper/` and on Zenodo are licensed under **CC BY 4.0**.
