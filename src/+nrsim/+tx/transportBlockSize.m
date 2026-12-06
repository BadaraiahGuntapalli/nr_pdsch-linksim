function [tbs, pdschInfo] = transportBlockSize(cfg)
%TRANSPORTBLOCKSIZE Transport block size for the configured PDSCH allocation.
%   [tbs, pdschInfo] = nrsim.tx.transportBlockSize(cfg)
%
%   TS 38.214 §5.1.3.2.
%   Uses the data REs per PRB (after DM-RS overhead) from nrPDSCHIndices,
%   then the 3GPP TBS formula via nrTBS.
%
%   in : cfg        configuration struct from defaultConfig()
%   out: tbs        transport block size A (information bits)
%        pdschInfo  allocation info (NREPerPRB, G, Gd, ...)

[~, pdschInfo] = nrPDSCHIndices(cfg.carrier, cfg.pdsch);

tbs = nrTBS(cfg.pdsch.Modulation, ...
            cfg.pdsch.NumLayers, ...
            numel(cfg.pdsch.PRBSet), ...
            pdschInfo.NREPerPRB, ...
            cfg.dlsch.TargetCodeRate, ...
            cfg.dlsch.XOverhead);

end
