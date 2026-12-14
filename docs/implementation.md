# Implementation notes

## Source provenance

The Verilog files, pin and reference tables, placement export, thermal CSVs and verification reports were recovered from the original project archive. The Tcl file is a curated excerpt of the recorded routing session, with GUI navigation removed. The Python checker is new portfolio tooling, not part of the original coursework.

The pin descriptions and power values follow the academic project specification. The original structural netlist is preserved without modification; it contains black-box die modules and connectivity assignments rather than behavioral models. No functional simulation or electrical equivalence claim is made.

## Thermal run history

| Archived run | Peak temperature (°C) |
|---|---:|
| 111926_101135_1755200 | 277.914 |
| 111926_101511_1758472 | 67.8557 |
| 120226_000012_2309708 | 67.8557 |
| 120226_084731_2969083 | 67.8557 |
| 120226_153535_3823487 | 61.8944 |

The project report attributes the first improvement to changing the assumed heat-transfer coefficient from 350 to 2500 W/m²·K and the final improvement to correcting die substrate thickness. The repeated intermediate runs are retained as recorded; they are not independent performance improvements.

## Placement

Nominal clearance calculated using the die reference table and rectangular footprints is 150 µm for both die-to-die and die-to-edge spacing. This calculation does not include bump or other layer geometries and is not a substitute for actual layout measurements.

## Verification

The December 2 reports record zero DRC violations and no connectivity problems or warnings using `verifyConnectivity -noAntenna`. These are archived tool results, not verification performed during portfolio preparation.

## Reproduction limits

No PDK, technology LEF, binary tool databases, full simulation meshes, tool license information, or raw command/session logs are distributed. The complete project archive should remain private. The files in this repository are not sufficient to restore a Cadence session.
