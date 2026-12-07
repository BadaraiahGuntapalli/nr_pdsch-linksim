function grid = reMap(carrier, nPorts, symList, indList)
%REMAP Map PDSCH data and reference signals onto the antenna-port grid.
%   grid = nrsim.tx.reMap(carrier, nPorts, symList, indList)
%
%   TS 38.211 §7.3.1.4 (antenna port mapping),
%             §7.3.1.5 (mapping to VRBs: frequency first, then time),
%             §7.3.1.6 (VRB -> PRB; non-interleaved: VRB n = PRB n).
%   The positions come from nrPDSCHIndices / nrPDSCHDMRSIndices, which
%   already follow the spec's mapping order.
%
%   in : carrier  nrCarrierConfig
%        nPorts   number of antenna ports (= number of layers)
%        symList  cell array of symbol sets, e.g. {data, dmrs, ptrs}
%        indList  cell array of matching linear indices
%   out: grid     K-by-14-by-nPorts complex resource grid

grid = nrResourceGrid(carrier, nPorts);       % all zeros, right size

for n = 1:numel(symList)
    grid(indList{n}) = symList{n};
end
end

%[appendix]{"version":"1.0"}
%---
