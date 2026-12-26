
# 32-Bit AMBA AXI4-Lite Slave — RTL-to-GDSII on Sky130A

End-to-end open-source ASIC implementation of a **32-bit AMBA AXI4-Lite Slave** targeting the **SkyWater 130nm (`sky130_fd_sc_hd`)** standard-cell library, covering RTL design, testbench verification, gate-level synthesis, OpenROAD physical design (floorplanning, placement, CTS, routing, and STA), and GDSII stream-out.

## AMBA AXI4-Lite Protocol Overview
AMBA AXI4-Lite is a lightweight, single-beat memory-mapped bus interface derived from AXI4, well suited for control/status registers and peripheral slaves:
- **Five Independent Channels:** Write Address (`AW`), Write Data (`W`), Write Response (`B`), Read Address (`AR`), and Read Data (`R`).
- **Handshake Semantics:** Transfers complete on a `VALID`/`READY` handshake without burst overhead, simplifying slave decode and response logic.
- **32-Bit Slave Role:** Accepts 32-bit aligned addresses/data, updates internal register space on write handshakes, and returns read data plus response status (`OKAY`).

## Standard Cells & Implementation Details
- **Target Library:** `sky130_fd_sc_hd` (high-density SkyWater 130nm standard-cell library)[span_3](start_span)[span_3](end_span)[span_4](start_span)[span_4](end_span)
- **Cell Footprint:** ~555 instances total, including ~239 flip-flops (DFFs) for state/register storage and AXI channel control[span_5](start_span)[span_5](end_span)[span_6](start_span)[span_6](end_span)
- **Tooling Stack:** Yosys (synthesis), OpenROAD (floorplan, placement, CTS, routing, STA), Magic/KLayout (GDSII & layer inspection with `sky130A.lyp`), Icarus Verilog / GTKWave (`axi_wave.vcd`)[span_7](start_span)[span_7](end_span)[span_8](start_span)[span_8](end_span)[span_9](start_span)[span_9](end_span)[span_10](start_span)[span_10](end_span)

## Timing Signoff (STA)
- **Setup (Max Path):** **+8.15 ns (MET)**[span_11](start_span)[span_11](end_span)
- **Hold (Min Path):** **+0.46 ns (MET)**[span_12](start_span)[span_12](end_span)
- **Reports:** `pd/timing_max.rpt` and `pd/timing_min.rpt`[span_13](start_span)[span_13](end_span)[span_14](start_span)[span_14](end_span)[span_15](start_span)[span_15](end_span)[span_16](start_span)[span_16](end_span)

## Visual Artifacts

### RTL-to-GDSII Flow
![RTL-to-GDSII Flow](tb/rtl_to_gdsii.png)

### Simulation Waveforms
![Simulation Waveforms](tb/waveforms.png)


## Repository Structure
```text
.
├── README.md
├── .gitignore
├── docs/
│   ├── axi4_lite_logic.dot
│   └── axi4_lite_logic.svg
├── gds/
│   ├── axi4_lite_slave.gds
│   ├── axi4_lite_slave.route_guide
│   ├── axi4_lite_slave_cts.def
│   └── axi4_lite_slave_routed.def
├── pd/
│   ├── run_axi_openroad.tcl
│   ├── timing_max.rpt
│   └── timing_min.rpt
├── rtl/
│   └── axi4_lite_slave.v
├── synth/
│   ├── axi4_lite_sky130_netlist.v
│   ├── axi4_lite_slave_netlist.v
│   └── axi4_lite_post_pnr.v
└── tb/
    ├── axi4_lite_logic.svg
    ├── axi4_lite_slave.gds
    ├── axi_wave.vcd
    ├── rtl_to_gdsii.png
    ├── sky130A.lyp
    ├── tb_axi4_lite_slave.v
    └── waveforms.png



