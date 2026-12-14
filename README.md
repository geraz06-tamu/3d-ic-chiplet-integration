# 3D-IC Chiplet Integration

Physical integration and verification of a six-die CPU-based system on a silicon interposer using Cadence Integrity 3D-IC. Completed as a VLSI Chiplet Design academic project at Texas A&M University, Fall 2026.

![Six-die interposer placement](docs/images/die-placement.png)

## Results

| Metric | Result | Requirement |
|---|---:|---:|
| Interposer area | 7.20 mm² | < 9.00 mm² |
| Nominal die-to-die clearance (from placement table) | 150 µm | ≥ 100 µm |
| Nominal die-to-edge clearance (from placement table) | 150 µm | ≥ 100 µm |
| Design rule check violations | 0 | 0 |
| Connectivity violations | 0 | 0 |
| Maximum simulated temperature | 61.89 °C | < 70 °C |

## System architecture

The system consists of a CPU, neural processing unit (NPU), memory, I/O die, power management die, and clock generator. The dies are integrated on a 3.2 × 2.25 mm silicon interposer.

The project focuses on physical integration rather than the internal RTL or transistor-level design of the individual dies. Die interfaces and power dissipation values were specified by the course project.

## Implementation

### 1. Die placement and logical connectivity

- Created die-definition files containing 72 physical pin positions, including 53 functional pins and 19 no-connect positions.
- Placed the six dies using a coordinate-based placement file and verified spacing and edge clearances.
- Defined black-box Verilog die interfaces and interposer connections, using explicit die-prefixed terminals to resolve connectivity issues.

![Logical inter-die connectivity guides before metal routing](docs/images/logical-connectivity.png)

### 2. Bumps and through-silicon vias

- Configured die-to-interposer microbump contacts for all six dies.
- Classified power, ground and external signal connections and generated package-facing C4 bumps.
- Reduced the minimum C4 bump pitch from 150 µm to 100 µm to accommodate the required contacts.
- Generated 260 C4 bumps (including 214 mechanical dummy bumps) and 27 through-silicon vias (TSVs) for external signal, power and ground connections.

![Package-facing C4 bump distribution](docs/images/c4-bump-layout.png)

### 3. Physical routing and verification

Implemented a seven-stripe M3 power distribution network, connected power and ground structures to bumps and TSVs, and routed remaining signals using NanoRoute.

The final routed design passed `verify_drc` with zero violations and `verifyConnectivity -noAntenna` with zero violations and zero warnings. Antenna verification was not included in the connectivity check.

**Design rule check**

![DRC result showing zero violations](docs/images/drc-verification.png)

**Connectivity check**

![Connectivity result showing zero violations and warnings](docs/images/connectivity-verification.png)

### 4. Thermal analysis

Used Cadence Celsius to evaluate the temperature distribution with a total assigned die power of 0.36 W. The final simulation used a reference temperature of 25 °C and an assumed heat-transfer coefficient of 2500 W/m²·K.

| Die | Assigned power (W) | Maximum simulated temperature (°C) |
|---|---:|---:|
| CPU | 0.10 | 61.42 |
| NPU | 0.15 | 61.89 |
| Memory | 0.04 | 60.47 |
| I/O | 0.03 | 60.48 |
| Power management | 0.03 | 61.16 |
| Clock generator | 0.01 | 60.44 |

![Final simulated thermal distribution](docs/images/thermal-map.png)

The initial model exceeded the thermal limit. After adjusting the assumed cooling boundary condition and correcting excessive die substrate thicknesses in the geometry model, the final simulated maximum temperature was 61.89 °C, approximately 8.11 °C below the target.

This is a simulation result under the stated assumptions, not a measured temperature or a physically implemented cooling solution.

![Celsius thermal results table](docs/images/thermal-results.png)

## Tools and skills

- Cadence Integrity 3D-IC: die planning, stack configuration and physical integration
- Cadence physical-routing tools and NanoRoute: power distribution, signal routing and verification
- Cadence Celsius: thermal simulation and model troubleshooting
- Verilog: black-box interface and structural interconnect definitions
- Physical design concepts: microbumps, C4 bumps, TSVs, interposer floorplanning, DRC and connectivity verification

## Repository contents

| Directory | Contents |
|---|---|
| [`design/`](design/) | Archived die dimensions, pin definitions, placement and net reference tables |
| [`netlist/`](netlist/) | Original structural Verilog files (`top.v`, `submodule.v`) |
| [`scripts/`](scripts/) | Curated original Tcl routing commands and an offline archive checker |
| [`results/`](results/) | Original thermal CSV outputs for five runs and final verification reports (host identifiers removed) |
| [`docs/`](docs/) | Engineering screenshots and implementation notes |

### Inspect the archived results locally

With Python 3, run from the repository root:

```sh
python scripts/check_archive.py
```

The checker was added during portfolio preparation and tests the reference tables, nominal rectangular clearances and archived results. It does not rerun DRC, simulate the Verilog, or perform thermal analysis. The Tcl excerpt requires a prepared Cadence routing database and has not been replay-tested. The Verilog describes black-box interfaces and physical connectivity; it is not executable functional CPU RTL.

See [implementation notes](docs/implementation.md) for the thermal run history and archive limitations.

## Scope and limitations

This repository is a source-and-results portfolio of an academic physical-integration project, not a complete reproducible chip design or fabricated device. The screenshots document placement, connectivity guides, bump distribution and verification results; a standalone final routed-metal screenshot is not included. Course-supplied files, PDKs, tool databases and original design checkpoints are not distributed here.
