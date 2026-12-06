function Qm = bitsPerSymbol(modulation)
%BITSPERSYMBOL Modulation order Qm for an NR modulation scheme.
%   Qm = nrsim.util.bitsPerSymbol("64QAM")  % returns 6
switch upper(string(modulation))
    case "PI/2-BPSK", Qm = 1;
    case "QPSK",      Qm = 2;
    case "16QAM",     Qm = 4;
    case "64QAM",     Qm = 6;
    case "256QAM",    Qm = 8;
    case "1024QAM",   Qm = 10;
    otherwise
        error("nrsim:badModulation", "Unknown modulation ""%s"".", modulation);
end
end