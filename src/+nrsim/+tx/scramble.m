function [out, c] = scramble(codeword, carrier, pdsch, q)
%SCRAMBLE PDSCH bit scrambling.
%   [out, c] = nrsim.tx.scramble(codeword, carrier, pdsch, q)
%
%   TS 38.211 §7.3.1.1.
%   out(i) = (codeword(i) + c(i)) mod 2, with the Gold sequence c
%   initialised by  c_init = n_RNTI * 2^15 + q * 2^14 + n_ID.
%   n_ID = pdsch.NID if set, otherwise the cell ID.
%
%   in : codeword  G-by-1 bits
%        q         codeword index (0 or 1)
%   out: out      G-by-1 scrambled bits
%        c        G-by-1 scrambling sequence (for checks)

if isempty(pdsch.NID)
    nID = carrier.NCellID;
else
    nID = pdsch.NID;
end

cinit = pdsch.RNTI * 2^15 + q * 2^14 + nID;
c     = nrsim.util.goldSequence(cinit, numel(codeword));
out   = int8(mod(double(codeword) + c, 2));
end