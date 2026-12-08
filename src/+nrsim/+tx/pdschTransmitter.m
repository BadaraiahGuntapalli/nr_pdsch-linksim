function [waveform, tap] = pdschTransmitter(cfg, trBlk)
%PDSCHTRANSMITTER Complete PDSCH transmitter for one slot.
%   [waveform, tap] = nrsim.tx.pdschTransmitter(cfg, trBlk)
%
%   TS 38.212 §7.2 (DL-SCH) followed by TS 38.211 §7.3.1 / §7.4.1 / §75.3.1
%   Every intermediate signal is returned in TAP for inspection and tests.
%
%   Milestone 1 scope: one codeword (1..4 layers), full buffer rate
%   matching, one transmission with a fixed RV, wideband precoding.
%   
%   in: cfg         configuration from defaultConfig()
%       trBlk       A-by-1 transport block (A from transportBlockSize)
%   out: waveform   T-by-Ntx complex baseband samples for one slot 
%        tap        struct with every block's output

carrier = cfg.carrier;
pdsch   = cfg.pdsch;
NL      = pdsch.NumLayers;

% ---- Allocation: data positions and bit capacity ----
[pdschInd, pdschInfo] = nrPDSCHIndices(carrier, pdsch);
G = pdschInfo.G;

% ================= TS 38.212: DL-SCH coding =================
[codeword, tap.dlsch] = nrsim.tx.dlschEncode(trBlk, cfg, G);
tap.codeword = codeword;

% ================= TS 38.211: PDSCH =================
tap.scrambled = nrsim.tx.scramble(codeword, carrier, pdsch, 0); % §7.3.1.1
tap.modSym = nrsim.tx.modulate(tap.scrambled, pdsch.Modulation);
tap.layerSym = nrsim.tx.layerMap(tap.modSym, NL);

rs = nrsim.tx.referenceSignals(carrier, pdsch);

tap.portGrid = nrsim.tx.reMap(carrier, NL, ...                     % §7.3.1.4-6
                                {tap.layerSym, rs.dmrsSym, rs.ptrsSym}, ...
                                {pdschInd,     rs.dmrsInd, rs.ptrsInd});

tap.antGrid = nrsim.tx.precode(tap.portGrid, cfg.tx.W);

[waveform, tap.ofdmInfo] = nrsim.tx.ofdmModulate(carrier, tap.antGrid);

tap.waveform = waveform;

% ---- Side information the receiver will need later ----

tap.info.G      = G;
tap.info.pdschInd = pdschInd;
tap.info.pdschInfo = pdschInfo;
tap.info.rs     = rs;

end

%[appendix]{"version":"1.0"}
%---
