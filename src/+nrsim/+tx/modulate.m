function sym = modulate(bits, modulation)
%MODULATE Modulation mapping: bits -> complex symbols.
%   sym = nrsim.tx.modulate(bits, modulation)
%
%   TS 38.211 §7.3.1.2 (mappers in §5.1.3 - §5.1.6).
%   Bits are taken in groups of Qm. With s = 1 - 2b (0 -> +1, 1 -> -1):
%     QPSK  : ( s0              + j s1              ) / sqrt(2)
%     16QAM : ( s0(2-s2)        + j s1(2-s3)        ) / sqrt(10)
%     64QAM : ( s0(4-s2(2-s4))  + j s1(4-s3(2-s5))  ) / sqrt(42)
%     256QAM: ( s0(8-s2(4-s4(2-s6))) + j s1(8-s3(4-s5(2-s7))) ) / sqrt(170)
%   Gray mapping, unit average power.
%
%   in : bits        M-by-1 (M a multiple of Qm)
%        modulation  "QPSK", "16QAM", "64QAM" or "256QAM"
%   out: sym         (M/Qm)-by-1 complex symbols

Qm = nrsim.util.bitsPerSymbol(modulation);

b = reshape(double(bits), Qm, []);   % each column = the Qm bits of one symbol
s = 1 - 2*b;                         % 0 -> +1, 1 -> -1
% Row k of s is bit b(k-1) of every symbol: s(1,:) is s0, s(2,:) is s1, ...

switch Qm
    case 2
        I = s(1,:);
        Q = s(2,:);
        scale = sqrt(2);
    case 4
        I = s(1,:) .* (2 - s(3,:));
        Q = s(2,:) .* (2 - s(4,:));
        scale = sqrt(10);
    case 6
        I = s(1,:) .* (4 - s(3,:) .* (2 - s(5,:)));
        Q = s(2,:) .* (4 - s(4,:) .* (2 - s(6,:)));
        scale = sqrt(42);
    case 8
        I = s(1,:) .* (8 - s(3,:) .* (4 - s(5,:) .* (2 - s(7,:))));
        Q = s(2,:) .* (8 - s(4,:) .* (4 - s(6,:) .* (2 - s(8,:))));
        scale = sqrt(170);
    otherwise
        error('nrsim:modulation', 'Modulation "%s" not supported for PDSCH.', modulation);
end

sym = ((I + 1j*Q) / scale).';        % column vector
end

%[appendix]{"version":"1.0"}
%---
