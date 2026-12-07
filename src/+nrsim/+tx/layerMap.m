function x = layerMap(d, nLayers)
%LAYERMAP Layer mapping for one codeword (1..4 layers).
%   x = nrsim.tx.layerMap(d, nLayers)
%
%   TS 38.211 §7.3.1.3, Table 7.3.1.3-1.
%   Symbols are dealt to the layers in turn:
%       x^(v)(i) = d(NL*i + v),   v = 0..NL-1
%
%   in : d        M-by-1 modulation symbols (M a multiple of NL)
%        nLayers  number of layers, 1..4
%   out: x        (M/NL)-by-NL, column v+1 = layer v

if nLayers < 1 || nLayers > 4
    error('nrsim:layers', 'One codeword supports 1..4 layers, got %d.', nLayers);
end

x = reshape(d, nLayers, []).';
end

%[appendix]{"version":"1.0"}
%---
