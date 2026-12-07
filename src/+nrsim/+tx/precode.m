function antGrid = precode(portGrid, W)
%PRECODE Map the antenna-port grid onto physical transmit antennas.
%   antGrid = nrsim.tx.precode(portGrid, W)
%
%   TS 38.211 defines the signal up to the antenna ports (§7.3.1.4).
%   The port -> antenna mapping is gNB implementation (e.g. a 38.214
%   codebook PMI or a beamformer). Wideband precoding: at every RE,
%       [y_1 ... y_Ntx] = [x_0 ... x_(NL-1)] * W
%   Data and DM-RS are precoded with the same W, so the UE estimates the
%   effective channel H*W from the DM-RS.
%
%   in : portGrid  K-by-L-by-NL grid (from reMap)
%        W         NL-by-Ntx precoding matrix, or [] for identity
%   out: antGrid   K-by-L-by-Ntx grid

if isempty(W)
    antGrid = portGrid;                  % no precoding: antenna p = port p
    return;
end

K  = size(portGrid, 1);
L  = size(portGrid, 2);
NL = size(portGrid, 3);

if size(W, 1) ~= NL
    error('nrsim:precoder', 'W must have %d rows (one per layer), got %d.', ...
        NL, size(W, 1));
end
Ntx = size(W, 2);

% One row per RE, one column per port
X = reshape(portGrid, K*L, NL);

% Precode every RE at once
Y = X * W;                               % (K*L)-by-Ntx

% Back to grid shape, one page per antenna
antGrid = reshape(Y, K, L, Ntx);
end

%[appendix]{"version":"1.0"}
%---
