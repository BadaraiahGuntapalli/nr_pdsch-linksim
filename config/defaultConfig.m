function cfg = defaultConfig()
%DEFAULTCONFIG Single source of truth for every link parameter.
%   cfg = defaultConfig() returns a struct with:
%     cfg.carrier  - nrCarrierConfig  (numerology, grid size, cell ID)
%     cfg.pdsch    - nrPDSCHConfig    (allocation, modulation, layers, DM-RS)
%     cfg.dlsch    - DL-SCH parameters (code rate, redundancy version)
%     cfg.tx       - transmitter parameters (precoder)
%     cfg.sim      - simulation control (random seed)
%
%   Scenario files in config/scenarios call this function and override
%   only the fields they need. Blocks never hard-code parameters.

% ---------------- Carrier (TS 38.211 §4.4) ----------------
carrier = nrCarrierConfig;
carrier.SubcarrierSpacing = 30;      % kHz (FR1, numerology mu = 1)
carrier.NSizeGrid         = 52;      % PRBs (20 MHz channel at 30 kHz)
carrier.NStartGrid        = 0;       % grid starts at common RB 0
carrier.NCellID           = 1;       % physical cell ID, 0..1007
carrier.NSlot             = 0;       % slot number within the frame
carrier.NFrame            = 0;       % system frame number

% ---------------- PDSCH (TS 38.211 §7.3.1, TS 38.214) ----------------
pdsch = nrPDSCHConfig;
pdsch.Modulation       = "64QAM";            % QPSK, 16QAM, 64QAM, 256QAM
pdsch.NumLayers        = 1;                  % MIMO layers (1..4 in Milestone 1)
pdsch.PRBSet           = 0:carrier.NSizeGrid-1;   % use all 52 PRBs
pdsch.SymbolAllocation = [0 14];             % [first symbol, number of symbols]
pdsch.MappingType      = "A";                % slot-based scheduling
pdsch.RNTI             = 1;                  % UE identity (used in scrambling)
pdsch.NID              = [];                 % [] -> scrambling uses NCellID

% DM-RS (TS 38.211 §7.4.1.1)
pdsch.DMRS.DMRSConfigurationType   = 1;      % type 1: comb-2 pattern
pdsch.DMRS.DMRSTypeAPosition       = 2;      % first DM-RS in symbol 2
pdsch.DMRS.DMRSAdditionalPosition  = 1;      % one extra DM-RS symbol later
pdsch.DMRS.DMRSLength              = 1;      % single-symbol DM-RS
pdsch.DMRS.NumCDMGroupsWithoutData = 2;      % no data on DM-RS symbols

% PT-RS (TS 38.211 §7.4.1.2) - not needed for FR1 baseline
pdsch.EnablePTRS = false;

% ---------------- DL-SCH (TS 38.212 §7.2) ----------------
cfg.dlsch.TargetCodeRate = 567/1024;   % LDPC code rate R
cfg.dlsch.XOverhead      = 0;          % xOh in the TBS formula
cfg.dlsch.RV             = 0;          % redundancy version 0..3

% ---------------- Transmitter ----------------
cfg.tx.W = [];                         % [] -> no precoding (ports = layers)

% ---------------- Simulation ----------------
cfg.sim.Seed = 42;                     % random seed for reproducibility

% ---------------- Pack into the output struct ----------------
cfg.carrier = carrier;
cfg.pdsch   = pdsch;
end