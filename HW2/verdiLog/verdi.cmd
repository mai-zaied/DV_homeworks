simSetSimulator "-vcssv" -exec "/home/st72/HW2/simv" -args
debImport "-dbdir" "/home/st72/HW2/simv.daidir"
debLoadSimResult /home/st72/HW2/waves.fsdb
wvCreateWindow
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiWindowResize -win $_Verdi_1 "8" "31" "879" "782"
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
srcSetScope "my_mem_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
srcHBSelect "my_mem_tb.dut" -win $_nTrace1
srcSignalViewSelect "my_mem_tb.dut.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "my_mem_tb.dut.write"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "my_mem_tb.dut.read"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -win $_nWave2
wvSetCursor -win $_nWave2 9172.114981 -snap {("G1" 3)}
wvZoomAll -win $_nWave2
srcSignalViewSelect "my_mem_tb.dut.address\[15:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "my_mem_tb.dut.data_in\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "my_mem_tb.dut.data_out\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
wvSelectSignal -win $_nWave2 {( "G1" 4 )} 
verdiSetActWin -win $_nWave2
wvZoomAll -win $_nWave2
wvSelectGroup -win $_nWave2 {G2}
srcDeselectAll -win $_nTrace1
srcAction -pos 8 3 2 -win $_nTrace1 -name "logic" -ctrlKey off
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcDeselectAll -win $_nTrace1
verdiSetActWin -win $_nWave2
wvSetCursor -win $_nWave2 42743.646409 -snap {("G1" 6)}
wvSetCursor -win $_nWave2 107919.337017 -snap {("G1" 6)}
debExit
