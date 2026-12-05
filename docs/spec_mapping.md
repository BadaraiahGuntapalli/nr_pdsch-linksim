# PDSCH transmitter: block → spec → code

| # | Block | Spec clause | Function | Toolbox primitive | In → Out |
|---|-------|-------------|----------|-------------------|----------|
| 0 | TB size | 38.214 §5.1.3.2 | `nrsim.tx.transportBlockSize` | `nrTBS` | cfg → A |
| 1 | TB CRC attachment | 38.212 §7.2.1 | `nrsim.tx.tbCrcAttach` | `nrCRCEncode` | A → B = A+L |
| 2 | LDPC base graph selection | 38.212 §7.2.2 | (in `nrDLSCHInfo`) | `nrDLSCHInfo` | A, R → BG1/BG2 |
| 3 | CB segmentation + CB CRC | 38.212 §7.2.3, §5.2.2 | `nrsim.tx.cbSegment` | `nrCodeBlockSegmentLDPC` | B → K×C |
| 4 | LDPC encoding | 38.212 §7.2.4, §5.3.2 | `nrsim.tx.ldpcEncode` | `nrLDPCEncode` | K×C → N×C |
| 5 | Rate matching | 38.212 §7.2.5, §5.4.2 | `nrsim.tx.rateMatch` | `nrRateMatchLDPC` (per CB) | N×C → {E_r} |
| 6 | CB concatenation | 38.212 §7.2.6, §5.5 | `nrsim.tx.cbConcat` | — | {E_r} → G |
| 7 | Scrambling | 38.211 §7.3.1.1, §5.2.1 | `nrsim.tx.scramble` | `nrPDSCHPRBS` | G → G |
| 8 | Modulation | 38.211 §7.3.1.2, §5.1 | `nrsim.tx.modulate` | `nrSymbolModulate` | G → G/Qm |
| 9 | Layer mapping | 38.211 §7.3.1.3 | `nrsim.tx.layerMap` | `nrLayerMap` | M → M/NL × NL |
| 10 | DM-RS / PT-RS | 38.211 §7.4.1.1 / §7.4.1.2 | `nrsim.tx.referenceSignals` | `nrPDSCHDMRS`, `nrPDSCHPTRS` | cfg → symbols+indices |
| 11 | Precoding | 38.211 §7.3.1.4 + implementation | `nrsim.tx.precode` | `nrPDSCHPrecode` | ports → antennas |
| 12 | RE mapping (VRB→PRB) | 38.211 §7.3.1.5–6 | `nrsim.tx.reMap` | `nrResourceGrid` + indices | symbols → K×L×P |
| 13 | OFDM (iFFT + CP) | 38.211 §5.3.1 | `nrsim.tx.ofdmModulate` | `nrOFDMModulate` | grid → T×P |

Reference for the bit-exact test: `nrDLSCH` (rows 1–6) and `nrPDSCH` (rows 7–9).
