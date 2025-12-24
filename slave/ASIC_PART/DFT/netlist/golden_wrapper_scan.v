/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Sat Dec 20 21:01:03 2025
/////////////////////////////////////////////////////////////


module MUX_dft_1 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;


  MUX21X1 U1 ( .IN1(IN_0), .IN2(IN_1), .S(SEL), .Q(OUT) );
endmodule


module MUX_dft_0 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;


  MUX21X1 U1 ( .IN1(IN_0), .IN2(IN_1), .S(SEL), .Q(OUT) );
endmodule


module DEserializer_test_1 ( clk, rst_n, MOSI, SS_n, enable_Idle, 
        enable_hold_address, enable_write_data, enable_read_address, 
        enable_read_data, Done, data_out, SI, test_si4, test_si3, test_si2, 
        test_si1, test_so4, test_so3, test_so2, test_so1, test_se );
  output [9:0] data_out;
  input clk, rst_n, MOSI, SS_n, SI, test_si4, test_si3, test_si2, test_si1,
         test_se;
  output enable_Idle, enable_hold_address, enable_write_data,
         enable_read_address, enable_read_data, Done, test_so4, test_so3,
         test_so2, test_so1;
  wire   n23, n25, n30, n32, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57,
         n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71,
         n1, n2, n24, n26, n27, n28, n29, n31, n33, n72, n73, n74, n75, n76,
         n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n93,
         n94, n95, n97, n98, n99, n100, n101, n102, n103, n104, n105, n110,
         n111, n112, n113, n114, n115, n116, n117, n118;
  wire   [3:0] counter;
  assign test_so1 = n25;

  SDFFARX1 \counter_reg[0]  ( .D(n71), .SI(n105), .SE(n113), .CLK(clk), .RSTB(
        n78), .Q(counter[0]), .QN(n104) );
  SDFFARX1 \counter_reg[3]  ( .D(n70), .SI(n30), .SE(n115), .CLK(clk), .RSTB(
        n77), .Q(counter[3]), .QN(n25) );
  SDFFARX1 \data_out_reg[0]  ( .D(n66), .SI(test_si2), .SE(n113), .CLK(clk), 
        .RSTB(n77), .Q(data_out[0]), .QN(n23) );
  SDFFARX1 \data_out_reg[1]  ( .D(n61), .SI(n23), .SE(n113), .CLK(clk), .RSTB(
        n76), .Q(data_out[1]), .QN(n103) );
  SDFFARX1 \data_out_reg[2]  ( .D(n60), .SI(n103), .SE(n112), .CLK(clk), 
        .RSTB(n76), .Q(data_out[2]), .QN(n102) );
  SDFFARX1 \data_out_reg[3]  ( .D(n59), .SI(n102), .SE(n116), .CLK(clk), 
        .RSTB(n75), .Q(data_out[3]), .QN(n101) );
  SDFFARX1 \data_out_reg[4]  ( .D(n58), .SI(n101), .SE(n112), .CLK(clk), 
        .RSTB(n75), .Q(data_out[4]), .QN(n100) );
  SDFFARX1 \data_out_reg[5]  ( .D(n57), .SI(n100), .SE(n112), .CLK(clk), 
        .RSTB(n74), .Q(data_out[5]), .QN(n99) );
  SDFFARX1 \data_out_reg[6]  ( .D(n56), .SI(n99), .SE(n115), .CLK(clk), .RSTB(
        n74), .Q(data_out[6]), .QN(n98) );
  SDFFARX1 \data_out_reg[7]  ( .D(n55), .SI(n98), .SE(n117), .CLK(clk), .RSTB(
        n73), .Q(data_out[7]), .QN(n97) );
  SDFFARX1 \data_out_reg[8]  ( .D(n54), .SI(n97), .SE(n115), .CLK(clk), .RSTB(
        n73), .Q(data_out[8]) );
  SDFFARX1 \data_out_reg[9]  ( .D(n53), .SI(test_si4), .SE(n114), .CLK(clk), 
        .RSTB(n72), .Q(data_out[9]) );
  SDFFARX1 \counter_reg[2]  ( .D(n68), .SI(n32), .SE(n116), .CLK(clk), .RSTB(
        n72), .Q(counter[2]), .QN(n30) );
  SDFFARX1 Done_reg ( .D(n67), .SI(test_si1), .SE(n117), .CLK(clk), .RSTB(n33), 
        .Q(Done), .QN(n105) );
  SDFFARX1 \counter_reg[1]  ( .D(n69), .SI(n104), .SE(n118), .CLK(clk), .RSTB(
        n33), .Q(counter[1]), .QN(n32) );
  SDFFARX1 enable_read_address_reg ( .D(n63), .SI(n95), .SE(n118), .CLK(clk), 
        .RSTB(n31), .Q(enable_read_address), .QN(n94) );
  SDFFARX1 enable_hold_address_reg ( .D(n65), .SI(enable_Idle), .SE(n117), 
        .CLK(clk), .RSTB(n31), .Q(enable_hold_address), .QN(n95) );
  SDFFARX1 enable_read_data_reg ( .D(n62), .SI(n94), .SE(n118), .CLK(clk), 
        .RSTB(n29), .Q(enable_read_data), .QN(n93) );
  SDFFARX1 enable_write_data_reg ( .D(n64), .SI(n93), .SE(n116), .CLK(clk), 
        .RSTB(n29), .Q(enable_write_data), .QN(test_so3) );
  AO22X1 U54 ( .IN1(enable_read_address), .IN2(n35), .IN3(n37), .IN4(n38), .Q(
        n63) );
  AO22X1 U55 ( .IN1(enable_write_data), .IN2(n35), .IN3(n39), .IN4(MOSI), .Q(
        n64) );
  AO22X1 U56 ( .IN1(enable_hold_address), .IN2(n35), .IN3(n40), .IN4(n38), .Q(
        n65) );
  AND2X1 U57 ( .IN1(n87), .IN2(n41), .Q(n35) );
  NAND4X0 U58 ( .IN1(counter[0]), .IN2(n32), .IN3(n30), .IN4(n25), .QN(n41) );
  AO22X1 U60 ( .IN1(Done), .IN2(n85), .IN3(n43), .IN4(n87), .Q(n67) );
  OAI21X1 U61 ( .IN1(n44), .IN2(n30), .IN3(n45), .QN(n68) );
  NAND4X0 U62 ( .IN1(n46), .IN2(n82), .IN3(n47), .IN4(n30), .QN(n45) );
  OAI21X1 U63 ( .IN1(n48), .IN2(n32), .IN3(n49), .QN(n69) );
  NAND4X0 U64 ( .IN1(n46), .IN2(n24), .IN3(n47), .IN4(n32), .QN(n49) );
  AO22X1 U65 ( .IN1(counter[3]), .IN2(n81), .IN3(n50), .IN4(counter[2]), .Q(
        n70) );
  AO22X1 U66 ( .IN1(n85), .IN2(n24), .IN3(n52), .IN4(n46), .Q(n71) );
  SDFFASX1 enable_Idle_reg ( .D(n1), .SI(test_si3), .SE(n114), .CLK(clk), 
        .SETB(n78), .Q(enable_Idle) );
  AND4X1 U23 ( .IN1(counter[0]), .IN2(counter[3]), .IN3(n32), .IN4(n30), .Q(
        n43) );
  AO22X1 U24 ( .IN1(data_out[8]), .IN2(n27), .IN3(data_out[9]), .IN4(n2), .Q(
        n53) );
  AO22X1 U25 ( .IN1(data_out[7]), .IN2(n28), .IN3(data_out[8]), .IN4(n2), .Q(
        n54) );
  AO22X1 U26 ( .IN1(data_out[6]), .IN2(n27), .IN3(data_out[7]), .IN4(n2), .Q(
        n55) );
  AO22X1 U27 ( .IN1(data_out[5]), .IN2(n28), .IN3(data_out[6]), .IN4(n2), .Q(
        n56) );
  AO22X1 U28 ( .IN1(data_out[4]), .IN2(n27), .IN3(data_out[5]), .IN4(n2), .Q(
        n57) );
  AO22X1 U29 ( .IN1(data_out[3]), .IN2(n28), .IN3(data_out[4]), .IN4(n86), .Q(
        n58) );
  AO22X1 U30 ( .IN1(data_out[2]), .IN2(n27), .IN3(data_out[3]), .IN4(n86), .Q(
        n59) );
  AO22X1 U31 ( .IN1(data_out[1]), .IN2(n28), .IN3(data_out[2]), .IN4(n86), .Q(
        n60) );
  AO22X1 U32 ( .IN1(data_out[0]), .IN2(n27), .IN3(data_out[1]), .IN4(n86), .Q(
        n61) );
  NBUFFX2 U33 ( .INP(SS_n), .Z(n1) );
  AO22X2 U34 ( .IN1(enable_read_data), .IN2(n35), .IN3(n36), .IN4(MOSI), .Q(
        n62) );
  AO22X1 U35 ( .IN1(MOSI), .IN2(n28), .IN3(data_out[0]), .IN4(n86), .Q(n66) );
  INVX0 U36 ( .INP(n26), .ZN(n2) );
  NBUFFX2 U37 ( .INP(counter[0]), .Z(n24) );
  NBUFFX2 U38 ( .INP(n34), .Z(n26) );
  NBUFFX4 U39 ( .INP(n34), .Z(n27) );
  NBUFFX2 U40 ( .INP(n34), .Z(n28) );
  INVX0 U41 ( .INP(n47), .ZN(n85) );
  OA21X1 U42 ( .IN1(n84), .IN2(n82), .IN3(n47), .Q(n44) );
  DELLN1X2 U43 ( .INP(n80), .Z(n29) );
  DELLN1X2 U44 ( .INP(n80), .Z(n31) );
  DELLN1X2 U45 ( .INP(n80), .Z(n33) );
  NBUFFX4 U46 ( .INP(n80), .Z(n72) );
  NBUFFX2 U47 ( .INP(n80), .Z(n73) );
  DELLN1X2 U48 ( .INP(n79), .Z(n74) );
  DELLN1X2 U49 ( .INP(n79), .Z(n75) );
  DELLN1X2 U50 ( .INP(n79), .Z(n76) );
  NBUFFX4 U51 ( .INP(n79), .Z(n77) );
  NBUFFX2 U52 ( .INP(n79), .Z(n78) );
  INVX0 U53 ( .INP(n38), .ZN(n83) );
  INVX0 U59 ( .INP(n46), .ZN(n84) );
  NAND2X1 U67 ( .IN1(n42), .IN2(n87), .QN(n47) );
  INVX0 U68 ( .INP(n26), .ZN(n86) );
  INVX0 U69 ( .INP(n51), .ZN(n82) );
  NOR2X0 U70 ( .IN1(n43), .IN2(n1), .QN(n46) );
  NOR2X0 U71 ( .IN1(n35), .IN2(n1), .QN(n38) );
  INVX0 U72 ( .INP(SS_n), .ZN(n87) );
  NOR2X0 U73 ( .IN1(n23), .IN2(n83), .QN(n36) );
  NOR2X0 U74 ( .IN1(data_out[0]), .IN2(n83), .QN(n39) );
  NOR2X0 U75 ( .IN1(n24), .IN2(n85), .QN(n52) );
  NOR2X0 U76 ( .IN1(n51), .IN2(n84), .QN(n50) );
  INVX0 U77 ( .INP(n44), .ZN(n81) );
  NOR2X0 U78 ( .IN1(n42), .IN2(SS_n), .QN(n34) );
  NOR2X0 U79 ( .IN1(data_out[0]), .IN2(MOSI), .QN(n40) );
  NOR2X0 U80 ( .IN1(MOSI), .IN2(n23), .QN(n37) );
  OA21X1 U81 ( .IN1(n24), .IN2(n84), .IN3(n47), .Q(n48) );
  NAND2X0 U82 ( .IN1(counter[1]), .IN2(counter[0]), .QN(n51) );
  OA21X1 U83 ( .IN1(counter[1]), .IN2(counter[2]), .IN3(counter[3]), .Q(n42)
         );
  DELLN1X2 U84 ( .INP(rst_n), .Z(n79) );
  DELLN1X2 U85 ( .INP(rst_n), .Z(n80) );
  LATCHX1 LOCKUP ( .CLK(n89), .D(data_out[8]), .Q(test_so2) );
  LATCHX1 LOCKUP1 ( .CLK(n88), .D(data_out[9]), .Q(test_so4) );
  INVX0 U86 ( .INP(clk), .ZN(n88) );
  INVX0 U87 ( .INP(clk), .ZN(n89) );
  DELLN2X2 U88 ( .INP(test_se), .Z(n114) );
  INVX0 U89 ( .INP(n114), .ZN(n110) );
  INVX0 U90 ( .INP(n114), .ZN(n111) );
  INVX0 U91 ( .INP(n111), .ZN(n112) );
  INVX0 U92 ( .INP(n110), .ZN(n113) );
  INVX0 U93 ( .INP(n111), .ZN(n115) );
  INVX0 U94 ( .INP(n110), .ZN(n116) );
  INVX0 U95 ( .INP(n110), .ZN(n117) );
  INVX0 U96 ( .INP(n111), .ZN(n118) );
endmodule


module slave_ram_test_1 ( clk, rst_n, enable_Idle, enable_hold_address, 
        enable_write_data, enable_read_address, enable_read_data, Done, 
        rx_valid, test_si, test_so, test_se );
  input clk, rst_n, enable_Idle, enable_hold_address, enable_write_data,
         enable_read_address, enable_read_data, Done, test_si, test_se;
  output rx_valid, test_so;
  wire   n4, n8, n10, n11, n12, n13, n14, n15, n16, n17, n18, n5, n6, n7, n9,
         n19, n21, n22;
  wire   [2:0] current_state;
  assign test_so = n4;

  SDFFARX1 \current_state_reg[0]  ( .D(n18), .SI(test_si), .SE(test_se), .CLK(
        clk), .RSTB(n7), .Q(current_state[0]), .QN(n22) );
  SDFFARX1 \current_state_reg[2]  ( .D(n16), .SI(n21), .SE(test_se), .CLK(clk), 
        .RSTB(n6), .Q(current_state[2]), .QN(n4) );
  SDFFARX1 \current_state_reg[1]  ( .D(n17), .SI(n22), .SE(test_se), .CLK(clk), 
        .RSTB(n6), .Q(current_state[1]), .QN(n21) );
  AO21X1 U15 ( .IN1(current_state[2]), .IN2(n8), .IN3(Done), .Q(rx_valid) );
  NAND4X0 U16 ( .IN1(enable_read_data), .IN2(n11), .IN3(n4), .IN4(n9), .QN(n10) );
  AO22X1 U17 ( .IN1(current_state[1]), .IN2(n12), .IN3(n13), .IN4(n14), .Q(n17) );
  AO22X1 U18 ( .IN1(current_state[0]), .IN2(n12), .IN3(n14), .IN4(n15), .Q(n18) );
  AO21X1 U19 ( .IN1(enable_read_address), .IN2(n19), .IN3(enable_hold_address), 
        .Q(n15) );
  NOR3X0 U20 ( .IN1(current_state[1]), .IN2(current_state[2]), .IN3(
        current_state[0]), .QN(n14) );
  NOR2X0 U6 ( .IN1(current_state[0]), .IN2(current_state[1]), .QN(n8) );
  NOR2X0 U7 ( .IN1(enable_write_data), .IN2(enable_read_address), .QN(n11) );
  AND2X1 U8 ( .IN1(n5), .IN2(n8), .Q(n16) );
  OAI21X1 U9 ( .IN1(Done), .IN2(n4), .IN3(n10), .QN(n5) );
  NOR2X0 U10 ( .IN1(Done), .IN2(current_state[2]), .QN(n12) );
  NOR2X0 U11 ( .IN1(enable_hold_address), .IN2(n11), .QN(n13) );
  INVX0 U12 ( .INP(enable_write_data), .ZN(n19) );
  INVX0 U13 ( .INP(enable_hold_address), .ZN(n9) );
  DELLN1X2 U14 ( .INP(rst_n), .Z(n6) );
  DELLN1X2 U21 ( .INP(rst_n), .Z(n7) );
endmodule


module spi_slave_wrapper_test_1 ( clk, rst_n, MOSI, SS_n, rx_valid, data_out, 
        test_si3, test_si2, test_si1, test_so3, test_so2, test_so1, test_se );
  output [9:0] data_out;
  input clk, rst_n, MOSI, SS_n, test_si3, test_si2, test_si1, test_se;
  output rx_valid, test_so3, test_so2, test_so1;
  wire   enable_Idle, enable_hold_address, enable_write_data,
         enable_read_address, enable_read_data, Done, n3, n4;

  DEserializer_test_1 deserializer_inst ( .clk(clk), .rst_n(rst_n), .MOSI(MOSI), .SS_n(SS_n), .enable_Idle(enable_Idle), .enable_hold_address(
        enable_hold_address), .enable_write_data(enable_write_data), 
        .enable_read_address(enable_read_address), .enable_read_data(
        enable_read_data), .Done(Done), .data_out(data_out), .SI(1'b0), 
        .test_si4(n3), .test_si3(test_si3), .test_si2(test_si2), .test_si1(
        test_si1), .test_so4(test_so3), .test_so3(n4), .test_so2(test_so2), 
        .test_so1(test_so1), .test_se(test_se) );
  slave_ram_test_1 slave_ram_inst ( .clk(clk), .rst_n(rst_n), .enable_Idle(
        enable_Idle), .enable_hold_address(enable_hold_address), 
        .enable_write_data(enable_write_data), .enable_read_address(
        enable_read_address), .enable_read_data(enable_read_data), .Done(Done), 
        .rx_valid(rx_valid), .test_si(n4), .test_so(n3), .test_se(test_se) );
endmodule


module serializer_test_1 ( clk, rst_n, data_out, tx_valid, MISO, test_si2, 
        test_si1, test_so2, test_so1, test_se );
  input [7:0] data_out;
  input clk, rst_n, tx_valid, test_si2, test_si1, test_se;
  output MISO, test_so2, test_so1;
  wire   N15, N25, N26, N27, N28, N29, n9, n10, n11, n13, n14, n15, n16, n1,
         n2, n8, n12, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27,
         n28, n29, n35, n36;
  wire   [3:0] counter;

  SDFFARX1 \counter_reg[0]  ( .D(N25), .SI(test_si1), .SE(n36), .CLK(clk), 
        .RSTB(n17), .Q(counter[0]), .QN(n11) );
  SDFFARX1 \counter_reg[2]  ( .D(N27), .SI(counter[1]), .SE(n36), .CLK(clk), 
        .RSTB(n12), .Q(n26), .QN(n9) );
  SDFFARX1 \counter_reg[3]  ( .D(N28), .SI(n9), .SE(n36), .CLK(clk), .RSTB(n12), .Q(counter[3]), .QN(test_so1) );
  SDFFARX1 MISO_reg ( .D(N29), .SI(test_si2), .SE(test_se), .CLK(clk), .RSTB(
        n8), .Q(MISO) );
  SDFFARX1 \counter_reg[1]  ( .D(N26), .SI(counter[0]), .SE(test_se), .CLK(clk), .RSTB(n8), .Q(counter[1]), .QN(n10) );
  AND2X1 U13 ( .IN1(N15), .IN2(n13), .Q(N29) );
  NOR4X0 U14 ( .IN1(n9), .IN2(n10), .IN3(n2), .IN4(n27), .QN(N28) );
  OAI21X1 U15 ( .IN1(n9), .IN2(n14), .IN3(n15), .QN(N27) );
  NAND4X0 U16 ( .IN1(n13), .IN2(counter[0]), .IN3(counter[1]), .IN4(n9), .QN(
        n15) );
  AOI21X1 U17 ( .IN1(n10), .IN2(n13), .IN3(N25), .QN(n14) );
  XNOR2X1 U18 ( .IN1(counter[0]), .IN2(counter[1]), .Q(n16) );
  INVX0 U8 ( .INP(n11), .ZN(n1) );
  INVX0 U9 ( .INP(n1), .ZN(n2) );
  INVX0 U10 ( .INP(n13), .ZN(n27) );
  NOR2X0 U11 ( .IN1(n28), .IN2(counter[3]), .QN(n13) );
  INVX0 U12 ( .INP(tx_valid), .ZN(n28) );
  NOR2X0 U19 ( .IN1(n27), .IN2(counter[0]), .QN(N25) );
  NOR2X0 U20 ( .IN1(n16), .IN2(n27), .QN(N26) );
  INVX0 U21 ( .INP(n26), .ZN(n25) );
  INVX0 U22 ( .INP(n10), .ZN(n24) );
  DELLN1X2 U23 ( .INP(rst_n), .Z(n8) );
  DELLN1X2 U24 ( .INP(rst_n), .Z(n12) );
  DELLN1X2 U25 ( .INP(rst_n), .Z(n17) );
  AO22X1 U26 ( .IN1(data_out[7]), .IN2(n2), .IN3(data_out[6]), .IN4(n1), .Q(
        n19) );
  AO22X1 U27 ( .IN1(data_out[5]), .IN2(n2), .IN3(data_out[4]), .IN4(n1), .Q(
        n18) );
  AO22X1 U28 ( .IN1(n10), .IN2(n19), .IN3(n18), .IN4(n24), .Q(n23) );
  AO22X1 U29 ( .IN1(data_out[3]), .IN2(n11), .IN3(data_out[2]), .IN4(n1), .Q(
        n21) );
  AO22X1 U30 ( .IN1(data_out[1]), .IN2(n11), .IN3(data_out[0]), .IN4(n1), .Q(
        n20) );
  AO22X1 U31 ( .IN1(n21), .IN2(n10), .IN3(n20), .IN4(n24), .Q(n22) );
  AO22X1 U32 ( .IN1(n25), .IN2(n23), .IN3(n22), .IN4(n26), .Q(N15) );
  LATCHX1 LOCKUP ( .CLK(n29), .D(MISO), .Q(test_so2) );
  INVX0 U33 ( .INP(clk), .ZN(n29) );
  INVX0 U34 ( .INP(test_se), .ZN(n35) );
  INVX0 U35 ( .INP(n35), .ZN(n36) );
endmodule


module golden_wrapper ( clk, rst_n, data_out, tx_valid, SS_n, MOSI, rx_valid, 
        deserialized_data, MISO, SI, SE, scan_clk, scan_rst, test_mode, SO, 
        test_si2, test_si3 );
  input [7:0] data_out;
  output [9:0] deserialized_data;
  input clk, rst_n, tx_valid, SS_n, MOSI, SI, SE, scan_clk, scan_rst,
         test_mode, test_si2, test_si3;
  output rx_valid, MISO, SO;
  wire   n12, n13, CLK_MUX, RST_MUX, n2, n5, n9, n10, n14, n15, n16, n17;

  MUX21X1 U1 ( .IN1(n12), .IN2(n2), .S(n15), .Q(deserialized_data[9]) );
  MUX21X1 U2 ( .IN1(n13), .IN2(n5), .S(n15), .Q(deserialized_data[8]) );
  INVX0 U3 ( .INP(SE), .ZN(n14) );
  INVX0 U4 ( .INP(n14), .ZN(n15) );
  INVX0 U5 ( .INP(n14), .ZN(n16) );
  INVX0 U6 ( .INP(n14), .ZN(n17) );
  MUX_dft_1 MUX_dft_clk ( .IN_0(clk), .IN_1(scan_clk), .SEL(test_mode), .OUT(
        CLK_MUX) );
  MUX_dft_0 MUX_dft_rst ( .IN_0(rst_n), .IN_1(scan_rst), .SEL(test_mode), 
        .OUT(RST_MUX) );
  spi_slave_wrapper_test_1 spi_slave_inst ( .clk(CLK_MUX), .rst_n(RST_MUX), 
        .MOSI(MOSI), .SS_n(SS_n), .rx_valid(rx_valid), .data_out({n12, n13, 
        deserialized_data[7:0]}), .test_si3(test_si3), .test_si2(test_si2), 
        .test_si1(n10), .test_so3(n2), .test_so2(n5), .test_so1(n9), .test_se(
        n16) );
  serializer_test_1 serializer_inst ( .clk(CLK_MUX), .rst_n(RST_MUX), 
        .data_out(data_out), .tx_valid(tx_valid), .MISO(MISO), .test_si2(n9), 
        .test_si1(SI), .test_so2(SO), .test_so1(n10), .test_se(n17) );
endmodule

