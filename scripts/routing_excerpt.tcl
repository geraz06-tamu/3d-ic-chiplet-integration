# Curated from original Integrity command history (integrity.cmd2).
# Requires a prepared INTERPOSER routing database already loaded in Cadence.
# Historical command excerpt; not independently replay-tested. Run only on a copy.

deselectAll
editSelect -layer TSV -object_type Via
editChangeStatus -to COVER
deselectAll
saveDesign final_before_routing.enc
setAddStripeMode -stacked_via_bottom_layer M3 -stacked_via_top_layer AP
addStripe -number_of_sets 1 -start 700 -width 10 -spacing 190 -direction horizontal -area {0 0 3200 2250} -nets {VDD_IO CG_GND VDD_MEM VDD_CLK C4S_battery VDD_CPU VDD_NPU} -layer M3
fcroute -type power -layerChangeBotLayer M3 -layerChangeTopLayer AP -routeWidth 6 -area {0 0 3200 2250}
fcroute -type power -layerChangeBotLayer M1 -layerChangeTopLayer AP -routeWidth 6 -area {0 0 3200 2250} -connectTsvToRingStripe
deselectAll
setNanoRouteMode -reset
setNanoRouteMode -routeConnectToBump true
routeDesign
deselectAll
clearDrc
verifyConnectivity -noAntenna
verify_drc
saveDesign final_verified_routing.enc
