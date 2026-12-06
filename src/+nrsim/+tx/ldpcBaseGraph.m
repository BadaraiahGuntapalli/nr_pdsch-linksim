function bgn = ldpcBaseGraph(A, R)
%LDPCBASEGRAPH LDPC base graph selection.
%   bgn = nrsim.tx.ldpcBaseGraph(A, R)
%
%   TS 38.212 §7.2.2.
%   BG2 if A <= 292, or (A <= 3824 and R <= 0.67), or R <= 0.25.
%   Otherwise BG1.
%
%   in : A    transport block size (bits, before CRC)
%        R    target code rate
%   out: bgn  1 or 2

if A <= 292 || (A <= 3824 && R <= 0.67) || R <= 0.25
    bgn = 2;
else
    bgn = 1;
end
end