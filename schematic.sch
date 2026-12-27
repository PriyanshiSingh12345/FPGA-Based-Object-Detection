# File saved with Nlview 7.5.8 2022-09-21 7111 VDI=41 GEI=38 GUI=JA:10.0 threadsafe
# 
# non-default properties - (restore without -noprops)
property -colorscheme classic
property attrcolor #000000
property attrfontsize 8
property autobundle 1
property backgroundcolor #ffffff
property boxcolor0 #000000
property boxcolor1 #000000
property boxcolor2 #000000
property boxinstcolor #000000
property boxpincolor #000000
property buscolor #008000
property closeenough 5
property createnetattrdsp 2048
property decorate 1
property elidetext 40
property fillcolor1 #ffffcc
property fillcolor2 #dfebf8
property fillcolor3 #f0f0f0
property gatecellname 2
property instattrmax 30
property instdrag 15
property instorder 1
property marksize 12
property maxfontsize 15
property maxzoom 6.25
property netcolor #19b400
property objecthighlight0 #ff00ff
property objecthighlight1 #ffff00
property objecthighlight2 #00ff00
property objecthighlight3 #0095ff
property objecthighlight4 #8000ff
property objecthighlight5 #ffc800
property objecthighlight7 #00ffff
property objecthighlight8 #ff00ff
property objecthighlight9 #ccccff
property objecthighlight10 #0ead00
property objecthighlight11 #cefc00
property objecthighlight12 #9e2dbe
property objecthighlight13 #ba6a29
property objecthighlight14 #fc0188
property objecthighlight15 #02f990
property objecthighlight16 #f1b0fb
property objecthighlight17 #fec004
property objecthighlight18 #149bff
property objecthighlight19 #eb591b
property overlaycolor #19b400
property pbuscolor #000000
property pbusnamecolor #000000
property pinattrmax 20
property pinorder 2
property pinpermute 0
property portcolor #000000
property portnamecolor #000000
property ripindexfontsize 4
property rippercolor #000000
property rubberbandcolor #000000
property rubberbandfontsize 15
property selectattr 0
property selectionappearance 2
property selectioncolor #0000ff
property sheetheight 44
property sheetwidth 68
property showmarks 1
property shownetname 0
property showpagenumbers 1
property showripindex 1
property timelimit 1
#
module new object_detection_top work:object_detection_top:NOFILE -nosplit
load symbol BUFG hdi_primitives BUF pin O output pin I input fillcolor 1
load symbol IBUF hdi_primitives BUF pin O output pin I input fillcolor 1
load symbol conv3x3 work:conv3x3:NOFILE HIERBOX pin clk_IBUF_BUFG input.left pin d0 output.right pin enable_IBUF input.left pin reset_IBUF input.left pin result_reg[6]_1 output.right pinBus CO output.right [0:0] pinBus DI input.left [1:0] pinBus S input.left [0:0] pinBus c1 input.left [0:0] pinBus c2 input.left [0:0] pinBus c3 input.left [0:0] pinBus object_detected_OBUF_inst_i_2 input.left [0:0] pinBus object_detected_OBUF_inst_i_2_0 input.left [0:0] pinBus result[4] input.left [0:0] pinBus result_OBUF output.right [5:0] pinBus result_reg[5]_0 output.right [1:0] pinBus result_reg[6] output.right [0:0] pinBus result_reg[6]_0 output.right [0:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol conv3x3_0 work:conv3x3_0:NOFILE HIERBOX pin clk_IBUF_BUFG input.left pin d1 output.right pin enable_IBUF input.left pin reset_IBUF input.left pinBus CO input.left [0:0] pinBus DI output.right [1:0] pinBus c1 output.right [0:0] pinBus c3 input.left [0:0] pinBus result_reg[5]_0 output.right [0:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol conv3x3_1 work:conv3x3_1:NOFILE HIERBOX pin clk_IBUF_BUFG input.left pin d2 output.right pin enable_IBUF input.left pin reset_IBUF input.left pinBus DI input.left [1:0] pinBus S output.right [0:0] pinBus c2 output.right [0:0] pinBus c3 input.left [0:0] pinBus feature_in output.right [0:0] pinBus result[6] input.left [0:0] pinBus result[6]_0 input.left [0:0] pinBus result_OBUF output.right [0:0] pinBus result_reg[6]_0 output.right [0:0] pinBus result_reg[6]_1 output.right [0:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol conv3x3_2 work:conv3x3_2:NOFILE HIERBOX pin clk_IBUF_BUFG input.left pin d0 input.left pin d1 input.left pin d2 input.left pin done_OBUF output.right pin enable_IBUF input.left pin reset_IBUF input.left pinBus DI output.right [1:0] pinBus S output.right [0:0] pinBus c2 input.left [0:0] pinBus c3 output.right [0:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol detector work:detector:NOFILE HIERBOX pin object_detected output.right pin object_detected_OBUF_inst_i_1_0 input.left pinBus S input.left [2:0] pinBus c2 input.left [0:0] pinBus c3 input.left [0:0] pinBus feature_in input.left [1:0] pinBus object_detected_OBUF_inst_i_1_1 input.left [0:0] pinBus object_detected_OBUF_inst_i_1_2 input.left [0:0] pinBus object_detected_OBUF_inst_i_1_3 input.left [0:0] pinBus result_OBUF input.left [0:0] boxcolor 1 fillcolor 2 minwidth 13%
load symbol OBUF hdi_primitives BUF pin O output pin I input fillcolor 1
load port clk input -pg 1 -lvl 0 -x 0 -y 170
load port done output -pg 1 -lvl 7 -x 2380 -y 540
load port enable input -pg 1 -lvl 0 -x 0 -y 240
load port object_detected output -pg 1 -lvl 7 -x 2380 -y 120
load port reset input -pg 1 -lvl 0 -x 0 -y 310
load portBus result output [23:0] -attr @name result[23:0] -pg 1 -lvl 7 -x 2380 -y 570
load inst clk_IBUF_BUFG_inst BUFG hdi_primitives -attr @cell(#000000) BUFG -pg 1 -lvl 2 -x 180 -y 170
load inst clk_IBUF_inst IBUF hdi_primitives -attr @cell(#000000) IBUF -pg 1 -lvl 1 -x 40 -y 170
load inst conv0 conv3x3 work:conv3x3:NOFILE -autohide -attr @cell(#000000) conv3x3 -pinBusAttr CO @name CO -pinBusAttr DI @name DI[1:0] -pinBusAttr S @name S -pinBusAttr c1 @name c1 -pinBusAttr c2 @name c2 -pinBusAttr c3 @name c3 -pinBusAttr object_detected_OBUF_inst_i_2 @name object_detected_OBUF_inst_i_2 -pinBusAttr object_detected_OBUF_inst_i_2_0 @name object_detected_OBUF_inst_i_2_0 -pinBusAttr result[4] @name result[4] -pinBusAttr result_OBUF @name result_OBUF[5:0] -pinBusAttr result_reg[5]_0 @name result_reg[5]_0[1:0] -pinBusAttr result_reg[6] @name result_reg[6] -pinBusAttr result_reg[6]_0 @name result_reg[6]_0 -pg 1 -lvl 4 -x 1180 -y 60
load inst conv1 conv3x3_0 work:conv3x3_0:NOFILE -autohide -attr @cell(#000000) conv3x3_0 -pinBusAttr CO @name CO -pinBusAttr DI @name DI[1:0] -pinBusAttr c1 @name c1 -pinBusAttr c3 @name c3 -pinBusAttr result_reg[5]_0 @name result_reg[5]_0 -pg 1 -lvl 3 -x 560 -y 140
load inst conv2 conv3x3_1 work:conv3x3_1:NOFILE -autohide -attr @cell(#000000) conv3x3_1 -pinBusAttr DI @name DI[1:0] -pinBusAttr S @name S -pinBusAttr c2 @name c2 -pinBusAttr c3 @name c3 -pinBusAttr feature_in @name feature_in -pinBusAttr result[6] @name result[6] -pinBusAttr result[6]_0 @name result[6]_0 -pinBusAttr result_OBUF @name result_OBUF -pinBusAttr result_reg[6]_0 @name result_reg[6]_0 -pinBusAttr result_reg[6]_1 @name result_reg[6]_1 -pg 1 -lvl 3 -x 560 -y 360
load inst conv3 conv3x3_2 work:conv3x3_2:NOFILE -autohide -attr @cell(#000000) conv3x3_2 -pinBusAttr DI @name DI[1:0] -pinBusAttr S @name S -pinBusAttr c2 @name c2 -pinBusAttr c3 @name c3 -pg 1 -lvl 5 -x 1870 -y 420
load inst det detector work:detector:NOFILE -autohide -attr @cell(#000000) detector -pinBusAttr S @name S[2:0] -pinBusAttr c2 @name c2 -pinBusAttr c3 @name c3 -pinBusAttr feature_in @name feature_in[1:0] -pinBusAttr object_detected_OBUF_inst_i_1_1 @name object_detected_OBUF_inst_i_1_1 -pinBusAttr object_detected_OBUF_inst_i_1_2 @name object_detected_OBUF_inst_i_1_2 -pinBusAttr object_detected_OBUF_inst_i_1_3 @name object_detected_OBUF_inst_i_1_3 -pinBusAttr result_OBUF @name result_OBUF -pg 1 -lvl 5 -x 1870 -y 140
load inst done_OBUF_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 540
load inst enable_IBUF_inst IBUF hdi_primitives -attr @cell(#000000) IBUF -pg 1 -lvl 2 -x 180 -y 240
load inst object_detected_OBUF_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 120
load inst reset_IBUF_inst IBUF hdi_primitives -attr @cell(#000000) IBUF -pg 1 -lvl 2 -x 180 -y 310
load inst result_OBUF[0]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 50
load inst result_OBUF[10]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 890
load inst result_OBUF[11]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 960
load inst result_OBUF[12]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1030
load inst result_OBUF[13]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1100
load inst result_OBUF[14]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1170
load inst result_OBUF[15]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1240
load inst result_OBUF[16]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1310
load inst result_OBUF[17]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1380
load inst result_OBUF[18]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1450
load inst result_OBUF[19]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1520
load inst result_OBUF[1]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 190
load inst result_OBUF[20]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1590
load inst result_OBUF[21]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1660
load inst result_OBUF[22]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1730
load inst result_OBUF[23]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 1800
load inst result_OBUF[2]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 260
load inst result_OBUF[3]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 330
load inst result_OBUF[4]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 400
load inst result_OBUF[5]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 470
load inst result_OBUF[6]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 610
load inst result_OBUF[7]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 680
load inst result_OBUF[8]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 750
load inst result_OBUF[9]_inst OBUF hdi_primitives -attr @cell(#000000) OBUF -pg 1 -lvl 6 -x 2150 -y 820
load net <const0> -ground -pin result_OBUF[10]_inst I -pin result_OBUF[11]_inst I -pin result_OBUF[12]_inst I -pin result_OBUF[13]_inst I -pin result_OBUF[14]_inst I -pin result_OBUF[15]_inst I -pin result_OBUF[16]_inst I -pin result_OBUF[17]_inst I -pin result_OBUF[18]_inst I -pin result_OBUF[19]_inst I -pin result_OBUF[20]_inst I -pin result_OBUF[21]_inst I -pin result_OBUF[22]_inst I -pin result_OBUF[23]_inst I -pin result_OBUF[7]_inst I -pin result_OBUF[8]_inst I -pin result_OBUF[9]_inst I
load net c1[5] -attr @rip(#000000) c1[0] -pin conv0 c1[0] -pin conv1 c1[0]
netloc c1[5] 1 3 1 750 130n
load net c2[6] -attr @rip(#000000) c2[0] -pin conv0 c2[0] -pin conv2 c2[0] -pin conv3 c2[0] -pin det c2[0]
netloc c2[6] 1 3 2 810 390 1660
load net c3[6] -attr @rip(#000000) c3[0] -pin conv0 c3[0] -pin conv1 c3[0] -pin conv2 c3[0] -pin conv3 c3[0] -pin det c3[0]
netloc c3[6] 1 2 4 440 270 850 350 1640 350 2090
load net clk -port clk -pin clk_IBUF_inst I
netloc clk 1 0 1 NJ 170
load net clk_IBUF -pin clk_IBUF_BUFG_inst I -pin clk_IBUF_inst O
netloc clk_IBUF 1 1 1 NJ 170
load net clk_IBUF_BUFG -pin clk_IBUF_BUFG_inst O -pin conv0 clk_IBUF_BUFG -pin conv1 clk_IBUF_BUFG -pin conv2 clk_IBUF_BUFG -pin conv3 clk_IBUF_BUFG
netloc clk_IBUF_BUFG 1 2 3 340 530 770 530 1440J
load net conv0_n_0 -attr @rip(#000000) CO[0] -pin conv0 CO[0] -pin conv1 CO[0]
netloc conv0_n_0 1 2 3 440 10 NJ 10 1380
load net conv0_n_10 -attr @rip(#000000) result_reg[5]_0[1] -pin conv0 result_reg[5]_0[1] -pin det S[1]
load net conv0_n_11 -attr @rip(#000000) result_reg[5]_0[0] -pin conv0 result_reg[5]_0[0] -pin det S[0]
load net conv0_n_7 -attr @rip(#000000) result_reg[6][0] -pin conv0 result_reg[6][0] -pin conv2 result[6][0] -pin det object_detected_OBUF_inst_i_1_1[0]
netloc conv0_n_7 1 2 3 420 550 890J 470 1400
load net conv0_n_8 -attr @rip(#000000) result_reg[6]_0[0] -pin conv0 result_reg[6]_0[0] -pin conv2 result[6]_0[0] -pin det object_detected_OBUF_inst_i_1_3[0]
netloc conv0_n_8 1 2 3 440 570 910J 490 1380
load net conv0_n_9 -pin conv0 result_reg[6]_1 -pin det object_detected_OBUF_inst_i_1_0
netloc conv0_n_9 1 4 1 N 230
load net conv1_n_0 -attr @rip(#000000) result_reg[5]_0[0] -pin conv0 object_detected_OBUF_inst_i_2[0] -pin conv1 result_reg[5]_0[0]
netloc conv1_n_0 1 3 1 N 210
load net conv1_n_2 -attr @rip(#000000) DI[1] -pin conv0 DI[1] -pin conv1 DI[1]
load net conv1_n_3 -attr @rip(#000000) DI[0] -pin conv0 DI[0] -pin conv1 DI[0]
load net conv2_n_0 -attr @rip(#000000) result_reg[6]_0[0] -pin conv0 object_detected_OBUF_inst_i_2_0[0] -pin conv2 result_reg[6]_0[0]
netloc conv2_n_0 1 3 1 790 230n
load net conv2_n_3 -attr @rip(#000000) result_reg[6]_1[0] -pin conv0 result[4][0] -pin conv2 result_reg[6]_1[0] -pin det object_detected_OBUF_inst_i_1_2[0]
netloc conv2_n_3 1 3 2 870 450 1600
load net conv2_n_4 -attr @rip(#000000) feature_in[0] -pin conv2 feature_in[0] -pin det feature_in[1]
netloc conv2_n_4 1 3 2 NJ 430 1420
load net conv2_n_5 -attr @rip(#000000) S[0] -pin conv2 S[0] -pin det S[2]
netloc conv2_n_5 1 3 2 NJ 370 1520
load net conv3_n_0 -attr @rip(#000000) S[0] -pin conv0 S[0] -pin conv3 S[0]
netloc conv3_n_0 1 3 3 970 510 1540J 370 2070
load net conv3_n_2 -attr @rip(#000000) DI[1] -pin conv2 DI[1] -pin conv3 DI[1]
load net conv3_n_3 -attr @rip(#000000) DI[0] -pin conv2 DI[0] -pin conv3 DI[0]
load net d0 -pin conv0 d0 -pin conv3 d0
netloc d0 1 4 1 1620 130n
load net d1 -pin conv1 d1 -pin conv3 d1
netloc d1 1 3 2 830J 330 1580
load net d2 -pin conv2 d2 -pin conv3 d2
netloc d2 1 3 2 NJ 410 1560
load net done -port done -pin done_OBUF_inst O
netloc done 1 6 1 NJ 540
load net done_OBUF -pin conv3 done_OBUF -pin done_OBUF_inst I
netloc done_OBUF 1 5 1 2110J 510n
load net enable -port enable -pin enable_IBUF_inst I
netloc enable 1 0 2 NJ 240 NJ
load net enable_IBUF -pin conv0 enable_IBUF -pin conv1 enable_IBUF -pin conv2 enable_IBUF -pin conv3 enable_IBUF -pin enable_IBUF_inst O
netloc enable_IBUF 1 2 3 360 290 950 310 1460
load net object_detected -port object_detected -pin object_detected_OBUF_inst O
netloc object_detected 1 6 1 NJ 120
load net object_detected_OBUF -pin det object_detected -pin object_detected_OBUF_inst I
netloc object_detected_OBUF 1 5 1 2070J 120n
load net reset -port reset -pin reset_IBUF_inst I
netloc reset 1 0 2 NJ 310 NJ
load net reset_IBUF -pin conv0 reset_IBUF -pin conv1 reset_IBUF -pin conv2 reset_IBUF -pin conv3 reset_IBUF -pin reset_IBUF_inst O
netloc reset_IBUF 1 2 3 380 310 930 550 NJ
load net result[0] -attr @rip(#000000) 0 -port result[0] -pin result_OBUF[0]_inst O
load net result[10] -attr @rip(#000000) 10 -port result[10] -pin result_OBUF[10]_inst O
load net result[11] -attr @rip(#000000) 11 -port result[11] -pin result_OBUF[11]_inst O
load net result[12] -attr @rip(#000000) 12 -port result[12] -pin result_OBUF[12]_inst O
load net result[13] -attr @rip(#000000) 13 -port result[13] -pin result_OBUF[13]_inst O
load net result[14] -attr @rip(#000000) 14 -port result[14] -pin result_OBUF[14]_inst O
load net result[15] -attr @rip(#000000) 15 -port result[15] -pin result_OBUF[15]_inst O
load net result[16] -attr @rip(#000000) 16 -port result[16] -pin result_OBUF[16]_inst O
load net result[17] -attr @rip(#000000) 17 -port result[17] -pin result_OBUF[17]_inst O
load net result[18] -attr @rip(#000000) 18 -port result[18] -pin result_OBUF[18]_inst O
load net result[19] -attr @rip(#000000) 19 -port result[19] -pin result_OBUF[19]_inst O
load net result[1] -attr @rip(#000000) 1 -port result[1] -pin result_OBUF[1]_inst O
load net result[20] -attr @rip(#000000) 20 -port result[20] -pin result_OBUF[20]_inst O
load net result[21] -attr @rip(#000000) 21 -port result[21] -pin result_OBUF[21]_inst O
load net result[22] -attr @rip(#000000) 22 -port result[22] -pin result_OBUF[22]_inst O
load net result[23] -attr @rip(#000000) 23 -port result[23] -pin result_OBUF[23]_inst O
load net result[2] -attr @rip(#000000) 2 -port result[2] -pin result_OBUF[2]_inst O
load net result[3] -attr @rip(#000000) 3 -port result[3] -pin result_OBUF[3]_inst O
load net result[4] -attr @rip(#000000) 4 -port result[4] -pin result_OBUF[4]_inst O
load net result[5] -attr @rip(#000000) 5 -port result[5] -pin result_OBUF[5]_inst O
load net result[6] -attr @rip(#000000) 6 -port result[6] -pin result_OBUF[6]_inst O
load net result[7] -attr @rip(#000000) 7 -port result[7] -pin result_OBUF[7]_inst O
load net result[8] -attr @rip(#000000) 8 -port result[8] -pin result_OBUF[8]_inst O
load net result[9] -attr @rip(#000000) 9 -port result[9] -pin result_OBUF[9]_inst O
load net result_OBUF[0] -attr @rip(#000000) result_OBUF[0] -pin conv0 result_OBUF[0] -pin det result_OBUF[0] -pin result_OBUF[0]_inst I
load net result_OBUF[1] -attr @rip(#000000) result_OBUF[1] -pin conv0 result_OBUF[1] -pin result_OBUF[1]_inst I
load net result_OBUF[2] -attr @rip(#000000) result_OBUF[2] -pin conv0 result_OBUF[2] -pin result_OBUF[2]_inst I
load net result_OBUF[3] -attr @rip(#000000) result_OBUF[3] -pin conv0 result_OBUF[3] -pin result_OBUF[3]_inst I
load net result_OBUF[4] -attr @rip(#000000) result_OBUF[4] -pin conv0 result_OBUF[4] -pin result_OBUF[4]_inst I
load net result_OBUF[5] -attr @rip(#000000) result_OBUF[5] -pin conv0 result_OBUF[5] -pin det feature_in[0] -pin result_OBUF[5]_inst I
load net result_OBUF[6] -attr @rip(#000000) result_OBUF[0] -pin conv2 result_OBUF[0] -pin result_OBUF[6]_inst I
netloc result_OBUF[6] 1 3 3 730J 610 NJ 610 N
load netBundle @result 24 result[23] result[22] result[21] result[20] result[19] result[18] result[17] result[16] result[15] result[14] result[13] result[12] result[11] result[10] result[9] result[8] result[7] result[6] result[5] result[4] result[3] result[2] result[1] result[0] -autobundled
netbloc @result 1 6 1 2360 50n
load netBundle @result_OBUF 6 result_OBUF[5] result_OBUF[4] result_OBUF[3] result_OBUF[2] result_OBUF[1] result_OBUF[0] -autobundled
netbloc @result_OBUF 1 4 2 1480 90 2110
load netBundle @conv0_n_ 2 conv0_n_10 conv0_n_11 -autobundled
netbloc @conv0_n_ 1 4 1 1500 150n
load netBundle @conv1_n_ 2 conv1_n_2 conv1_n_3 -autobundled
netbloc @conv1_n_ 1 3 1 730 70n
load netBundle @conv3_n_ 2 conv3_n_2 conv3_n_3 -autobundled
netbloc @conv3_n_ 1 2 4 400 590 NJ 590 NJ 590 2050
levelinfo -pg 1 0 40 180 560 1180 1870 2150 2380
pagesize -pg 1 -db -bbox -sgen -100 0 2530 1860
show
fullfit
#
# initialize ictrl to current module object_detection_top work:object_detection_top:NOFILE
ictrl init topinfo |
