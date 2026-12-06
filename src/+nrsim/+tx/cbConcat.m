function codeword = cbConcat(rmCBs)
%CBCONCAT Code block concatenation.
%   codeword = nrsim.tx.cbConcat(rmCBs)
%
%   TS 38.212 §7.2.6 (procedure in §5.5).
%   Joins the rate-matched code blocks, in order, into one codeword.
%
%   in : rmCBs     1-by-C cell, rmCBs{r} is E_r-by-1
%   out: codeword  G-by-1, G = sum of all E_r
codeword = vertcat(rmCBs{:});
end