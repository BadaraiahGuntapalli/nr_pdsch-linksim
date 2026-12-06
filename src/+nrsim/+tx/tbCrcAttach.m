function [out, crcType] = tbCrcAttach(trBlk)
%TBCRCATTACH Transport block CRC attachment.
%   [out, crcType] = nrsim.tx.tbCrcAttach(trBlk)
%
%   TS 38.212 §7.2.1.
%   CRC24A if A > 3824 bits, otherwise CRC16 (polynomials in §5.1).
%   The CRC bits are appended after the transport block bits.
%
%   in : trBlk    A-by-1 binary transport block
%   out: out      B-by-1 binary, B = A + L
%        crcType  '24A' or '16'

A = numel(trBlk);

if A > 3824
    crcType = '24A';     % L = 24
else
    crcType = '16';      % L = 16
end

out = nrCRCEncode(trBlk, crcType);
end