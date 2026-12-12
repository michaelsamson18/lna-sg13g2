<Qucs Schematic 26.1.1>
<Properties>
  <View=-592,-449,2955,1431,0.513381,75,79>
  <Grid=10,10,1>
  <DataSet=lna_final_rev.dat>
  <DataDisplay=lna_final_rev.dpl>
  <OpenDisplay=0>
  <Script=lna_final_rev.m>
  <RunScript=0>
  <showFrame=0>
  <FrameText0=Title>
  <FrameText1=Drawn By:>
  <FrameText2=Date:>
  <FrameText3=Revision:>
</Properties>
<Symbol>
</Symbol>
<Components>
  <GND * 1 1500 820 0 0 0 3>
  <GND * 1 2120 990 0 0 0 0>
  <GND * 1 2120 370 0 0 0 2>
  <GND * 1 2740 630 0 0 0 1>
  <SpiceLib SpiceLib1 1 1960 1030 -14 16 0 0 "/headless/QucsWorkspace/IHP-Open-PDK/ihp-sg13g2/libs.tech/ngspice/models/cornerMOSlv.lib" 1 "mos_tt" 1>
  <Vdc V1 1 2120 400 -69 -26 0 3 "1.2 V" 1>
  <Pac P1 1 2700 630 -74 -1 0 2 "2" 1 "50 Ohm" 1 "0 dBm" 1 "5.8 GHz" 0 "26.85" 0 "true" 0 "true" 0>
  <NutmegEq StabilityEq1 1 -330 560 -31 16 0 0 "SP1" 1 "delta=sp.s_1_1 * sp.s_2_2 - sp.s_1_2 * sp.s_2_1" 1 "mag_delta=abs(delta)" 1 "K=(1 - (abs(sp.s_1_1))^2 - (abs(sp.s_2_2))^2 + (mag_delta)^2) / (2 * abs((sp.s_1_2) * (sp.s_2_1)))" 1>
  <.AC AC1 0 2560 1370 0 31 0 0 "lin" 1 "5.5 GHz" 1 "6.1 GHz" 1 "51" 1 "no" 0>
  <GND * 1 2140 670 0 0 0 0>
  <NutmegEq NFeq1 1 320 -40 -31 16 0 0 "SP1" 1 "NF_dB=sp.nf" 1 "NFmin_dB=sp.nfmin" 1>
  <Pac P2 1 1530 820 -26 18 0 0 "1" 1 "50 Ohm" 1 "-15 dBm" 1 "5.8 GHz" 0 "26.85" 0 "true" 0 "false" 0>
  <NutmegEq refl_coefficient1 1 510 -40 -31 16 0 0 "SP1" 1 "Sopt_mag=abs(sp.sopt)" 1 "Sopt_phase=180/PI * cph(sp.sopt)" 1>
  <GND * 1 2420 690 0 0 0 0>
  <NutmegEq power1 1 -60 770 -31 16 0 0 "ALL" 1 "power=power_qucsator * 1000" 1>
  <NutmegEq sParamEq1 1 -140 100 -31 16 0 0 "SP1" 1 "SP_1_1_dB=20*log10(abs(sp.s_1_1))" 1 "SP_2_2_dB=20*log10(abs(sp.s_2_2))" 1 "SP_2_1_dB=20*log10(abs(sp.s_2_1))" 1>
  <NutmegEq matchingEq1 1 -110 350 -31 16 0 0 "SP1" 1 "Zout=50*(1+sp.s_2_2)/(1-sp.s_2_2)" 1 "Rout_loaded=real(Zout)" 1 "Xout_loaded=imag(Zout)" 1>
  <.TR TR1 0 2390 1330 0 50 0 0 "lin" 1 "0.2 ns" 1 "2 ns" 1 "1001" 0 "Trapezoidal" 0 "2" 0 "1 ns" 0 "1e-16" 0 "150" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "26.85" 0 "1e-3" 0 "1e-6" 0 "1" 0 "CroutLU" 0 "no" 0 "yes" 0 "0" 0>
  <NutmegEq output1 1 1060 1110 -31 16 0 0 "TR1" 1 "output=(tran.vout) * -1" 1>
  <GND * 1 1530 970 0 0 0 3>
  <GND * 1 1550 1000 0 0 0 0>
  <C C4 1 1640 1030 17 -26 0 1 "10 pF" 1 "" 0 "neutral" 0>
  <GND * 1 1640 1060 0 0 0 0>
  <.DC DC1 0 2810 1380 0 31 0 0 "26.85" 0 "0.001" 0 "1 pA" 0 "1 uV" 0 "no" 0 "150" 0 "no" 0 "none" 0 "CroutLU" 0>
  <C C5 1 1690 820 -26 17 0 0 "10 pF" 1 "" 0 "neutral" 0>
  <Eqn Eqn1 1 2370 810 -34 16 0 0 "num=60" 1 "gates=num / 10" 1 "yes" 0>
  <INDQ LQ2 1 2120 580 17 -26 0 1 "0.4 nH" 1 "12" 1 "5.8 GHz" 0 "Linear" 0 "26.85" 0>
  <C C3 1 2420 660 17 -26 0 1 "145 fF" 1 "" 0 "neutral" 0>
  <INDQ LQ1 1 2120 940 17 -26 0 1 "0.25 nH" 1 "10" 1 "5.8 GHz" 0 "Linear" 0 "26.85" 0>
  <C C1 1 2550 630 -26 17 0 0 "165 fF" 1 "" 0 "neutral" 0>
  <Idc I1 1 1640 700 -77 -26 0 3 "0.325 mA" 1>
  <Lib sg13_lv_nmos1 1 2120 660 50 -20 0 0 "/headless/QucsWorkspace/user_lib/IHP_PDK_nonlinear_components" 0 "sg13_lv_nmos" 0 "120u" 1 "0.15u" 1 "5" 1 "1" 1 "1" 1 "0" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0.34e-6" 0 "0.38e-6" 0 "0.15e-6" 0 "1" 0 "1" 0>
  <Lib sg13_lv_nmos2 1 2130 820 50 -20 0 0 "/headless/QucsWorkspace/user_lib/IHP_PDK_nonlinear_components" 0 "sg13_lv_nmos" 0 "100u" 1 "0.13u" 1 "gates" 1 "1" 1 "1" 1 "0" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0.34e-6" 0 "0.38e-6" 0 "0.15e-6" 0 "1" 0 "1" 0>
  <Lib sg13_lv_nmos3 1 1550 970 -172 -20 0 2 "/headless/QucsWorkspace/user_lib/IHP_PDK_nonlinear_components" 0 "sg13_lv_nmos" 0 "10u" 1 "0.13u" 1 "6" 1 "1" 1 "1" 1 "0" 0 "0" 0 "0" 0 "0" 0 "0" 0 "0.34e-6" 0 "0.38e-6" 0 "0.15e-6" 0 "1" 0 "1" 0>
  <INDQ LQ4 1 2120 510 17 -26 0 1 "1.45 nH" 1 "12" 1 "5.8 GHz" 0 "Linear" 0 "26.85" 0>
  <INDQ LQ5 1 1910 820 -26 17 0 0 "2 nH" 1 "12" 1 "5.8 GHz" 0 "Linear" 0 "26.85" 0>
  <C C2 1 2060 870 -26 17 0 0 "160 fF" 1 "" 0 "neutral" 0>
  <R R1 1 1700 950 -26 15 0 0 "10 kOhm" 1 "26.85" 0 "0.0" 0 "0.0" 0 "26.85" 0 "US" 0>
  <GND * 1 2150 820 0 0 0 0>
  <.SP SP1 1 2280 410 0 50 0 0 "lin" 1 "5.75 GHz" 1 "5.85 GHz" 1 "10001" 1 "yes" 1 "1" 1 "2" 1 "no" 0 "no" 0>
  <Eqn powerEq1 1 -210 800 -34 16 0 0 "V1_I=5.1287 m" 1 "power_qucsator=(1.2 * V1_I)" 1 "yes" 0>
</Components>
<Wires>
  <2730 630 2740 630 "" 0 0 0 "">
  <2120 850 2120 870 "" 0 0 0 "">
  <2120 970 2120 990 "" 0 0 0 "">
  <2140 660 2140 670 "" 0 0 0 "">
  <2120 630 2420 630 "" 0 0 0 "">
  <2060 660 2090 660 "" 0 0 0 "">
  <2000 820 2100 820 "vgs" 2060 780 46 "">
  <2000 820 2000 870 "" 0 0 0 "">
  <2120 870 2120 910 "" 0 0 0 "">
  <2090 870 2120 870 "" 0 0 0 "">
  <2420 630 2520 630 "" 0 0 0 "">
  <2580 630 2670 630 "vout" 2630 570 81 "">
  <2000 870 2030 870 "" 0 0 0 "">
  <1610 950 1610 970 "" 0 0 0 "">
  <1580 970 1610 970 "" 0 0 0 "">
  <1550 940 1610 940 "" 0 0 0 "">
  <1610 940 1610 950 "" 0 0 0 "">
  <1610 910 1640 910 "" 0 0 0 "">
  <1640 730 1640 910 "" 0 0 0 "">
  <1610 910 1610 940 "" 0 0 0 "">
  <1560 820 1660 820 "" 0 0 0 "">
  <1610 950 1640 950 "" 0 0 0 "">
  <1640 950 1640 1000 "" 0 0 0 "">
  <1640 950 1670 950 "" 0 0 0 "">
  <1640 430 2120 430 "" 0 0 0 "">
  <1730 950 1790 950 "" 0 0 0 "">
  <1720 820 1790 820 "" 0 0 0 "">
  <1790 820 1790 950 "" 0 0 0 "">
  <1640 430 1640 670 "" 0 0 0 "">
  <2120 540 2120 550 "" 0 0 0 "">
  <2120 430 2120 460 "" 0 0 0 "">
  <2120 610 2120 630 "" 0 0 0 "">
  <2060 460 2120 460 "" 0 0 0 "">
  <2060 460 2060 660 "" 0 0 0 "">
  <2120 460 2120 480 "" 0 0 0 "">
  <1790 820 1880 820 "" 0 0 0 "">
  <1940 820 2000 820 "" 0 0 0 "">
  <2120 790 2130 790 "" 0 0 0 "">
  <2120 850 2130 850 "" 0 0 0 "">
  <2120 690 2120 790 "" 0 0 0 "">
</Wires>
<Diagrams>
  <Rect 830 490 240 160 3 #c0c0c0 1 00 1 5e+09 5e+08 6.6e+09 1 -20 10 0 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.sp_2_2_db" #0000ff 0 3 0 0 0>
	  <Mkr 5.79936e+09 159 -117 3 0 0>
  </Rect>
  <Rect 480 270 240 160 3 #c0c0c0 1 00 1 5e+09 5e+08 6.6e+09 1 6 2 10.7915 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.sp_2_1_db" #0000ff 0 3 0 0 0>
	  <Mkr 5.80008e+09 110 -192 3 0 0>
  </Rect>
  <Rect 480 490 240 160 3 #c0c0c0 1 00 1 -1 0.5 1 1 -1 1 1 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.sp_1_1_db" #0000ff 0 3 0 0 0>
	  <Mkr 5.79936e+09 109 -164 3 0 0>
  </Rect>
  <Rect 830 710 240 160 3 #c0c0c0 1 00 1 -1 0.5 1 1 -1 1 1 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.mag_delta" #0000ff 0 3 0 0 0>
	  <Mkr 5.79993e+09 160 -145 3 0 0>
  </Rect>
  <Rect 480 700 240 160 3 #c0c0c0 1 00 1 -1 0.5 1 1 -1 1 1 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.k" #0000ff 0 3 0 0 0>
	  <Mkr 5.79988e+09 110 -154 3 0 0>
  </Rect>
  <Rect 830 270 240 160 3 #c0c0c0 1 00 1 0 0.2 1 1 -0.1 0.5 1.1 1 -0.1 0.5 1.1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.nf_db" #0000ff 1 3 0 0 0>
	  <Mkr 5.79952e+09 179 -137 3 0 0>
  </Rect>
  <Rect 1150 60 240 160 3 #c0c0c0 1 00 1 0 0.2 1 1 -0.1 0.5 1.1 1 -0.1 0.5 1.1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.nfmin_db" #0000ff 1 3 0 0 0>
  </Rect>
  <Rect 830 60 240 160 3 #c0c0c0 1 00 1 0 0.2 1 1 -0.1 0.5 1.1 1 -0.1 0.5 1.1 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.sopt_mag" #0000ff 1 3 0 0 0>
	  <Mkr 5.79978e+09 109 -190 3 0 0>
  </Rect>
  <Tab 480 825 167 55 3 #c0c0c0 1 00 1 0 1 1 1 0 1 1 1 0 1 5 315 0 225 1 0 0 "" "" "">
	<"ngspice/ac.power" #0000ff 0 3 1 0 0>
  </Tab>
  <Rect 2030 1560 240 160 3 #c0c0c0 1 00 1 2.01387e-10 5e-10 2e-09 1 -0.349598 0.5 0.5 1 -1 1 1 315 0 225 1 0 0 "" "" "">
	<"ngspice/tran.v(input)" #ff0000 0 3 0 0 0>
	<"ngspice/tran.output" #0000ff 0 3 0 0 0>
  </Rect>
</Diagrams>
<Paintings>
  <Text 160 110 18 #000000 0 "gain & noise figure\n(gain > 15 dB)\n(NF < 3.2 dB)">
  <Text 184 340 18 #000000 0 "i/o return losses\n(S_1_1 n/a)\n(S_2_2 loss > 10 dB)">
  <Text 164 550 18 #000000 0 "stability\n(K > 1; 0.1-20 GHz)\n(|Δ| < 1; 0.1-20 GHz)">
  <Text 204 770 18 #000000 0 "power (< 12mW)">
  <Text 1030 1200 12 #000000 0 "noise source on transistors and resistors">
</Paintings>
