## 32-Bit AMBA AXI4-Lite Slave — RTL-to-GDSII Summary (Sky130A)

- **Library:** `sky130_fd_sc_hd` (~555 instances, 209 DFFs)
- **Simulation:** Verified via `tb/tb_axi4_lite_slave.v` (`AXI4_LITE_SIM_DONE`, waveform in `tb/axi_wave.vcd`)
- **Synthesis & PNR:** Yosys + OpenROAD (`met1`–`met3`, CTS, routed DEF/guide)
- **Post-PNR Timing (STA):**
  - Setup (`max`, `_537_` -> `_671_`): **+8.15 (MET)**
  - Hold (`min`, `_534_` -> `_534_`): **+0.46 (MET)**
- **GDS Stream-Out:** `gds/axi4_lite_slave.gds` (~233 KB) via `magic_bin`, synced to `D:\VLSI_Projects\klayout_view\` with `sky130A.lyp` and `docs/axi4_lite_logic.svg`
- **Backups:** `D:\VLSI_Projects\backups\axi4_lite_gds_20261226_0553.tar.gz` and `0604.tar.gz`
- **Signoff / Future Work:** Buffer/fanout optimization for `aresetn` (`DRT-0120`), resolve remaining Magic feedback entries (644), and run full DRC/LVS signoff.
