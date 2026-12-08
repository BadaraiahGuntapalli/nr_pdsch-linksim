classdef tTxVsToolbox < matlab.unittest.TestCase
    %TTXVSTOOLBOX Bit-exact check of the full PDSCH transmitter vs 5G Toolbox.
    %   Ours:      nrsim.tx.pdschTransmitter (block by block)
    %   Reference: nrDLSCH -> nrPDSCH -> grid + DM-RS -> nrOFDMModulate
    %
    %   The parameters cover CRC16 and CRC24A, LDPC BG1 and BG2, one and
    %   several code blocks, all RVs, and 1/2/4 layers.

    properties (TestParameter)
        Modulation = {"QPSK", "16QAM", "64QAM", "256QAM"};
        NumLayers  = {1, 2, 4};
        RV         = {0, 1, 2, 3};
        CodeRate   = struct('low', 120/1024, 'high', 772/1024);
        NumPRB     = struct('small', 4, 'full', 52);
    end

    methods (TestClassSetup)
        function addPaths(~)
            root = fileparts(fileparts(fileparts(mfilename('fullpath'))));
            run(fullfile(root, 'setupPaths.m'));
        end
    end

    methods (Test)
        function bitExact(tc, Modulation, NumLayers, RV, CodeRate, NumPRB)
            % ---- Configuration for this combination ----
            cfg = defaultConfig();
            cfg.pdsch.Modulation     = Modulation;
            cfg.pdsch.NumLayers      = NumLayers;
            cfg.pdsch.PRBSet         = 0:NumPRB-1;
            cfg.dlsch.TargetCodeRate = CodeRate;
            cfg.dlsch.RV             = RV;
            cfg.tx.W                 = [];

            rng(1);
            tbs   = nrsim.tx.transportBlockSize(cfg);
            trBlk = randi([0 1], tbs, 1, 'int8');

            % ---- Ours ----
            [wave, tap] = nrsim.tx.pdschTransmitter(cfg, trBlk);

            % ---- Toolbox reference ----
            carrier = cfg.carrier;
            pdsch   = cfg.pdsch;
            [pdschInd, pdschInfo] = nrPDSCHIndices(carrier, pdsch);

            dlsch = nrDLSCH('TargetCodeRate', CodeRate);
            setTransportBlock(dlsch, trBlk);
            cwRef  = dlsch(Modulation, NumLayers, pdschInfo.G, RV);
            symRef = nrPDSCH(carrier, pdsch, cwRef);

            gridRef = nrResourceGrid(carrier, NumLayers);
            gridRef(pdschInd) = symRef;
            gridRef(nrPDSCHDMRSIndices(carrier, pdsch)) = nrPDSCHDMRS(carrier, pdsch);
            waveRef = nrOFDMModulate(carrier, gridRef, 'Windowing', 0);

            % ---- Compare at each major boundary ----
            tc.verifyEqual(double(tap.codeword), double(cwRef), ...
                'TS 38.212 output (codeword) differs from nrDLSCH.');

            tc.verifyEqual(tap.layerSym, symRef, 'AbsTol', 1e-12, ...
                'Layer symbols differ from nrPDSCH.');

            tc.verifyEqual(tap.portGrid, gridRef, 'AbsTol', 1e-12, ...
                'Resource grid differs.');

            scale = (wave(:)' * waveRef(:)) / (wave(:)' * wave(:));
            tc.verifyEqual(waveRef, scale * wave, 'AbsTol', 1e-9, ...
                'OFDM waveform differs (beyond a constant power scale).');
        end
    end
end