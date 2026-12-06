function [codeword, tap] = dlschEncode(trBlk, cfg, G)
%DLSCHENCODE Full DL-SCH channel coding chain (TS 38.212 §7.2).
%   [codeword, tap] = nrsim.tx.dlschEncode(trBlk, cfg, G)
%
%   TB CRC -> base graph -> segmentation -> LDPC -> rate matching
%   -> concatenation. Every intermediate signal is returned in TAP.
%
%   in : trBlk     A-by-1 transport block
%        cfg       configuration from defaultConfig()
%        G         bits available on PDSCH (pdschInfo.G)
%   out: codeword  G-by-1 coded bits
%        tap       struct with each block's output

A  = numel(trBlk);
R  = cfg.dlsch.TargetCodeRate;
md = cfg.pdsch.Modulation;
nl = cfg.pdsch.NumLayers;
rv = cfg.dlsch.RV;

tap.trBlk            = trBlk;
[tap.tbCrc, tap.crcType] = nrsim.tx.tbCrcAttach(trBlk);           % §7.2.1
tap.bgn              = nrsim.tx.ldpcBaseGraph(A, R);              % §7.2.2
tap.cbs              = nrsim.tx.cbSegment(tap.tbCrc, tap.bgn);    % §7.2.3
tap.enc              = nrsim.tx.ldpcEncode(tap.cbs, tap.bgn);     % §7.2.4
[tap.rmCBs, tap.rmInfo] = nrsim.tx.rateMatch(tap.enc, G, rv, md, nl, tap.bgn);  % §7.2.5
codeword             = nrsim.tx.cbConcat(tap.rmCBs);              % §7.2.6
tap.codeword         = codeword;
end