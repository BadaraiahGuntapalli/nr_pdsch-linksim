# nr-pdsch-linksim

A block-by-block 5G NR PDSCH link-level simulator in MATLAB (5G Toolbox).
Each block of TS 38.212 / TS 38.211 is a separate function with a fixed interface.
A test checks the chain bit-exactly against the toolbox reference.

## Milestones

| # | Milestone | Status |
|---|-----------|--------|
| 1 | Transmitter, bit-exact vs `nrDLSCH` + `nrPDSCH` | **this skeleton** |
| 2 | Receiver, AWGN, perfect channel knowledge → BLER | |
| 3 | DM-RS channel estimation + TDL channel | |
| 4 | HARQ (RV cycling, soft combining) | |
| 5 | MIMO: multi-layer, CDL, precoding | |
| 6 | PT-RS, phase noise, CFO (FR2) | |

## Quick start

```matlab
cd nr-pdsch-linksim
setupPaths
runSingleSlot          % one slot, prints sizes at each block, plots grid/constellation
buildtool              % runs all tests (unit + bit-exact reference)
```

Requires 5G Toolbox (R2022b or later recommended for `buildtool`).

## Layout

```
config/            defaultConfig.m (single source of truth) + scenarios/
src/+nrsim/+tx/    one file per transmitter block (38.212 → 38.211)
src/+nrsim/+util/  helpers (validation, Qm lookup)
sim/               entry-point scripts (the only files you run)
tests/unit/        per-block sanity tests
tests/reference/   bit-exact comparison with 5G Toolbox
docs/              block → spec clause mapping
results/           (gitignored) simulation outputs
```

## Block interface convention

`out = block(in, <parameters>)`. Blocks use no globals and no hard-coded parameters.
`pdschTransmitter` returns `tap`, a struct with the signal at every block boundary.
