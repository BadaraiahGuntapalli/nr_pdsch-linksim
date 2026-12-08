function [waveform, info] = ofdmModulate(carrier, grid)
%OFDMMODULATE OFDM baseband signal generation for one slot.
%   [waveform, info] = nrsim.tx.ofdmModulate(carrier, grid)
%
%   TS 38.211 §5.3.1.
%   For each OFDM symbol l:
%     1) place the K subcarriers into an Nfft-point grid, centred on DC:
%        subcarrier k -> frequency (k - K/2) * SCS  -> FFT bin mod(k-K/2, Nfft)
%     2) inverse FFT -> Nfft time samples
%     3) prepend the cyclic prefix (last Ncp samples)
%   No windowing, no upconversion.
%
%   in : carrier   nrCarrierConfig
%        grid      K-by-L-by-P resource grid (subcarriers x symbols x antennas)
%   out: waveform  T-by-P complex baseband samples
%        info      OFDM parameters (Nfft, SampleRate, CP lengths, ...)

info = nrOFDMInfo(carrier);
Nfft = info.Nfft;

K = size(grid, 1);
L = size(grid, 2);
P = size(grid, 3);

% CP length of each symbol in this slot (the long CP is on symbol 0
% of every half-subframe)
symPerSlot   = info.SymbolsPerSlot;
slotInSubfr  = mod(carrier.NSlot, info.SlotsPerSubframe);
cpLens       = info.CyclicPrefixLengths(slotInSubfr*symPerSlot + (1:symPerSlot));

% Subcarrier k (0..K-1) -> FFT bin (MATLAB index)
bins = mod((0:K-1) - K/2, Nfft) + 1;

waveform = zeros(sum(cpLens) + L*Nfft, P);
pos = 0;                                     % write position in the waveform

for l = 1:L
    % 1) map this symbol's subcarriers into the FFT input
    X = zeros(Nfft, P);
    X(bins, :) = reshape(grid(:, l, :), K, P);

    % 2) inverse FFT
    x = ifft(X);

    % 3) add the cyclic prefix
    Ncp = cpLens(l);
    xcp = [x(end-Ncp+1:end, :); x];

    waveform(pos + (1:Ncp+Nfft), :) = xcp;
    pos = pos + Ncp + Nfft;
end
end

%[appendix]{"version":"1.0"}
%---
