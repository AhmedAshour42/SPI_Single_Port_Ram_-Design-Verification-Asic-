/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : O-2018.06-SP1
// Date      : Thu Dec  4 05:03:45 2025
/////////////////////////////////////////////////////////////


module DEserializer ( clk, rst_n, MOSI, SS_n, enable_Idle, enable_hold_address, 
        enable_write_data, enable_read_address, enable_read_data, Done, 
        data_out );
  output [9:0] data_out;
  input clk, rst_n, MOSI, SS_n;
  output enable_Idle, enable_hold_address, enable_write_data,
         enable_read_address, enable_read_data, Done;
  wire   n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31,
         n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45,
         n46, n47, n48, n49, n50, n51, n1, n2, n52, n53, n54, n55, n56, n57,
         n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71;
  wire   [3:0] counter;

  AO22X1 U3 ( .IN1(data_out[8]), .IN2(n69), .IN3(data_out[9]), .IN4(n64), .Q(
        n33) );
  AO22X1 U4 ( .IN1(data_out[7]), .IN2(n68), .IN3(data_out[8]), .IN4(n63), .Q(
        n34) );
  AO22X1 U5 ( .IN1(data_out[6]), .IN2(n69), .IN3(data_out[7]), .IN4(n64), .Q(
        n35) );
  AO22X1 U6 ( .IN1(data_out[5]), .IN2(n68), .IN3(data_out[6]), .IN4(n63), .Q(
        n36) );
  AO22X1 U7 ( .IN1(data_out[4]), .IN2(n71), .IN3(data_out[5]), .IN4(n66), .Q(
        n37) );
  AO22X1 U8 ( .IN1(data_out[3]), .IN2(n70), .IN3(data_out[4]), .IN4(n65), .Q(
        n38) );
  AO22X1 U9 ( .IN1(data_out[2]), .IN2(n71), .IN3(data_out[3]), .IN4(n66), .Q(
        n39) );
  AO22X1 U10 ( .IN1(data_out[1]), .IN2(n70), .IN3(data_out[2]), .IN4(n65), .Q(
        n40) );
  AO22X1 U11 ( .IN1(data_out[0]), .IN2(n69), .IN3(data_out[1]), .IN4(n64), .Q(
        n41) );
  NOR2X0 U13 ( .IN1(n7), .IN2(n8), .QN(n6) );
  AO22X1 U14 ( .IN1(enable_read_address), .IN2(n5), .IN3(n9), .IN4(n10), .Q(
        n43) );
  NOR2X0 U15 ( .IN1(MOSI), .IN2(n7), .QN(n9) );
  AO22X1 U16 ( .IN1(enable_write_data), .IN2(n5), .IN3(n11), .IN4(MOSI), .Q(
        n44) );
  NOR2X0 U17 ( .IN1(data_out[0]), .IN2(n8), .QN(n11) );
  INVX0 U18 ( .INP(n10), .ZN(n8) );
  AO22X1 U19 ( .IN1(enable_hold_address), .IN2(n5), .IN3(n12), .IN4(n10), .Q(
        n45) );
  NOR2X0 U20 ( .IN1(n5), .IN2(SS_n), .QN(n10) );
  NOR2X0 U21 ( .IN1(data_out[0]), .IN2(MOSI), .QN(n12) );
  AND2X1 U22 ( .IN1(n13), .IN2(n14), .Q(n5) );
  AO22X1 U24 ( .IN1(MOSI), .IN2(n68), .IN3(data_out[0]), .IN4(n63), .Q(n46) );
  INVX0 U25 ( .INP(n3), .ZN(n4) );
  AO22X1 U27 ( .IN1(Done), .IN2(n19), .IN3(n20), .IN4(n13), .Q(n47) );
  OAI21X1 U28 ( .IN1(n21), .IN2(n16), .IN3(n22), .QN(n48) );
  NAND4X0 U29 ( .IN1(n23), .IN2(n24), .IN3(n25), .IN4(n16), .QN(n22) );
  OAI21X1 U30 ( .IN1(n26), .IN2(n15), .IN3(n27), .QN(n49) );
  AO22X1 U33 ( .IN1(counter[3]), .IN2(n29), .IN3(n30), .IN4(counter[2]), .Q(
        n50) );
  NOR2X0 U34 ( .IN1(n31), .IN2(n28), .QN(n30) );
  INVX0 U35 ( .INP(n21), .ZN(n29) );
  OA21X1 U36 ( .IN1(n28), .IN2(n24), .IN3(n25), .Q(n21) );
  INVX0 U37 ( .INP(n31), .ZN(n24) );
  INVX0 U39 ( .INP(n23), .ZN(n28) );
  AO22X1 U40 ( .IN1(n19), .IN2(n60), .IN3(n32), .IN4(n23), .Q(n51) );
  NOR2X0 U41 ( .IN1(n20), .IN2(SS_n), .QN(n23) );
  INVX0 U44 ( .INP(n25), .ZN(n19) );
  NAND2X0 U45 ( .IN1(n18), .IN2(n13), .QN(n25) );
  INVX0 U46 ( .INP(SS_n), .ZN(n13) );
  OA21X1 U47 ( .IN1(counter[1]), .IN2(counter[2]), .IN3(counter[3]), .Q(n18)
         );
  DFFARX1_HVT \counter_reg[0]  ( .D(n51), .CLK(clk), .RSTB(n55), .Q(counter[0]) );
  DFFARX1_HVT Done_reg ( .D(n47), .CLK(clk), .RSTB(n58), .Q(Done) );
  DFFARX1_HVT enable_read_data_reg ( .D(n42), .CLK(clk), .RSTB(n57), .Q(
        enable_read_data) );
  DFFARX1_HVT enable_read_address_reg ( .D(n43), .CLK(clk), .RSTB(n56), .Q(
        enable_read_address) );
  DFFARX1_HVT enable_write_data_reg ( .D(n44), .CLK(clk), .RSTB(n52), .Q(
        enable_write_data) );
  DFFARX1_HVT enable_hold_address_reg ( .D(n45), .CLK(clk), .RSTB(n2), .Q(
        enable_hold_address) );
  DFFARX1_HVT \data_out_reg[9]  ( .D(n33), .CLK(clk), .RSTB(n56), .Q(
        data_out[9]) );
  DFFARX1_HVT \data_out_reg[8]  ( .D(n34), .CLK(clk), .RSTB(n57), .Q(
        data_out[8]) );
  DFFARX1_HVT \data_out_reg[7]  ( .D(n35), .CLK(clk), .RSTB(n53), .Q(
        data_out[7]) );
  DFFARX1_HVT \data_out_reg[6]  ( .D(n36), .CLK(clk), .RSTB(n58), .Q(
        data_out[6]) );
  DFFARX1_HVT \data_out_reg[5]  ( .D(n37), .CLK(clk), .RSTB(n52), .Q(
        data_out[5]) );
  DFFARX1_HVT \data_out_reg[4]  ( .D(n38), .CLK(clk), .RSTB(n55), .Q(
        data_out[4]) );
  DFFARX1_HVT \data_out_reg[3]  ( .D(n39), .CLK(clk), .RSTB(n52), .Q(
        data_out[3]) );
  DFFARX1_HVT \data_out_reg[2]  ( .D(n40), .CLK(clk), .RSTB(n58), .Q(
        data_out[2]) );
  DFFARX1_HVT \data_out_reg[1]  ( .D(n41), .CLK(clk), .RSTB(n53), .Q(
        data_out[1]) );
  DFFARX1_HVT \data_out_reg[0]  ( .D(n46), .CLK(clk), .RSTB(n53), .Q(
        data_out[0]), .QN(n7) );
  DFFARX1_HVT \counter_reg[3]  ( .D(n50), .CLK(clk), .RSTB(n57), .Q(counter[3]), .QN(n17) );
  DFFARX1_HVT \counter_reg[1]  ( .D(n49), .CLK(clk), .RSTB(n56), .Q(counter[1]), .QN(n15) );
  DFFARX1_HVT \counter_reg[2]  ( .D(n48), .CLK(clk), .RSTB(n2), .Q(counter[2]), 
        .QN(n16) );
  DFFASX2_HVT enable_Idle_reg ( .D(SS_n), .CLK(clk), .SETB(n55), .Q(
        enable_Idle) );
  INVX0_HVT U12 ( .INP(n55), .ZN(n1) );
  IBUFFX4_HVT U23 ( .INP(n1), .ZN(n2) );
  IBUFFX4_HVT U26 ( .INP(n1), .ZN(n52) );
  IBUFFX4_HVT U31 ( .INP(n1), .ZN(n53) );
  INVX0_HVT U32 ( .INP(n54), .ZN(n57) );
  IBUFFX4_HVT U38 ( .INP(rst_n), .ZN(n54) );
  INVX0 U42 ( .INP(n54), .ZN(n55) );
  INVX0 U43 ( .INP(n54), .ZN(n56) );
  INVX0 U48 ( .INP(n54), .ZN(n58) );
  AND4X1 U49 ( .IN1(n59), .IN2(counter[3]), .IN3(n15), .IN4(n16), .Q(n20) );
  AO22X1_HVT U50 ( .IN1(enable_read_data), .IN2(n5), .IN3(n6), .IN4(MOSI), .Q(
        n42) );
  NBUFFX2_HVT U51 ( .INP(counter[0]), .Z(n59) );
  NBUFFX2 U52 ( .INP(counter[0]), .Z(n60) );
  NBUFFX2 U53 ( .INP(counter[0]), .Z(n61) );
  NAND4X0_HVT U54 ( .IN1(n60), .IN2(n15), .IN3(n16), .IN4(n17), .QN(n14) );
  NAND2X0_HVT U55 ( .IN1(counter[1]), .IN2(n61), .QN(n31) );
  OA21X1_HVT U56 ( .IN1(n61), .IN2(n28), .IN3(n25), .Q(n26) );
  NAND4X1_HVT U57 ( .IN1(n23), .IN2(n60), .IN3(n25), .IN4(n15), .QN(n27) );
  NOR2X0_HVT U58 ( .IN1(n61), .IN2(n19), .QN(n32) );
  INVX0 U59 ( .INP(n4), .ZN(n62) );
  INVX0 U60 ( .INP(n62), .ZN(n63) );
  INVX0 U61 ( .INP(n62), .ZN(n64) );
  INVX0 U62 ( .INP(n62), .ZN(n65) );
  INVX0 U63 ( .INP(n62), .ZN(n66) );
  INVX0 U64 ( .INP(n3), .ZN(n67) );
  INVX0 U65 ( .INP(n67), .ZN(n68) );
  INVX0 U66 ( .INP(n67), .ZN(n69) );
  INVX0 U67 ( .INP(n67), .ZN(n70) );
  INVX0 U68 ( .INP(n67), .ZN(n71) );
  NOR2X0_HVT U69 ( .IN1(n18), .IN2(SS_n), .QN(n3) );
endmodule


module slave_ram ( clk, rst_n, enable_Idle, enable_hold_address, 
        enable_write_data, enable_read_address, enable_read_data, Done, 
        rx_valid );
  input clk, rst_n, enable_Idle, enable_hold_address, enable_write_data,
         enable_read_address, enable_read_data, Done;
  output rx_valid;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16
;
  wire   [2:0] current_state;

  AO21X1 U3 ( .IN1(current_state[2]), .IN2(n1), .IN3(Done), .Q(rx_valid) );
  AO22X1 U4 ( .IN1(current_state[1]), .IN2(n2), .IN3(n3), .IN4(n4), .Q(n13) );
  NOR2X0 U5 ( .IN1(enable_hold_address), .IN2(n5), .QN(n3) );
  NOR2X0 U6 ( .IN1(n6), .IN2(n7), .QN(n14) );
  INVX0 U7 ( .INP(n1), .ZN(n7) );
  NOR2X0 U8 ( .IN1(current_state[0]), .IN2(current_state[1]), .QN(n1) );
  OA21X1 U9 ( .IN1(Done), .IN2(n8), .IN3(n9), .Q(n6) );
  NAND4X0 U10 ( .IN1(enable_read_data), .IN2(n5), .IN3(n8), .IN4(n10), .QN(n9)
         );
  INVX0 U11 ( .INP(enable_hold_address), .ZN(n10) );
  NOR2X0 U12 ( .IN1(enable_write_data), .IN2(enable_read_address), .QN(n5) );
  AO22X1 U13 ( .IN1(current_state[0]), .IN2(n2), .IN3(n4), .IN4(n11), .Q(n15)
         );
  AO21X1 U14 ( .IN1(enable_read_address), .IN2(n12), .IN3(enable_hold_address), 
        .Q(n11) );
  INVX0 U15 ( .INP(enable_write_data), .ZN(n12) );
  NOR3X0 U16 ( .IN1(current_state[1]), .IN2(current_state[2]), .IN3(
        current_state[0]), .QN(n4) );
  NOR2X0 U17 ( .IN1(Done), .IN2(current_state[2]), .QN(n2) );
  DFFARX1_HVT \current_state_reg[1]  ( .D(n13), .CLK(clk), .RSTB(n16), .Q(
        current_state[1]) );
  DFFARX1_HVT \current_state_reg[2]  ( .D(n14), .CLK(clk), .RSTB(n16), .Q(
        current_state[2]), .QN(n8) );
  DFFARX1_HVT \current_state_reg[0]  ( .D(n15), .CLK(clk), .RSTB(n16), .Q(
        current_state[0]) );
  NBUFFX2 U18 ( .INP(rst_n), .Z(n16) );
endmodule


module spi_slave_wrapper ( clk, rst_n, MOSI, SS_n, rx_valid, data_out );
  output [9:0] data_out;
  input clk, rst_n, MOSI, SS_n;
  output rx_valid;
  wire   enable_Idle, enable_hold_address, enable_write_data,
         enable_read_address, enable_read_data, Done;

  DEserializer deserializer_inst ( .clk(clk), .rst_n(rst_n), .MOSI(MOSI), 
        .SS_n(SS_n), .enable_Idle(enable_Idle), .enable_hold_address(
        enable_hold_address), .enable_write_data(enable_write_data), 
        .enable_read_address(enable_read_address), .enable_read_data(
        enable_read_data), .Done(Done), .data_out(data_out) );
  slave_ram slave_ram_inst ( .clk(clk), .rst_n(rst_n), .enable_Idle(
        enable_Idle), .enable_hold_address(enable_hold_address), 
        .enable_write_data(enable_write_data), .enable_read_address(
        enable_read_address), .enable_read_data(enable_read_data), .Done(Done), 
        .rx_valid(rx_valid) );
endmodule


module serializer ( clk, rst_n, data_out, tx_valid, MISO );
  input [7:0] data_out;
  input clk, rst_n, tx_valid;
  output MISO;
  wire   N4, N5, N6, N15, N25, N26, N27, N28, N29, n3, n4, n5, n6, n7, n8, n1,
         n2, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18;
  wire   [3:0] counter;

  AND2X1 U3 ( .IN1(N15), .IN2(n3), .Q(N29) );
  OAI21X1 U5 ( .IN1(N6), .IN2(n5), .IN3(n6), .QN(N27) );
  NAND4X0 U6 ( .IN1(n3), .IN2(counter[0]), .IN3(counter[1]), .IN4(N6), .QN(n6)
         );
  AOI21X1 U7 ( .IN1(N5), .IN2(n3), .IN3(N25), .QN(n5) );
  NOR2X0 U8 ( .IN1(n7), .IN2(n4), .QN(N26) );
  XNOR2X1 U9 ( .IN1(counter[0]), .IN2(counter[1]), .Q(n7) );
  NOR2X0 U10 ( .IN1(n4), .IN2(counter[0]), .QN(N25) );
  INVX0 U11 ( .INP(n3), .ZN(n4) );
  NOR2X0 U12 ( .IN1(n8), .IN2(counter[3]), .QN(n3) );
  INVX0 U13 ( .INP(tx_valid), .ZN(n8) );
  DFFARX1_HVT \counter_reg[0]  ( .D(N25), .CLK(clk), .RSTB(n2), .Q(counter[0]), 
        .QN(N4) );
  DFFARX1_HVT MISO_reg ( .D(N29), .CLK(clk), .RSTB(n1), .Q(MISO) );
  DFFARX1_HVT \counter_reg[2]  ( .D(N27), .CLK(clk), .RSTB(n1), .Q(n18), .QN(
        N6) );
  DFFARX1_HVT \counter_reg[1]  ( .D(N26), .CLK(clk), .RSTB(n2), .Q(counter[1]), 
        .QN(N5) );
  DFFARX1_HVT \counter_reg[3]  ( .D(N28), .CLK(clk), .RSTB(n2), .Q(counter[3])
         );
  NBUFFX2_HVT U4 ( .INP(rst_n), .Z(n1) );
  NBUFFX2 U14 ( .INP(rst_n), .Z(n2) );
  AO22X1_HVT U15 ( .IN1(data_out[3]), .IN2(N4), .IN3(data_out[2]), .IN4(n11), 
        .Q(n14) );
  AO22X1_HVT U16 ( .IN1(data_out[1]), .IN2(N4), .IN3(data_out[0]), .IN4(n11), 
        .Q(n13) );
  NOR4X1_HVT U17 ( .IN1(N6), .IN2(N5), .IN3(N4), .IN4(n4), .QN(N28) );
  INVX0 U18 ( .INP(N4), .ZN(n11) );
  AO22X1 U19 ( .IN1(data_out[7]), .IN2(N4), .IN3(data_out[6]), .IN4(n11), .Q(
        n10) );
  AO22X1 U20 ( .IN1(data_out[5]), .IN2(N4), .IN3(data_out[4]), .IN4(n11), .Q(
        n9) );
  INVX0 U21 ( .INP(N5), .ZN(n12) );
  AO22X1 U22 ( .IN1(N5), .IN2(n10), .IN3(n9), .IN4(n12), .Q(n16) );
  AO22X1 U23 ( .IN1(n14), .IN2(N5), .IN3(n13), .IN4(n12), .Q(n15) );
  AO22X1 U24 ( .IN1(n17), .IN2(n16), .IN3(n15), .IN4(n18), .Q(N15) );
  INVX1 U25 ( .INP(n18), .ZN(n17) );
endmodule


module golden_wrapper ( clk, rst_n, data_out, tx_valid, SS_n, MOSI, rx_valid, 
        deserialized_data, MISO );
  input [7:0] data_out;
  output [9:0] deserialized_data;
  input clk, rst_n, tx_valid, SS_n, MOSI;
  output rx_valid, MISO;
  wire   n1, n2, n3;

  spi_slave_wrapper spi_slave_inst ( .clk(clk), .rst_n(n3), .MOSI(MOSI), 
        .SS_n(SS_n), .rx_valid(rx_valid), .data_out(deserialized_data) );
  serializer serializer_inst ( .clk(clk), .rst_n(n1), .data_out(data_out), 
        .tx_valid(tx_valid), .MISO(MISO) );
  INVX0_HVT U1 ( .INP(n2), .ZN(n1) );
  INVX0 U2 ( .INP(n2), .ZN(n3) );
  INVX0 U3 ( .INP(rst_n), .ZN(n2) );
endmodule

