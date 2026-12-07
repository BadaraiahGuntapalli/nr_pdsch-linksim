function rs = referenceSignals(carrier, pdsch)
%REFERENCESIGNALS PDSCH DM-RS (and PT-RS if enabled): symbols and positions.
%   rs = nrsim.tx.referenceSignals(carrier, pdsch)
%
%   DM-RS: TS 38.211 §7.4.1.1  (sequence §7.4.1.1.1, mapping §7.4.1.1.2)
%   PT-RS: TS 38.211 §7.4.1.2
%   QPSK symbols from a Gold sequence, initialised per slot and symbol.
%   Indices are 1-based linear indices into the port grid (K x 14 x NL).
%
%   in : carrier  nrCarrierConfig
%        pdsch    nrPDSCHConfig (with DMRS settings)
%   out: rs       struct: dmrsSym, dmrsInd, ptrsSym, ptrsInd

rs.dmrsSym = nrPDSCHDMRS(carrier, pdsch);         % values
rs.dmrsInd = nrPDSCHDMRSIndices(carrier, pdsch);  % positions

if pdsch.EnablePTRS
    rs.ptrsSym = nrPDSCHPTRS(carrier, pdsch);
    rs.ptrsInd = nrPDSCHPTRSIndices(carrier, pdsch);
else
    rs.ptrsSym = complex(zeros(0, pdsch.NumLayers));   % empty, right shape
    rs.ptrsInd = zeros(0, pdsch.NumLayers, 'uint32');
end
end

%[appendix]{"version":"1.0"}
%---
