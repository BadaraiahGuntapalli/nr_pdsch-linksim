function [rmCBs, info] = rateMatch(enc, G, rv, modulation, nLayers, bgn)
%RATEMATCH LDPC rate matching, one code block at a time.
%   [rmCBs, info] = nrsim.tx.rateMatch(enc, G, rv, modulation, nLayers, bgn)
%
%   TS 38.212 §7.2.5 (procedure in §5.4.2).
%     1) E_r per code block                         (§5.4.2.1)
%     2) bit selection from the circular buffer,
%        starting at k0(rv), skipping filler bits   (§5.4.2.1)
%     3) bit interleaving over Qm segments          (§5.4.2.2)
%   Full-buffer rate matching (Ncb = N), all code blocks scheduled.
%
%   in : enc         N-by-C encoded code blocks (values 0, 1, -1)
%        G           total bits available for the transport block
%        rv          redundancy version, 0..3
%        modulation  e.g. "64QAM"
%        nLayers     number of layers
%        bgn         LDPC base graph, 1 or 2
%   out: rmCBs       1-by-C cell, rmCBs{r} is E_r-by-1
%        info        struct with E, k0, Ncb, Zc

[N, C] = size(enc);
Qm     = nrsim.util.bitsPerSymbol(modulation);

% Lifting size from the encoded length: N = 66*Zc (BG1) or 50*Zc (BG2)
if bgn == 1
    Zc = N / 66;
else
    Zc = N / 50;
end
Ncb = N;                                   % full buffer (no LBRM)

% ---- 1) E_r for each code block (§5.4.2.1) ----
E = computeE(G, C, nLayers, Qm);

% ---- starting position k0 (Table 5.4.2.1-2) ----
k0 = computeK0(rv, bgn, Ncb, Zc);

% ---- 2) bit selection + 3) interleaving, per code block ----
rmCBs = cell(1, C);
for r = 1:C
    e        = bitSelection(enc(:, r), E(r), k0, Ncb);
    rmCBs{r} = bitInterleave(e, Qm);
end

info.E   = E;
info.k0  = k0;
info.Ncb = Ncb;
info.Zc  = Zc;
end

% ======================= local functions =======================

function E = computeE(G, C, nLayers, Qm)
% Share G bits among C code blocks, in whole symbols (NL*Qm bits each).
base = nLayers * Qm;
Gp   = G / base;                           % total number of symbols
E    = zeros(1, C);
for r = 0:C-1
    if r <= C - mod(Gp, C) - 1
        E(r+1) = base * floor(Gp / C);     % first blocks: rounded down
    else
        E(r+1) = base * ceil(Gp / C);      % last blocks: rounded up
    end
end
end

function k0 = computeK0(rv, bgn, Ncb, Zc)
% Starting position in the circular buffer for each RV.
if bgn == 1
    num = [0 17 33 56];   den = 66;
else
    num = [0 13 25 43];   den = 50;
end
k0 = floor(num(rv+1) * Ncb / (den * Zc)) * Zc;
end

function e = bitSelection(d, E, k0, Ncb)
% Read E bits from the circular buffer d, starting at k0,
% skipping filler bits (-1).
e = zeros(E, 1, 'int8');
k = 0;                                     % bits collected so far
j = 0;                                     % steps taken around the circle
while k < E
    bit = d(mod(k0 + j, Ncb) + 1);         % +1: MATLAB indexes from 1
    if bit ~= -1
        e(k+1) = bit;
        k = k + 1;
    end
    j = j + 1;
end
end

function f = bitInterleave(e, Qm)
% Split e into Qm segments, then take one bit from each segment in turn.
E   = numel(e);
seg = reshape(e, E/Qm, Qm);                % column i = segment i
f   = reshape(seg.', [], 1);               % read across segments
end