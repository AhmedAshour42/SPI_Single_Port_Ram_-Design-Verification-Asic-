simSetSimulator "-vcssv" -exec "simv_debug" -args \
           "-lca -a compile.log -cm_runsilent -cm line+cond+fsm+branch+tgl +UVM_NO_RELNOTES +UVM_CONFIG_DB_TRACE +UVM_PHASE_TRACE +define+FSDB +vcs+initreg+random +vcs+flush+all +v2k -ucli"
debImport "-dbdir" "simv_debug.daidir"
debLoadSimResult \
           /home/ICer/Documents/Ahmed_Ashour/interviews_copy/spi/slave/wave.fsdb
wvCreateWindow
srcDeselectAll -win $_nTrace1
srcHBSelect "top.uut.spi_slave_inst" -win $_nTrace1
srcSetScope -win $_nTrace1 "top.uut.spi_slave_inst" -delim "."
srcHBDrag -win $_nTrace1
srcDeselectAll -win $_nTrace1
srcSelect -win $_nTrace1 -range {2 10 1 12 2 5}
srcAddSelectedToWave -clipboard -win $_nTrace1
wvDrop -win $_nWave2
wvSelectGroup -win $_nWave2 {G2}
wvSelectGroup -win $_nWave2 {G2}
wvSelectGroup -win $_nWave2 {G2}
srcDeselectAll -win $_nTrace1
srcSelect -signal "enable_read_address" -line 17 -pos 1 -win $_nTrace1
srcHBSelect "top.uut.serializer_inst" -win $_nTrace1
srcSetScope -win $_nTrace1 "top.uut.serializer_inst" -delim "."
srcHBSelect "top.uut.serializer_inst" -win $_nTrace1
srcDeselectAll -win $_nTrace1
srcDeselectAll -win $_nTrace1
srcSelect -win $_nTrace1 -range {4 9 9 12 1 4}
srcAddSelectedToWave -clipboard -win $_nTrace1
wvDrop -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSetCursor -win $_nWave2 5971.222930 -snap {("G2" 1)}
wvZoomAll -win $_nWave2
wvSetCursor -win $_nWave2 59879.490446 -snap {("G2" 0)}
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 0
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 22191.082803 -snap {("G1" 2)}
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 44159.349195 -snap {("G1" 3)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 46022.406519 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 48051.068940 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 49996.928812 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 52108.393780 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 54054.253653 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 55875.909704 -snap {("G1" 1)}
wvZoom -win $_nWave2 57821.769577 58111.578494
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvSetCursor -win $_nWave2 58074.072823 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 60136.129554 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 61768.591133 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 63057.376590 -snap {("G1" 1)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 64002.485925 -snap {("G1" 1)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 66021.583141 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 68040.680357 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 70231.615633 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 71907.036727 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 74055.012489 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 84021.620022 -snap {("G1" 1)}
wvSetCursor -win $_nWave2 85095.607903 -snap {("G1" 1)}
wvOpenEventSequence -win $_nWave2 -signal all
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvSetCursor -win $_nWave2 195582.959160 -snap {("G2" 3)}
wvSetCursor -win $_nWave2 195067.444978 -snap {("G2" 0)}
wvSetCursor -win $_nWave2 193864.578551 -snap {("G2" 1)}
wvSelectSignal -win $_nWave2 {( "G2" 2 )} 
wvZoomAll -win $_nWave2
wvSetCursor -win $_nWave2 154382.038217 -snap {("G2" 2)}
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvZoomOut -win $_nWave2
wvZoomOut -win $_nWave2
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollUp -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvScrollDown -win $_nWave2 1
wvSelectSignal -win $_nWave2 {( "G2" 1 )} 
wvScrollUp -win $_nWave2 4
wvSelectSignal -win $_nWave2 {( "G1" 1 2 3 4 )} 
wvSelectSignal -win $_nWave2 {( "G1" 1 )} 
wvSetPosition -win $_nWave2 {("G1" 1)}
wvSetPosition -win $_nWave2 {("G1" 2)}
wvSetPosition -win $_nWave2 {("G1" 3)}
wvSetPosition -win $_nWave2 {("G1" 4)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSetPosition -win $_nWave2 {("G2" 2)}
wvSetPosition -win $_nWave2 {("G2" 3)}
wvSetPosition -win $_nWave2 {("G2" 4)}
wvSetPosition -win $_nWave2 {("G2" 3)}
wvSetPosition -win $_nWave2 {("G2" 2)}
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSetPosition -win $_nWave2 {("G2" 0)}
wvMoveSelected -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 1)}
wvSetCursor -win $_nWave2 135030.254777 -snap {("G2" 4)}
wvSetCursor -win $_nWave2 154116.242038 -snap {("G2" 3)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 155027.070064 -snap {("G2" 1)}
wvSetCursor -win $_nWave2 157262.738854 -snap {("G2" 1)}
wvSetCursor -win $_nWave2 159125.796178 -snap {("G2" 1)}
wvSetCursor -win $_nWave2 160906.050955 -snap {("G2" 1)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 163100.318471 -snap {("G2" 1)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 165004.777070 -snap {("G2" 1)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 167116.242038 -snap {("G2" 1)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 169020.700637 -snap {("G2" 1)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 170055.732484 -snap {("G2" 1)}
wvOpenEventSequence -win $_nWave2 -signal all
wvSetCursor -win $_nWave2 154323.248408 -snap {("G2" 3)}
