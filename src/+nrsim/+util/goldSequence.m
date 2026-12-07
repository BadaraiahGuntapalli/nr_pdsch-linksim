function c = goldSequence(cinit, len)
%GOLDSEQUENCE Length-31 Gold sequence (pseudo-random sequence).
%   c = nrsim.util.goldSequence(cinit, len)
%
%   TS 38.211 §5.2.1.
%     x1(n+31) = x1(n+3) + x1(n)                    mod 2
%     x2(n+31) = x2(n+3) + x2(n+2) + x2(n+1) + x2(n)  mod 2
%     c(n)     = x1(n+Nc) + x2(n+Nc)                mod 2,  Nc = 1600
%   x1 starts as 1,0,0,...,0. x2 starts with the 31 bits of cinit.
%
%   in : cinit  initialisation value (0 .. 2^31-1)
%        len    number of output bits
%   out: c      len-by-1 sequence of 0s and 1s

Nc    = 1600;
total = Nc + len;              % values needed for each register

x1 = zeros(total, 1);
x2 = zeros(total, 1);

% Initial values (MATLAB index i corresponds to spec index n = i-1)
x1(1)    = 1;                  % x1(0) = 1, rest 0
x2(1:31) = bitget(cinit, 1:31);   % bit 1 (LSB) -> x2(0), ..., bit 31 -> x2(30)

% Run the two shift registers
for i = 1:(total - 31)
    x1(i+31) = mod(x1(i+3) + x1(i), 2);
    x2(i+31) = mod(x2(i+3) + x2(i+2) + x2(i+1) + x2(i), 2);
end

% Discard the first Nc values, then combine
c = mod(x1(Nc+1:Nc+len) + x2(Nc+1:Nc+len), 2);
end