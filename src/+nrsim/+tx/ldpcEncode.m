function enc = ldpcEncode(cbs, bgn)
%LDPCENCODE LDPC channel coding of each code block.
%   enc = nrsim.tx.ldpcEncode(cbs, bgn)
%
%   TS 38.212 §7.2.4 (procedure in §5.3.2).
%   Each column (code block) of K bits is encoded with the lifted
%   base graph BGn. The first 2*Zc systematic bits are punctured, so
%   N = 66*Zc (BG1) or 50*Zc (BG2). Filler bits stay -1.
%
%   in : cbs  K-by-C (values 0, 1, -1)
%        bgn  LDPC base graph, 1 or 2
%   out: enc  N-by-C encoded blocks

enc = nrLDPCEncode(cbs, bgn);
end