verdiSetActWin -dock widgetDock_<Decl._Tree>
simSetSimulator "-vcssv" -exec "/home/st72/HW3/simv" -args
debImport "-dbdir" "/home/st72/HW3/simv.daidir"
debLoadSimResult /home/st72/HW3/waves.fsdb
wvCreateWindow
verdiWindowResize -win $_Verdi_1 "318" "82" "900" "700"
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "adder_tb.unnamed\$\$_0.unnamed\$\$_1" -win $_nTrace1
srcSetScope "adder_tb.unnamed\$\$_0.unnamed\$\$_1" -delim "." -win $_nTrace1
srcHBSelect "adder_tb.unnamed\$\$_0.unnamed\$\$_1" -win $_nTrace1
srcHBSelect "adder_tb.unnamed\$\$_0.unnamed\$\$_1" -win $_nTrace1
srcHBSelect "adder_tb" -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcSetScope "adder_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcSetScope "adder_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcDeselectAll -win $_nTrace1
verdiSetActWin -dock widgetDock_MTB_SOURCE_TAB_1
srcHBSelect "adder_tb" -win $_nTrace1
srcHBSelect "adder_tb" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcHBSelect "adder_tb.monitor.unnamed\$\$_0" -win $_nTrace1
srcSetScope "adder_tb.monitor.unnamed\$\$_0" -delim "." -win $_nTrace1
srcHBSelect "adder_tb.monitor.unnamed\$\$_0" -win $_nTrace1
srcHBSelect "adder_tb.monitor.unnamed\$\$_0" -win $_nTrace1
srcSetScope "adder_tb.monitor.unnamed\$\$_0" -delim "." -win $_nTrace1
srcHBSelect "adder_tb.monitor.unnamed\$\$_0" -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcSetScope "adder_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcSetScope "adder_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
verdiDockWidgetFix -dock widgetDock_<Inst._Tree>
wvCreateWindow
schCreateWindow -delim "." -win $_nSchema1 -scope "adder_tb.dut"
verdiSetActWin -win $_nSchema_4
srcSignalView -on
verdiSetActWin -dock widgetDock_<Signal_List>
srcHBSelect "adder_tb.dut" -win $_nTrace1
srcSetScope "adder_tb.dut" -delim "." -win $_nTrace1
srcHBSelect "adder_tb.dut" -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
srcSignalViewSelect "adder_tb.dut.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
verdiSetActWin -win $_nWave3
wvCloseWindow -win $_nWave3
verdiSetActWin -dock widgetDock_<Signal_List>
verdiSetActWin -win $_nWave2
srcSignalViewSelect "adder_tb.dut.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "adder_tb.dut.reset"
srcSignalViewAddSelectedToWave -win $_nTrace1
wvSelectSignal -win $_nWave2 {( "G1" 2 )} 
verdiSetActWin -win $_nWave2
srcSignalViewSelect "adder_tb.dut.in1\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "adder_tb.dut.in2\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "adder_tb.dut.sum\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Inst._Tree>
verdiSetActWin -win $_nWave2
wvSelectGroup -win $_nWave2 {G2}
srcSignalViewSelect "adder_tb.dut.clk"
srcSignalViewAddSelectedToWave -win $_nTrace1
verdiSetActWin -dock widgetDock_<Signal_List>
srcSignalViewSelect "adder_tb.dut.reset"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "adder_tb.dut.in1\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "adder_tb.dut.in2\[7:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
srcSignalViewSelect "adder_tb.dut.sum\[8:0\]"
srcSignalViewAddSelectedToWave -win $_nTrace1
wvZoom -win $_nWave2 66.217252 90.282319
verdiSetActWin -win $_nWave2
wvZoom -win $_nWave2 77.655796 89.026455
wvSelectSignal -win $_nWave2 {( "G1" 10 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 9)}
wvSelectSignal -win $_nWave2 {( "G1" 9 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 8)}
wvSelectSignal -win $_nWave2 {( "G1" 8 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 7)}
wvSelectSignal -win $_nWave2 {( "G1" 7 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 6)}
wvSelectSignal -win $_nWave2 {( "G1" 5 )} 
wvSelectSignal -win $_nWave2 {( "G1" 6 )} 
wvCut -win $_nWave2
wvSetPosition -win $_nWave2 {("G2" 0)}
wvSetPosition -win $_nWave2 {("G1" 5)}
wvSelectGroup -win $_nWave2 {G2}
wvSelectGroup -win $_nWave2 {G2}
wvZoomAll -win $_nWave2
wvZoomAll -win $_nWave2
wvZoomIn -win $_nWave2
wvSetWindowTimeUnit -win $_nWave2 10.000000 s
wvZoomIn -win $_nWave2
wvZoomIn -win $_nWave2
wvSetCursor -win $_nWave2 11.075724 -snap {("G1" 5)}
wvSetCursor -win $_nWave2 15.280745 -snap {("G2" 0)}
debExit
