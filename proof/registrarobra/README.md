# Bitcoin Blockchain Provenance (RegistrarObra)

This directory contains independent prior-art proofs anchored in the **Bitcoin mainnet** via [RegistrarObra](https://registrarobra.com.br) (OpenTimestamps / Merkle root anchoring) for **`abba-bench-c17` (`ZND-01`)**.

## Bitcoin Mainnet Anchor Summary

| Field | Value |
| :--- | :--- |
| **Bitcoin Block** | `#980410` |
| **Block Timestamp** | `2026-12-16 12:44:03 UTC` (`16/12/2026 09:44:03 BRT`) |
| **Block Hash** | `00000000000000000001672edf01909c189208998fb4ec8cf4775ebdd2a46cfc` |
| **Bitcoin Transaction (TXID)** | [`1805b786c795e3be4f6c78ef1cd86e7b90c4c04162be86f6d902458f685c3748`](https://mempool.space/tx/1805b786c795e3be4f6c78ef1cd86e7b90c4c04162be86f6d902458f685c3748) |
| **Declared Author / Holder** | `R. Morbeck` (`Merun Labs Ltda · CNPJ 42.879.955/0001-00`) |

## Anchored Artifacts

| Artifact | SHA-256 | Certificates | OpenTimestamps Proof |
| :--- | :--- | :--- | :--- |
| [`paper/ZND-01_Adversarial_Benchmarking_ABBA_IQR_EN.pdf`](../../paper/ZND-01_Adversarial_Benchmarking_ABBA_IQR_EN.pdf) | `1705c3f96349b9f11a6a31cedd309ca3e672be8ab6d31f5a94c1ed9aaf8ddf64` | [`paper-en/`](paper-en/) (8 languages: `pt-BR`, `en`, `es`, `fr`, `it`, `de`, `zh-CN`, `ja`) | [`ots/prova-blockchain-arquivo-CAF53D2D.ots`](ots/prova-blockchain-arquivo-CAF53D2D.ots) |
| [`paper/ZND-01_Auditoria_Adversarial_Benchmarks_ABBA_IQR_PT-BR.pdf`](../../paper/ZND-01_Auditoria_Adversarial_Benchmarks_ABBA_IQR_PT-BR.pdf) | `cc806672f237d5ae425636fd00677b843608da2f7f7af763fafb9031aaa5b057` | [`paper-pt-br/`](paper-pt-br/) (8 languages: `pt-BR`, `en`, `es`, `fr`, `it`, `de`, `zh-CN`, `ja`) | [`ots/prova-blockchain-arquivo-ACE52BE3.ots`](ots/prova-blockchain-arquivo-ACE52BE3.ots) |
| `abba-bench-c17-v1.0.0-src.zip` *(clean source archive of commit `d5480161f4b0107943b09303cd08ae428c1cd8d4`)* | `ecdfcf492434b7c963f3148f1e05b5638e5b9a23ff301bc30a29f0769301b2df` | [`source-v1.0.0/`](source-v1.0.0/) (`en`) | [`ots/prova-blockchain-arquivo-27D40151.ots`](ots/prova-blockchain-arquivo-27D40151.ots) |

## Independent Verification (Zero Third-Party Trust Required)

### 1. Verify Paper SHA-256 Hashes
```bash
sha256sum paper/ZND-01_Adversarial_Benchmarking_ABBA_IQR_EN.pdf \
          paper/ZND-01_Auditoria_Adversarial_Benchmarks_ABBA_IQR_PT-BR.pdf
```

### 2. Verify Independently via OpenTimestamps (`ots`)
```bash
# Requires opentimestamps-client (`pip install opentimestamps-client`)
ots verify proof/registrarobra/ots/prova-blockchain-arquivo-CAF53D2D.ots \
           -f /tmp/v10_anchored.pdf  # extract v1.0 via: git show b324937:paper/ZND-01_Adversarial_Benchmarking_ABBA_IQR_EN.pdf

ots verify proof/registrarobra/ots/prova-blockchain-arquivo-ACE52BE3.ots \
           -f /tmp/v10_anchored.pdf  # extract v1.0 via: git show b324937:paper/ZND-01_Auditoria_Adversarial_Benchmarks_ABBA_IQR_PT-BR.pdf
```

### 3. Verify Online
- **Bitcoin Explorer:** https://mempool.space/tx/1805b786c795e3be4f6c78ef1cd86e7b90c4c04162be86f6d902458f685c3748
- **RegistrarObra Public Portal:**
  - Paper EN: https://registrarobra.com.br/verificar?hash=1705c3f96349b9f11a6a31cedd309ca3e672be8ab6d31f5a94c1ed9aaf8ddf64
  - Paper PT-BR: https://registrarobra.com.br/verificar?hash=cc806672f237d5ae425636fd00677b843608da2f7f7af763fafb9031aaa5b057
  - Source `v1.0.0`: https://registrarobra.com.br/verificar?hash=ecdfcf492434b7c963f3148f1e05b5638e5b9a23ff301bc30a29f0769301b2df

> **Version Provenance Note (`v1.0` Anchor vs. `v1.2` PDFs):** The SHA-256 digests and OpenTimestamps (`.ots`) proofs in this directory anchor the **initial `v1.0` release** prior to subsequent `v1.1`/`v1.2` academic revisions. To verify the `.ots` proofs against the exact anchored `v1.0` bytes, extract the `v1.0` file via `git show b324937:paper/<file>.pdf > /tmp/v10.pdf` (when present in repository history) or use the original `v1.0` Zenodo archival zip rather than passing the revised `v1.2` PDF in `paper/`.
