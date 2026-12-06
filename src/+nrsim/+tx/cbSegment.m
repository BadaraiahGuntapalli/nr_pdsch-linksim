function cbs = cbSegment(tbCrc, bgn)
%CBSEGMENT Code block segmentation and code block CRC attachment.
%   cbs = nrsim.tx.cbSegment(tbCrc, bgn)
%
%   TS 38.212 §7.2.3 (procedure in §5.2.2).
%   Splits B bits into C code blocks. If C > 1, each block gets a
%   CRC24B. Each block is padded with filler bits (-1) up to
%   K = Kb * Zc, the size the LDPC encoder accepts.
%
%   in : tbCrc  B-by-1 binary (transport block + TB CRC)
%        bgn    LDPC base graph, 1 or 2
%   out: cbs    K-by-C, values 0, 1 or -1 (filler)

cbs = nrCodeBlockSegmentLDPC(tbCrc, bgn);
end