// IC Compiler II Verilog Writer
// Generated on 12/20/2025 at 22:24:03
// Library Name: Slave.dlib
// Block Name: Slave_pl
// User Label: 
// Write Command: write_verilog -include { all } outputs/Slave.v
module serializer_test_1 ( clk , rst_n , data_out , tx_valid , MISO , 
    test_si2 , test_si1 , test_so2 , test_so1 , test_se , VDD , VSS , 
    dftopt2 , dftopt0 , dftopt1 , dftopt5 , dftopt7 , dftopt9 , dftopt3 , 
    \counter[1] , PLACE_HFSNET_1 , dftopt12 ) ;
input  clk ;
input  rst_n ;
input  [7:0] data_out ;
input  tx_valid ;
output MISO ;
input  test_si2 ;
input  test_si1 ;
output test_so2 ;
output test_so1 ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt2 ;
input  dftopt0 ;
output dftopt1 ;
input  dftopt5 ;
input  dftopt7 ;
input  dftopt9 ;
input  dftopt3 ;
output \counter[1] ;
input  PLACE_HFSNET_1 ;
input  dftopt12 ;

wire test_so1_gOb4 ;
wire N15 ;
wire N25 ;
wire N26 ;
wire N27 ;
wire N28 ;
wire N29 ;
wire n9 ;
wire n10 ;
wire n11 ;
wire n13 ;
wire n14 ;
wire n15 ;
wire n16 ;
wire n1 ;
wire n2 ;
wire n18 ;
wire n19 ;
wire n20 ;
wire n21 ;
wire n22 ;
wire n23 ;
wire n24 ;
wire n25 ;
wire n26 ;
wire n27 ;
wire n28 ;
wire n29 ;
wire [3:0] counter ;
supply1 VDD ;
supply0 VSS ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;

assign counter[1] = \counter[1] ;

SDFFARX1 \counter_reg[0] ( .D ( N25 ) , .SI ( dftopt3 ) , .SE ( test_se ) , 
    .CLK ( clk ) , .RSTB ( PLACE_HFSNET_1 ) , .Q ( counter[0] ) , 
    .QN ( n11 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[2] ( .D ( N27 ) , .SI ( dftopt12 ) , .SE ( test_se ) , 
    .CLK ( clk ) , .RSTB ( PLACE_HFSNET_1 ) , .Q ( n26 ) , .QN ( n9 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[3] ( .D ( N28 ) , .SI ( counter[0] ) , .SE ( test_se ) , 
    .CLK ( clk ) , .RSTB ( PLACE_HFSNET_1 ) , .Q ( counter[3] ) , 
    .QN ( test_so1_gOb4 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 MISO_reg ( .D ( N29 ) , .SI ( dftopt9 ) , .SE ( test_se ) , 
    .CLK ( clk ) , .RSTB ( rst_n ) , .Q ( MISO ) , 
    .QN ( SYNOPSYS_UNCONNECTED_1 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[1] ( .D ( N26 ) , .SI ( test_so1_gOb4 ) , 
    .SE ( test_se ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_1 ) , 
    .Q ( \counter[1] ) , .QN ( n10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1 U13 ( .IN1 ( N15 ) , .IN2 ( n13 ) , .Q ( N29 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR4X0 U14 ( .IN1 ( n9 ) , .IN2 ( n10 ) , .IN3 ( n2 ) , .IN4 ( n27 ) , 
    .QN ( N28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21X1 U15 ( .IN1 ( n9 ) , .IN2 ( n14 ) , .IN3 ( n15 ) , .QN ( N27 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4X0 U16 ( .IN1 ( n13 ) , .IN2 ( counter[0] ) , .IN3 ( \counter[1] ) , 
    .IN4 ( n9 ) , .QN ( n15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AOI21X1 U17 ( .IN1 ( n10 ) , .IN2 ( n13 ) , .IN3 ( N25 ) , .QN ( n14 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2X1 U18 ( .IN1 ( counter[0] ) , .IN2 ( \counter[1] ) , .Q ( n16 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U8 ( .INP ( n11 ) , .ZN ( n1 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U9 ( .INP ( n1 ) , .ZN ( n2 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U10 ( .INP ( n13 ) , .ZN ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U11 ( .IN1 ( n28 ) , .IN2 ( counter[3] ) , .QN ( n13 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0 U12 ( .INP ( tx_valid ) , .ZN ( n28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U19 ( .IN1 ( n27 ) , .IN2 ( counter[0] ) , .QN ( N25 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2X0 U20 ( .IN1 ( n16 ) , .IN2 ( n27 ) , .QN ( N26 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0 U21 ( .INP ( n26 ) , .ZN ( n25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U22 ( .INP ( n10 ) , .ZN ( n24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U26 ( .IN1 ( data_out[7] ) , .IN2 ( n2 ) , .IN3 ( data_out[6] ) , 
    .IN4 ( n1 ) , .Q ( n19 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U27 ( .IN1 ( data_out[5] ) , .IN2 ( n2 ) , .IN3 ( data_out[4] ) , 
    .IN4 ( n1 ) , .Q ( n18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U28 ( .IN1 ( n10 ) , .IN2 ( n19 ) , .IN3 ( n18 ) , .IN4 ( n24 ) , 
    .Q ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U29 ( .IN1 ( data_out[3] ) , .IN2 ( n11 ) , .IN3 ( data_out[2] ) , 
    .IN4 ( n1 ) , .Q ( n21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U30 ( .IN1 ( data_out[1] ) , .IN2 ( n11 ) , .IN3 ( data_out[0] ) , 
    .IN4 ( n1 ) , .Q ( n20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U31 ( .IN1 ( n21 ) , .IN2 ( n10 ) , .IN3 ( n20 ) , .IN4 ( n24 ) , 
    .Q ( n22 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U32 ( .IN1 ( n25 ) , .IN2 ( n23 ) , .IN3 ( n22 ) , .IN4 ( n26 ) , 
    .Q ( N15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
LATCHX1 LOCKUP ( .CLK ( n29 ) , .D ( n9 ) , .Q ( test_so2 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_2 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U33 ( .INP ( clk ) , .ZN ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module slave_ram_test_1 ( clk , rst_n , enable_Idle , enable_hold_address , 
    enable_write_data , enable_read_address , enable_read_data , Done , 
    rx_valid , test_si , test_so , test_se , VDD , VSS , dftopt3 , dftopt0 , 
    dftopt1 , dftopt2 , dftopt4 , dftopt5 , dftopt6 , dftopt7 ) ;
input  clk ;
input  rst_n ;
input  enable_Idle ;
input  enable_hold_address ;
input  enable_write_data ;
input  enable_read_address ;
input  enable_read_data ;
input  Done ;
output rx_valid ;
input  test_si ;
output test_so ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt3 ;
input  dftopt0 ;
output dftopt1 ;
input  dftopt2 ;
output dftopt4 ;
input  dftopt5 ;
input  dftopt6 ;
output dftopt7 ;

wire test_so_gOb0 ;
wire n4 ;
wire n8 ;
wire n10 ;
wire n11 ;
wire n12 ;
wire n13 ;
wire n14 ;
wire n15 ;
wire n16 ;
wire n17 ;
wire n18 ;
wire n5 ;
wire n9 ;
wire n19 ;
wire dftopt1_gOb6 ;
wire [2:0] current_state ;
supply1 VDD ;
supply0 VSS ;

assign n4 = test_so_gOb0 ;

SDFFARX1 \current_state_reg[0] ( .D ( n18 ) , .SI ( test_so_gOb0 ) , 
    .SE ( test_se ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( current_state[0] ) , .QN ( dftopt1_gOb6 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1 \current_state_reg[2] ( .D ( n16 ) , .SI ( dftopt6 ) , 
    .SE ( test_se ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( current_state[2] ) , .QN ( test_so_gOb0 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1 \current_state_reg[1] ( .D ( n17 ) , .SI ( dftopt1_gOb6 ) , 
    .SE ( test_se ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( current_state[1] ) , .QN ( dftopt7 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO21X1 U15 ( .IN1 ( current_state[2] ) , .IN2 ( n8 ) , .IN3 ( Done ) , 
    .Q ( rx_valid ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4X0 U16 ( .IN1 ( enable_read_data ) , .IN2 ( n11 ) , 
    .IN3 ( test_so_gOb0 ) , .IN4 ( n9 ) , .QN ( n10 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
AO22X1 U17 ( .IN1 ( current_state[1] ) , .IN2 ( n12 ) , .IN3 ( n13 ) , 
    .IN4 ( n14 ) , .Q ( n17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U18 ( .IN1 ( current_state[0] ) , .IN2 ( n12 ) , .IN3 ( n14 ) , 
    .IN4 ( n15 ) , .Q ( n18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO21X1 U19 ( .IN1 ( enable_read_address ) , .IN2 ( n19 ) , 
    .IN3 ( enable_hold_address ) , .Q ( n15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR3X0 U20 ( .IN1 ( current_state[1] ) , .IN2 ( current_state[2] ) , 
    .IN3 ( current_state[0] ) , .QN ( n14 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U6 ( .IN1 ( current_state[0] ) , .IN2 ( current_state[1] ) , 
    .QN ( n8 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U7 ( .IN1 ( enable_write_data ) , .IN2 ( enable_read_address ) , 
    .QN ( n11 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1 U8 ( .IN1 ( n5 ) , .IN2 ( n8 ) , .Q ( n16 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OAI21X1 U9 ( .IN1 ( Done ) , .IN2 ( test_so_gOb0 ) , .IN3 ( n10 ) , 
    .QN ( n5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U10 ( .IN1 ( Done ) , .IN2 ( current_state[2] ) , .QN ( n12 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U11 ( .IN1 ( enable_hold_address ) , .IN2 ( n11 ) , .QN ( n13 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U12 ( .INP ( enable_write_data ) , .ZN ( n19 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0 U13 ( .INP ( enable_hold_address ) , .ZN ( n9 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
endmodule


module DEserializer_test_1 ( clk , rst_n , MOSI , SS_n , enable_Idle , 
    enable_hold_address , enable_write_data , enable_read_address , 
    enable_read_data , Done , data_out , SI , test_si4 , test_si3 , test_si2 , 
    test_si1 , test_so4 , test_so3 , test_so2 , test_so1 , test_se , VDD , 
    VSS , dftopt0 , dftopt1 , dftopt8 , dftopt10 , dftopt2 , dftopt3 , 
    PLACE_HFSNET_0 , PLACE_HFSNET_1 , PLACE_HFSNET_2 , PLACE_HFSNET_7 , 
    PLACE_HFSNET_8 , dftopt4 , dftopt5 , dftopt6 , dftopt7 ) ;
input  clk ;
input  rst_n ;
input  MOSI ;
input  SS_n ;
output enable_Idle ;
output enable_hold_address ;
output enable_write_data ;
output enable_read_address ;
output enable_read_data ;
output Done ;
output [9:0] data_out ;
input  SI ;
input  test_si4 ;
input  test_si3 ;
input  test_si2 ;
input  test_si1 ;
output test_so4 ;
output test_so3 ;
output test_so2 ;
output test_so1 ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt0 ;
output dftopt1 ;
input  dftopt8 ;
input  dftopt10 ;
output dftopt2 ;
input  dftopt3 ;
input  PLACE_HFSNET_0 ;
input  PLACE_HFSNET_1 ;
input  PLACE_HFSNET_2 ;
input  PLACE_HFSNET_7 ;
input  PLACE_HFSNET_8 ;
input  dftopt4 ;
output dftopt5 ;
output dftopt6 ;
input  dftopt7 ;

wire test_so1_gOb3 ;
wire n25 ;
wire PLACE_HFSNET_3 ;
wire n23 ;
wire n30 ;
wire n32 ;
wire n34 ;
wire n35 ;
wire n36 ;
wire n37 ;
wire n38 ;
wire n39 ;
wire n40 ;
wire n41 ;
wire n42 ;
wire n43 ;
wire n44 ;
wire n45 ;
wire n46 ;
wire n47 ;
wire n48 ;
wire n49 ;
wire n50 ;
wire n51 ;
wire n52 ;
wire n53 ;
wire n54 ;
wire n55 ;
wire n56 ;
wire n57 ;
wire n58 ;
wire n59 ;
wire n60 ;
wire n61 ;
wire n62 ;
wire n63 ;
wire n64 ;
wire n65 ;
wire n66 ;
wire n67 ;
wire n68 ;
wire n69 ;
wire n70 ;
wire n71 ;
wire PLACE_HFSNET_4 ;
wire PLACE_HFSNET_5 ;
wire PLACE_HFSNET_6 ;
wire n81 ;
wire n82 ;
wire n83 ;
wire n84 ;
wire n85 ;
wire n87 ;
wire n88 ;
wire n89 ;
wire n93 ;
wire n94 ;
wire n97 ;
wire n98 ;
wire n99 ;
wire n100 ;
wire n101 ;
wire n102 ;
wire n103 ;
wire n104 ;
wire dftopt2_gOb5 ;
wire [3:0] counter ;
supply1 VDD ;
supply0 VSS ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;
wire SYNOPSYS_UNCONNECTED_3 ;
wire SYNOPSYS_UNCONNECTED_4 ;
wire SYNOPSYS_UNCONNECTED_5 ;

assign n25 = test_so1_gOb3 ;

SDFFARX1 \counter_reg[0] ( .D ( n71 ) , .SI ( test_si2 ) , 
    .SE ( PLACE_HFSNET_6 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_2 ) , 
    .Q ( counter[0] ) , .QN ( n104 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[3] ( .D ( n70 ) , .SI ( n23 ) , .SE ( PLACE_HFSNET_6 ) , 
    .CLK ( clk ) , .RSTB ( PLACE_HFSNET_2 ) , .Q ( counter[3] ) , 
    .QN ( test_so1_gOb3 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[0] ( .D ( n66 ) , .SI ( n104 ) , 
    .SE ( PLACE_HFSNET_6 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_2 ) , 
    .Q ( data_out[0] ) , .QN ( n23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[1] ( .D ( n61 ) , .SI ( n100 ) , 
    .SE ( PLACE_HFSNET_6 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_2 ) , 
    .Q ( data_out[1] ) , .QN ( n103 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[2] ( .D ( n60 ) , .SI ( dftopt0 ) , 
    .SE ( PLACE_HFSNET_6 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_2 ) , 
    .Q ( data_out[2] ) , .QN ( n102 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[3] ( .D ( n59 ) , .SI ( test_so1_gOb3 ) , 
    .SE ( PLACE_HFSNET_6 ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( data_out[3] ) , .QN ( n101 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[4] ( .D ( n58 ) , .SI ( n102 ) , 
    .SE ( PLACE_HFSNET_6 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_2 ) , 
    .Q ( data_out[4] ) , .QN ( n100 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[5] ( .D ( n57 ) , .SI ( n30 ) , 
    .SE ( PLACE_HFSNET_8 ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( data_out[5] ) , .QN ( n99 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[6] ( .D ( n56 ) , .SI ( n99 ) , 
    .SE ( PLACE_HFSNET_8 ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( data_out[6] ) , .QN ( n98 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[7] ( .D ( n55 ) , .SI ( n98 ) , 
    .SE ( PLACE_HFSNET_8 ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( data_out[7] ) , .QN ( n97 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[8] ( .D ( n54 ) , .SI ( n97 ) , 
    .SE ( PLACE_HFSNET_8 ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( data_out[8] ) , .QN ( SYNOPSYS_UNCONNECTED_1 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[9] ( .D ( n53 ) , .SI ( dftopt2_gOb5 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( data_out[9] ) , .QN ( SYNOPSYS_UNCONNECTED_2 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[2] ( .D ( n68 ) , .SI ( n101 ) , 
    .SE ( PLACE_HFSNET_6 ) , .CLK ( clk ) , .RSTB ( rst_n ) , 
    .Q ( counter[2] ) , .QN ( n30 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 Done_reg ( .D ( n67 ) , .SI ( dftopt7 ) , .SE ( PLACE_HFSNET_7 ) , 
    .CLK ( clk ) , .RSTB ( PLACE_HFSNET_0 ) , .Q ( Done ) , 
    .QN ( dftopt2_gOb5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[1] ( .D ( n69 ) , .SI ( dftopt4 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_1 ) , 
    .Q ( counter[1] ) , .QN ( n32 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_read_address_reg ( .D ( n63 ) , .SI ( n93 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_0 ) , 
    .Q ( enable_read_address ) , .QN ( n94 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_hold_address_reg ( .D ( n65 ) , .SI ( n94 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_0 ) , 
    .Q ( enable_hold_address ) , .QN ( dftopt5 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1 enable_read_data_reg ( .D ( n62 ) , .SI ( n32 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_0 ) , 
    .Q ( enable_read_data ) , .QN ( n93 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_write_data_reg ( .D ( n64 ) , .SI ( dftopt10 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_1 ) , 
    .Q ( enable_write_data ) , .QN ( dftopt6 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U54 ( .IN1 ( enable_read_address ) , .IN2 ( n35 ) , .IN3 ( n37 ) , 
    .IN4 ( n38 ) , .Q ( n63 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U55 ( .IN1 ( enable_write_data ) , .IN2 ( n35 ) , .IN3 ( n39 ) , 
    .IN4 ( MOSI ) , .Q ( n64 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U56 ( .IN1 ( enable_hold_address ) , .IN2 ( n35 ) , .IN3 ( n40 ) , 
    .IN4 ( n38 ) , .Q ( n65 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1 U57 ( .IN1 ( n87 ) , .IN2 ( n41 ) , .Q ( n35 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NAND4X0 U58 ( .IN1 ( counter[0] ) , .IN2 ( n32 ) , .IN3 ( n30 ) , 
    .IN4 ( test_so1_gOb3 ) , .QN ( n41 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U60 ( .IN1 ( Done ) , .IN2 ( n85 ) , .IN3 ( n43 ) , .IN4 ( n87 ) , 
    .Q ( n67 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21X1 U61 ( .IN1 ( n44 ) , .IN2 ( n30 ) , .IN3 ( n45 ) , .QN ( n68 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4X0 U62 ( .IN1 ( n46 ) , .IN2 ( n82 ) , .IN3 ( n47 ) , .IN4 ( n30 ) , 
    .QN ( n45 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21X1 U63 ( .IN1 ( n48 ) , .IN2 ( n32 ) , .IN3 ( n49 ) , .QN ( n69 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4X0 U64 ( .IN1 ( n46 ) , .IN2 ( counter[0] ) , .IN3 ( n47 ) , 
    .IN4 ( n32 ) , .QN ( n49 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U65 ( .IN1 ( counter[3] ) , .IN2 ( n81 ) , .IN3 ( n50 ) , 
    .IN4 ( counter[2] ) , .Q ( n70 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U66 ( .IN1 ( n85 ) , .IN2 ( counter[0] ) , .IN3 ( n52 ) , 
    .IN4 ( n46 ) , .Q ( n71 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFASX1 enable_Idle_reg ( .D ( SS_n ) , .SI ( n103 ) , .SE ( test_se ) , 
    .CLK ( clk ) , .SETB ( PLACE_HFSNET_2 ) , .Q ( enable_Idle ) , 
    .QN ( SYNOPSYS_UNCONNECTED_3 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND4X1 U23 ( .IN1 ( counter[0] ) , .IN2 ( counter[3] ) , .IN3 ( n32 ) , 
    .IN4 ( n30 ) , .Q ( n43 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U24 ( .IN1 ( data_out[8] ) , .IN2 ( PLACE_HFSNET_5 ) , 
    .IN3 ( data_out[9] ) , .IN4 ( PLACE_HFSNET_3 ) , .Q ( n53 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U25 ( .IN1 ( data_out[7] ) , .IN2 ( PLACE_HFSNET_5 ) , 
    .IN3 ( data_out[8] ) , .IN4 ( PLACE_HFSNET_3 ) , .Q ( n54 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U26 ( .IN1 ( data_out[6] ) , .IN2 ( PLACE_HFSNET_5 ) , 
    .IN3 ( data_out[7] ) , .IN4 ( PLACE_HFSNET_3 ) , .Q ( n55 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U27 ( .IN1 ( data_out[5] ) , .IN2 ( PLACE_HFSNET_5 ) , 
    .IN3 ( data_out[6] ) , .IN4 ( PLACE_HFSNET_3 ) , .Q ( n56 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U28 ( .IN1 ( data_out[4] ) , .IN2 ( PLACE_HFSNET_5 ) , 
    .IN3 ( data_out[5] ) , .IN4 ( PLACE_HFSNET_3 ) , .Q ( n57 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U29 ( .IN1 ( data_out[3] ) , .IN2 ( PLACE_HFSNET_5 ) , 
    .IN3 ( data_out[4] ) , .IN4 ( PLACE_HFSNET_3 ) , .Q ( n58 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U30 ( .IN1 ( data_out[2] ) , .IN2 ( PLACE_HFSNET_5 ) , 
    .IN3 ( data_out[3] ) , .IN4 ( PLACE_HFSNET_3 ) , .Q ( n59 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U31 ( .IN1 ( data_out[1] ) , .IN2 ( PLACE_HFSNET_5 ) , 
    .IN3 ( data_out[2] ) , .IN4 ( PLACE_HFSNET_3 ) , .Q ( n60 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U32 ( .IN1 ( data_out[0] ) , .IN2 ( PLACE_HFSNET_5 ) , 
    .IN3 ( data_out[1] ) , .IN4 ( PLACE_HFSNET_3 ) , .Q ( n61 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U34 ( .IN1 ( enable_read_data ) , .IN2 ( n35 ) , .IN3 ( n36 ) , 
    .IN4 ( MOSI ) , .Q ( n62 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U35 ( .IN1 ( MOSI ) , .IN2 ( PLACE_HFSNET_5 ) , .IN3 ( data_out[0] ) , 
    .IN4 ( PLACE_HFSNET_3 ) , .Q ( n66 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 PLACE_HFSBUF_331_365 ( .INP ( PLACE_HFSNET_4 ) , 
    .Z ( PLACE_HFSNET_3 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 PLACE_HFSINV_402_366 ( .INP ( n34 ) , .ZN ( PLACE_HFSNET_4 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 PLACE_HFSBUF_360_367 ( .INP ( n34 ) , .Z ( PLACE_HFSNET_5 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 PLACE_HFSBUF_41_368 ( .INP ( test_se ) , .Z ( PLACE_HFSNET_6 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U41 ( .INP ( n47 ) , .ZN ( n85 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA21X1 U42 ( .IN1 ( n84 ) , .IN2 ( n82 ) , .IN3 ( n47 ) , .Q ( n44 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U53 ( .INP ( n38 ) , .ZN ( n83 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U59 ( .INP ( n46 ) , .ZN ( n84 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X1 U67 ( .IN1 ( n42 ) , .IN2 ( n87 ) , .QN ( n47 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0 U69 ( .INP ( n51 ) , .ZN ( n82 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U70 ( .IN1 ( n43 ) , .IN2 ( SS_n ) , .QN ( n46 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2X0 U71 ( .IN1 ( n35 ) , .IN2 ( SS_n ) , .QN ( n38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0 U72 ( .INP ( SS_n ) , .ZN ( n87 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U73 ( .IN1 ( n23 ) , .IN2 ( n83 ) , .QN ( n36 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2X0 U74 ( .IN1 ( data_out[0] ) , .IN2 ( n83 ) , .QN ( n39 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U75 ( .IN1 ( counter[0] ) , .IN2 ( n85 ) , .QN ( n52 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2X0 U76 ( .IN1 ( n51 ) , .IN2 ( n84 ) , .QN ( n50 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0 U77 ( .INP ( n44 ) , .ZN ( n81 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U78 ( .IN1 ( n42 ) , .IN2 ( SS_n ) , .QN ( n34 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2X0 U79 ( .IN1 ( data_out[0] ) , .IN2 ( MOSI ) , .QN ( n40 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U80 ( .IN1 ( MOSI ) , .IN2 ( n23 ) , .QN ( n37 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
OA21X1 U81 ( .IN1 ( counter[0] ) , .IN2 ( n84 ) , .IN3 ( n47 ) , .Q ( n48 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X0 U82 ( .IN1 ( counter[1] ) , .IN2 ( counter[0] ) , .QN ( n51 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA21X1 U83 ( .IN1 ( counter[1] ) , .IN2 ( counter[2] ) , .IN3 ( counter[3] ) , 
    .Q ( n42 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
LATCHX1 LOCKUP ( .CLK ( n89 ) , .D ( data_out[8] ) , .Q ( test_so2 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_4 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
LATCHX1 LOCKUP1 ( .CLK ( n88 ) , .D ( data_out[9] ) , .Q ( test_so4 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U86 ( .INP ( clk ) , .ZN ( n88 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U87 ( .INP ( clk ) , .ZN ( n89 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module spi_slave_wrapper_test_1 ( clk , rst_n , MOSI , SS_n , rx_valid , 
    data_out , test_si3 , test_si2 , test_si1 , test_so3 , test_so2 , 
    test_so1 , test_se , VDD , VSS , dftopt0 , dftopt2 , dftopt3 , dftopt5 , 
    dftopt7 , dftopt8 , dftopt9 , dftopt10 , PLACE_HFSNET_1 , PLACE_HFSNET_2 , 
    PLACE_HFSNET_8 , dftopt1 , dftopt12 ) ;
input  clk ;
input  rst_n ;
input  MOSI ;
input  SS_n ;
output rx_valid ;
output [9:0] data_out ;
input  test_si3 ;
input  test_si2 ;
input  test_si1 ;
output test_so3 ;
output test_so2 ;
output test_so1 ;
input  test_se ;
input  VDD ;
input  VSS ;
input  dftopt0 ;
output dftopt2 ;
input  dftopt3 ;
output dftopt5 ;
output dftopt7 ;
input  dftopt8 ;
output dftopt9 ;
input  dftopt10 ;
input  PLACE_HFSNET_1 ;
input  PLACE_HFSNET_2 ;
input  PLACE_HFSNET_8 ;
input  dftopt1 ;
output dftopt12 ;

wire PLACE_HFSNET_0 ;
wire enable_hold_address ;
wire enable_write_data ;
wire enable_read_address ;
wire enable_read_data ;
wire Done ;
wire PLACE_HFSNET_7 ;
supply1 VDD ;
supply0 VSS ;
wire dftopt13 ;
wire dftopt14 ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;
wire SYNOPSYS_UNCONNECTED_3 ;
wire SYNOPSYS_UNCONNECTED_4 ;
wire SYNOPSYS_UNCONNECTED_5 ;
wire SYNOPSYS_UNCONNECTED_6 ;
wire SYNOPSYS_UNCONNECTED_7 ;
wire SYNOPSYS_UNCONNECTED_8 ;
wire SYNOPSYS_UNCONNECTED_9 ;
wire SYNOPSYS_UNCONNECTED_10 ;
wire SYNOPSYS_UNCONNECTED_11 ;
wire SYNOPSYS_UNCONNECTED_12 ;
wire SYNOPSYS_UNCONNECTED_13 ;
wire SYNOPSYS_UNCONNECTED_14 ;
wire SYNOPSYS_UNCONNECTED_15 ;
wire SYNOPSYS_UNCONNECTED_16 ;
wire SYNOPSYS_UNCONNECTED_17 ;
wire SYNOPSYS_UNCONNECTED_18 ;

DEserializer_test_1 deserializer_inst ( .clk ( clk ) , .rst_n ( rst_n ) , 
    .MOSI ( MOSI ) , .SS_n ( SS_n ) , .enable_Idle ( dftopt9 ) , 
    .enable_hold_address ( enable_hold_address ) , 
    .enable_write_data ( enable_write_data ) , 
    .enable_read_address ( enable_read_address ) , 
    .enable_read_data ( enable_read_data ) , .Done ( Done ) , 
    .data_out ( data_out ) , .SI ( VSS ) , 
    .test_si4 ( SYNOPSYS_UNCONNECTED_1 ) , 
    .test_si3 ( SYNOPSYS_UNCONNECTED_2 ) , .test_si2 ( test_si2 ) , 
    .test_si1 ( SYNOPSYS_UNCONNECTED_3 ) , .test_so4 ( test_so3 ) , 
    .test_so3 ( SYNOPSYS_UNCONNECTED_4 ) , .test_so2 ( test_so2 ) , 
    .test_so1 ( SYNOPSYS_UNCONNECTED_5 ) , .test_se ( test_se ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt0 ( dftopt0 ) , 
    .dftopt1 ( SYNOPSYS_UNCONNECTED_6 ) , 
    .dftopt8 ( SYNOPSYS_UNCONNECTED_7 ) , .dftopt10 ( dftopt10 ) , 
    .dftopt2 ( SYNOPSYS_UNCONNECTED_8 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_9 ) , .PLACE_HFSNET_0 ( PLACE_HFSNET_0 ) , 
    .PLACE_HFSNET_1 ( PLACE_HFSNET_1 ) , .PLACE_HFSNET_2 ( PLACE_HFSNET_2 ) , 
    .PLACE_HFSNET_7 ( PLACE_HFSNET_7 ) , .PLACE_HFSNET_8 ( PLACE_HFSNET_8 ) , 
    .dftopt4 ( dftopt1 ) , .dftopt5 ( dftopt12 ) , .dftopt6 ( dftopt13 ) , 
    .dftopt7 ( dftopt14 ) ) ;
slave_ram_test_1 slave_ram_inst ( .clk ( clk ) , .rst_n ( PLACE_HFSNET_0 ) , 
    .enable_Idle ( SYNOPSYS_UNCONNECTED_10 ) , 
    .enable_hold_address ( enable_hold_address ) , 
    .enable_write_data ( enable_write_data ) , 
    .enable_read_address ( enable_read_address ) , 
    .enable_read_data ( enable_read_data ) , .Done ( Done ) , 
    .rx_valid ( rx_valid ) , .test_si ( SYNOPSYS_UNCONNECTED_11 ) , 
    .test_so ( SYNOPSYS_UNCONNECTED_12 ) , .test_se ( PLACE_HFSNET_7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) , .dftopt3 ( SYNOPSYS_UNCONNECTED_13 ) , 
    .dftopt0 ( SYNOPSYS_UNCONNECTED_14 ) , 
    .dftopt1 ( SYNOPSYS_UNCONNECTED_15 ) , 
    .dftopt2 ( SYNOPSYS_UNCONNECTED_16 ) , 
    .dftopt4 ( SYNOPSYS_UNCONNECTED_17 ) , 
    .dftopt5 ( SYNOPSYS_UNCONNECTED_18 ) , .dftopt6 ( dftopt13 ) , 
    .dftopt7 ( dftopt14 ) ) ;
NBUFFX2 PLACE_HFSBUF_219_362 ( .INP ( rst_n ) , .Z ( PLACE_HFSNET_0 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 PLACE_HFSBUF_158_369 ( .INP ( test_se ) , .Z ( PLACE_HFSNET_7 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module MUX_dft_0 ( IN_0 , IN_1 , SEL , OUT , VDD , VSS ) ;
input  IN_0 ;
input  IN_1 ;
input  SEL ;
output OUT ;
input  VDD ;
input  VSS ;

supply1 VDD ;
supply0 VSS ;

MUX21X2 U1 ( .IN1 ( IN_0 ) , .IN2 ( IN_1 ) , .S ( SEL ) , .Q ( OUT ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module MUX_dft_1 ( IN_0 , IN_1 , SEL , OUT , VDD , VSS ) ;
input  IN_0 ;
input  IN_1 ;
input  SEL ;
output OUT ;
input  VDD ;
input  VSS ;

supply1 VDD ;
supply0 VSS ;

MUX21X1 U1 ( .IN1 ( IN_0 ) , .IN2 ( IN_1 ) , .S ( SEL ) , .Q ( OUT ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module golden_wrapper ( clk , rst_n , data_out , tx_valid , SS_n , MOSI , 
    rx_valid , deserialized_data , MISO , SI , SE , scan_clk , scan_rst , 
    test_mode , SO , test_si2 , test_si3 , VDD , VSS ) ;
input  clk ;
input  rst_n ;
input  [7:0] data_out ;
input  tx_valid ;
input  SS_n ;
input  MOSI ;
output rx_valid ;
output [9:0] deserialized_data ;
output MISO ;
input  SI ;
input  SE ;
input  scan_clk ;
input  scan_rst ;
input  test_mode ;
output SO ;
input  test_si2 ;
input  test_si3 ;
input  VDD ;
input  VSS ;

wire n12 ;
wire n13 ;
wire CLK_MUX ;
wire RST_MUX ;
wire n2 ;
wire n5 ;
wire PLACE_HFSNET_1 ;
wire PLACE_HFSNET_2 ;
wire PLACE_HFSNET_8 ;
wire optlc_net_520 ;
wire optlc_net_521 ;
wire optlc_net_522 ;
supply1 VDD ;
supply0 VSS ;
wire optlc_net_523 ;
wire optlc_net_524 ;
wire optlc_net_525 ;
wire optlc_net_526 ;
wire optlc_net_527 ;
wire optlc_net_528 ;
wire optlc_net_529 ;
wire optlc_net_530 ;
wire optlc_net_531 ;
wire optlc_net_532 ;
wire optlc_net_533 ;
wire optlc_net_534 ;
wire optlc_net_535 ;
wire optlc_net_536 ;
wire optlc_net_537 ;
wire optlc_net_538 ;
wire optlc_net_539 ;
wire optlc_net_540 ;
wire optlc_net_541 ;
wire optlc_net_542 ;
wire optlc_net_543 ;
wire optlc_net_544 ;
wire optlc_net_545 ;
wire optlc_net_546 ;
wire optlc_net_547 ;
wire optlc_net_548 ;
wire optlc_net_549 ;
wire optlc_net_550 ;
wire optlc_net_551 ;
wire optlc_net_552 ;
wire optlc_net_553 ;
wire optlc_net_554 ;
wire optlc_net_555 ;
wire optlc_net_556 ;
wire optlc_net_557 ;
wire optlc_net_558 ;
wire optlc_net_559 ;
wire optlc_net_560 ;
wire optlc_net_561 ;
wire optlc_net_562 ;
wire optlc_net_563 ;
wire optlc_net_564 ;
wire optlc_net_565 ;
wire optlc_net_566 ;
wire optlc_net_567 ;
wire optlc_net_568 ;
wire optlc_net_569 ;
wire optlc_net_570 ;
wire optlc_net_571 ;
wire optlc_net_572 ;
wire optlc_net_573 ;
wire optlc_net_574 ;
wire optlc_net_575 ;
wire optlc_net_576 ;
wire optlc_net_577 ;
wire optlc_net_578 ;
wire optlc_net_579 ;
wire optlc_net_580 ;
wire optlc_net_581 ;
wire optlc_net_582 ;
wire optlc_net_583 ;
wire optlc_net_584 ;
wire optlc_net_585 ;
wire optlc_net_586 ;
wire optlc_net_587 ;
wire optlc_net_588 ;
wire optlc_net_589 ;
wire optlc_net_590 ;
wire optlc_net_591 ;
wire optlc_net_592 ;
wire optlc_net_593 ;
wire optlc_net_594 ;
wire optlc_net_595 ;
wire optlc_net_596 ;
wire optlc_net_597 ;
wire optlc_net_598 ;
wire optlc_net_599 ;
wire optlc_net_600 ;
wire optlc_net_601 ;
wire optlc_net_602 ;
wire optlc_net_603 ;
wire optlc_net_604 ;
wire optlc_net_605 ;
wire optlc_net_606 ;
wire optlc_net_607 ;
wire optlc_net_608 ;
wire optlc_net_609 ;
wire optlc_net_610 ;
wire optlc_net_611 ;
wire optlc_net_612 ;
wire optlc_net_613 ;
wire optlc_net_614 ;
wire optlc_net_615 ;
wire optlc_net_616 ;
wire optlc_net_617 ;
wire optlc_net_618 ;
wire optlc_net_619 ;
wire optlc_net_620 ;
wire optlc_net_621 ;
wire optlc_net_622 ;
wire optlc_net_623 ;
wire optlc_net_624 ;
wire dftopt6 ;
wire dftopt2 ;
wire dftopt3 ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;
wire SYNOPSYS_UNCONNECTED_3 ;
wire SYNOPSYS_UNCONNECTED_4 ;
wire SYNOPSYS_UNCONNECTED_5 ;
wire SYNOPSYS_UNCONNECTED_6 ;
wire SYNOPSYS_UNCONNECTED_7 ;
wire SYNOPSYS_UNCONNECTED_8 ;
wire SYNOPSYS_UNCONNECTED_9 ;
wire SYNOPSYS_UNCONNECTED_10 ;
wire SYNOPSYS_UNCONNECTED_11 ;
wire SYNOPSYS_UNCONNECTED_12 ;
wire SYNOPSYS_UNCONNECTED_13 ;
wire SYNOPSYS_UNCONNECTED_14 ;
wire SYNOPSYS_UNCONNECTED_15 ;
wire SYNOPSYS_UNCONNECTED_16 ;
wire SYNOPSYS_UNCONNECTED_17 ;
wire SYNOPSYS_UNCONNECTED_18 ;
wire SYNOPSYS_UNCONNECTED_19 ;
wire SYNOPSYS_UNCONNECTED_20 ;
wire SYNOPSYS_UNCONNECTED_21 ;
wire SYNOPSYS_UNCONNECTED_22 ;
wire SYNOPSYS_UNCONNECTED_23 ;
wire SYNOPSYS_UNCONNECTED_24 ;
wire SYNOPSYS_UNCONNECTED_25 ;
wire SYNOPSYS_UNCONNECTED_26 ;
wire SYNOPSYS_UNCONNECTED_27 ;
wire SYNOPSYS_UNCONNECTED_28 ;
wire SYNOPSYS_UNCONNECTED_29 ;
wire SYNOPSYS_UNCONNECTED_30 ;
wire SYNOPSYS_UNCONNECTED_31 ;
wire SYNOPSYS_UNCONNECTED_32 ;
wire SYNOPSYS_UNCONNECTED_33 ;
wire SYNOPSYS_UNCONNECTED_34 ;
wire SYNOPSYS_UNCONNECTED_35 ;
wire SYNOPSYS_UNCONNECTED_36 ;
wire SYNOPSYS_UNCONNECTED_37 ;
wire SYNOPSYS_UNCONNECTED_38 ;
wire SYNOPSYS_UNCONNECTED_39 ;
wire SYNOPSYS_UNCONNECTED_40 ;
wire SYNOPSYS_UNCONNECTED_41 ;
wire SYNOPSYS_UNCONNECTED_42 ;
wire SYNOPSYS_UNCONNECTED_43 ;
wire SYNOPSYS_UNCONNECTED_44 ;
wire SYNOPSYS_UNCONNECTED_45 ;
wire SYNOPSYS_UNCONNECTED_46 ;
wire SYNOPSYS_UNCONNECTED_47 ;
wire SYNOPSYS_UNCONNECTED_48 ;
wire SYNOPSYS_UNCONNECTED_49 ;
wire SYNOPSYS_UNCONNECTED_50 ;
wire SYNOPSYS_UNCONNECTED_51 ;
wire SYNOPSYS_UNCONNECTED_52 ;
wire SYNOPSYS_UNCONNECTED_53 ;
wire SYNOPSYS_UNCONNECTED_54 ;
wire SYNOPSYS_UNCONNECTED_55 ;
wire SYNOPSYS_UNCONNECTED_56 ;
wire SYNOPSYS_UNCONNECTED_57 ;
wire SYNOPSYS_UNCONNECTED_58 ;
wire SYNOPSYS_UNCONNECTED_59 ;
wire SYNOPSYS_UNCONNECTED_60 ;
wire SYNOPSYS_UNCONNECTED_61 ;
wire SYNOPSYS_UNCONNECTED_62 ;
wire SYNOPSYS_UNCONNECTED_63 ;
wire SYNOPSYS_UNCONNECTED_64 ;
wire SYNOPSYS_UNCONNECTED_65 ;
wire SYNOPSYS_UNCONNECTED_66 ;
wire SYNOPSYS_UNCONNECTED_67 ;
wire SYNOPSYS_UNCONNECTED_68 ;
wire SYNOPSYS_UNCONNECTED_69 ;
wire SYNOPSYS_UNCONNECTED_70 ;
wire SYNOPSYS_UNCONNECTED_71 ;
wire SYNOPSYS_UNCONNECTED_72 ;
wire SYNOPSYS_UNCONNECTED_73 ;
wire SYNOPSYS_UNCONNECTED_74 ;
wire SYNOPSYS_UNCONNECTED_75 ;
wire SYNOPSYS_UNCONNECTED_76 ;
wire SYNOPSYS_UNCONNECTED_77 ;
wire SYNOPSYS_UNCONNECTED_78 ;
wire SYNOPSYS_UNCONNECTED_79 ;
wire SYNOPSYS_UNCONNECTED_80 ;
wire SYNOPSYS_UNCONNECTED_81 ;
wire SYNOPSYS_UNCONNECTED_82 ;
wire SYNOPSYS_UNCONNECTED_83 ;
wire SYNOPSYS_UNCONNECTED_84 ;
wire SYNOPSYS_UNCONNECTED_85 ;
wire SYNOPSYS_UNCONNECTED_86 ;
wire SYNOPSYS_UNCONNECTED_87 ;
wire SYNOPSYS_UNCONNECTED_88 ;
wire SYNOPSYS_UNCONNECTED_89 ;
wire SYNOPSYS_UNCONNECTED_90 ;
wire SYNOPSYS_UNCONNECTED_91 ;

MUX21X1 U1 ( .IN1 ( n12 ) , .IN2 ( n2 ) , .S ( PLACE_HFSNET_8 ) , 
    .Q ( deserialized_data[9] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
MUX21X1 U2 ( .IN1 ( n13 ) , .IN2 ( n5 ) , .S ( PLACE_HFSNET_8 ) , 
    .Q ( deserialized_data[8] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 PLACE_HFSBUF_89_370 ( .INP ( SE ) , .Z ( PLACE_HFSNET_8 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_857 ( .ZN ( optlc_net_520 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_860 ( .ZN ( optlc_net_521 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_863 ( .ZN ( optlc_net_522 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
MUX_dft_1 MUX_dft_clk ( .IN_0 ( clk ) , .IN_1 ( scan_clk ) , 
    .SEL ( test_mode ) , .OUT ( CLK_MUX ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
MUX_dft_0 MUX_dft_rst ( .IN_0 ( rst_n ) , .IN_1 ( scan_rst ) , 
    .SEL ( test_mode ) , .OUT ( RST_MUX ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
spi_slave_wrapper_test_1 spi_slave_inst ( .clk ( CLK_MUX ) , 
    .rst_n ( RST_MUX ) , .MOSI ( MOSI ) , .SS_n ( SS_n ) , 
    .rx_valid ( rx_valid ) ,
    .data_out ( { n12 , n13 , deserialized_data[7] , deserialized_data[6] , 
        deserialized_data[5] , deserialized_data[4] , deserialized_data[3] , 
        deserialized_data[2] , deserialized_data[1] , deserialized_data[0] } ) ,
    .test_si3 ( SYNOPSYS_UNCONNECTED_1 ) , .test_si2 ( test_si2 ) , 
    .test_si1 ( SYNOPSYS_UNCONNECTED_2 ) , .test_so3 ( n2 ) , 
    .test_so2 ( n5 ) , .test_so1 ( SYNOPSYS_UNCONNECTED_3 ) , 
    .test_se ( SE ) , .VDD ( VDD ) , .VSS ( VSS ) , .dftopt0 ( SI ) , 
    .dftopt2 ( SYNOPSYS_UNCONNECTED_4 ) , 
    .dftopt3 ( SYNOPSYS_UNCONNECTED_5 ) , 
    .dftopt5 ( SYNOPSYS_UNCONNECTED_6 ) , 
    .dftopt7 ( SYNOPSYS_UNCONNECTED_7 ) , 
    .dftopt8 ( SYNOPSYS_UNCONNECTED_8 ) , .dftopt9 ( dftopt2 ) , 
    .dftopt10 ( dftopt3 ) , .PLACE_HFSNET_1 ( PLACE_HFSNET_1 ) , 
    .PLACE_HFSNET_2 ( PLACE_HFSNET_2 ) , .PLACE_HFSNET_8 ( PLACE_HFSNET_8 ) , 
    .dftopt1 ( MISO ) , .dftopt12 ( dftopt6 ) ) ;
serializer_test_1 serializer_inst ( .clk ( CLK_MUX ) , 
    .rst_n ( PLACE_HFSNET_2 ) , .data_out ( data_out ) , 
    .tx_valid ( tx_valid ) , .MISO ( MISO ) , 
    .test_si2 ( SYNOPSYS_UNCONNECTED_9 ) , 
    .test_si1 ( SYNOPSYS_UNCONNECTED_10 ) , .test_so2 ( SO ) , 
    .test_so1 ( SYNOPSYS_UNCONNECTED_11 ) , .test_se ( SE ) , .VDD ( VDD ) , 
    .VSS ( VSS ) , .dftopt2 ( SYNOPSYS_UNCONNECTED_12 ) , 
    .dftopt0 ( SYNOPSYS_UNCONNECTED_13 ) , 
    .dftopt1 ( SYNOPSYS_UNCONNECTED_14 ) , 
    .dftopt5 ( SYNOPSYS_UNCONNECTED_15 ) , 
    .dftopt7 ( SYNOPSYS_UNCONNECTED_16 ) , .dftopt9 ( dftopt2 ) , 
    .dftopt3 ( test_si3 ) , .\counter[1] ( dftopt3 ) , 
    .PLACE_HFSNET_1 ( PLACE_HFSNET_1 ) , .dftopt12 ( dftopt6 ) ) ;
NAND2X2 SpareCell_0 ( .IN1 ( optlc_net_621 ) , .IN2 ( optlc_net_622 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_1 ( .IN1 ( optlc_net_581 ) , .IN2 ( optlc_net_579 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_2 ( .IN1 ( optlc_net_593 ) , .IN2 ( optlc_net_587 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_19 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_3 ( .IN1 ( optlc_net_598 ) , .IN2 ( optlc_net_600 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_4 ( .IN1 ( optlc_net_578 ) , .IN2 ( optlc_net_582 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_5 ( .IN1 ( optlc_net_623 ) , .IN2 ( optlc_net_624 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_22 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_6 ( .IN1 ( optlc_net_597 ) , .IN2 ( optlc_net_602 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_7 ( .IN1 ( optlc_net_590 ) , .IN2 ( optlc_net_592 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_8 ( .IN1 ( optlc_net_617 ) , .IN2 ( optlc_net_615 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_9 ( .IN1 ( optlc_net_588 ) , .IN2 ( optlc_net_594 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_10 ( .IN1 ( optlc_net_601 ) , .IN2 ( optlc_net_596 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_11 ( .IN1 ( optlc_net_580 ) , .IN2 ( optlc_net_583 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_12 ( .IN1 ( optlc_net_591 ) , .IN2 ( optlc_net_595 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_13 ( .IN1 ( optlc_net_604 ) , .IN2 ( optlc_net_606 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_30 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_14 ( .IN1 ( optlc_net_542 ) , .IN2 ( optlc_net_541 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_31 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_15 ( .IN1 ( optlc_net_565 ) , .IN2 ( optlc_net_569 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_32 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_16 ( .IN1 ( optlc_net_613 ) , .IN2 ( optlc_net_611 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_33 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_17 ( .IN1 ( optlc_net_603 ) , .IN2 ( optlc_net_608 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_34 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_18 ( .IN1 ( optlc_net_586 ) , .IN2 ( optlc_net_584 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_35 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_19 ( .IN1 ( optlc_net_616 ) , .IN2 ( optlc_net_618 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_36 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_20 ( .IN1 ( optlc_net_612 ) , .IN2 ( optlc_net_609 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_37 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_21 ( .IN1 ( optlc_net_614 ) , .IN2 ( optlc_net_610 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_38 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_22 ( .IN1 ( optlc_net_605 ) , .IN2 ( optlc_net_607 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_39 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_23 ( .IN1 ( optlc_net_555 ) , .IN2 ( optlc_net_554 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_40 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_24 ( .IN1 ( optlc_net_620 ) , .IN2 ( optlc_net_619 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_41 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_0 ( .INP ( optlc_net_526 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_42 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_1 ( .INP ( optlc_net_531 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_43 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_2 ( .INP ( optlc_net_548 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_44 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_3 ( .INP ( optlc_net_564 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_45 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_4 ( .INP ( optlc_net_549 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_46 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_5 ( .INP ( optlc_net_552 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_47 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_6 ( .INP ( optlc_net_525 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_48 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_7 ( .INP ( optlc_net_528 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_49 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_8 ( .INP ( optlc_net_575 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_50 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_9 ( .INP ( optlc_net_551 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_51 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_10 ( .INP ( optlc_net_577 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_52 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_11 ( .INP ( optlc_net_553 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_53 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_12 ( .INP ( optlc_net_563 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_54 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_13 ( .INP ( optlc_net_524 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_55 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_14 ( .INP ( optlc_net_522 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_56 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_15 ( .INP ( optlc_net_572 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_57 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_16 ( .INP ( optlc_net_550 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_58 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_17 ( .INP ( optlc_net_589 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_59 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_18 ( .INP ( optlc_net_566 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_60 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_19 ( .INP ( optlc_net_574 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_61 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_20 ( .INP ( optlc_net_521 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_62 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_21 ( .INP ( optlc_net_534 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_63 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_22 ( .INP ( optlc_net_558 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_64 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_23 ( .INP ( optlc_net_532 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_65 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_24 ( .INP ( optlc_net_573 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_66 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_0 ( .IN1 ( optlc_net_520 ) , .IN2 ( optlc_net_520 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_67 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_1 ( .IN1 ( optlc_net_539 ) , .IN2 ( optlc_net_539 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_68 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_2 ( .IN1 ( optlc_net_536 ) , .IN2 ( optlc_net_536 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_69 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_3 ( .IN1 ( optlc_net_535 ) , .IN2 ( optlc_net_535 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_70 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_4 ( .IN1 ( optlc_net_540 ) , .IN2 ( optlc_net_540 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_71 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_5 ( .IN1 ( optlc_net_529 ) , .IN2 ( optlc_net_529 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_72 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_6 ( .IN1 ( optlc_net_537 ) , .IN2 ( optlc_net_537 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_73 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_7 ( .IN1 ( optlc_net_533 ) , .IN2 ( optlc_net_533 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_74 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_8 ( .IN1 ( optlc_net_570 ) , .IN2 ( optlc_net_567 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_75 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_9 ( .IN1 ( optlc_net_546 ) , .IN2 ( optlc_net_546 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_76 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_10 ( .IN1 ( optlc_net_585 ) , .IN2 ( optlc_net_585 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_77 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_11 ( .IN1 ( optlc_net_559 ) , .IN2 ( optlc_net_559 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_78 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_12 ( .IN1 ( optlc_net_557 ) , .IN2 ( optlc_net_561 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_79 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_13 ( .IN1 ( optlc_net_547 ) , .IN2 ( optlc_net_547 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_80 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_14 ( .IN1 ( optlc_net_545 ) , .IN2 ( optlc_net_545 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_81 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_15 ( .IN1 ( optlc_net_568 ) , .IN2 ( optlc_net_568 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_82 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_16 ( .IN1 ( optlc_net_556 ) , .IN2 ( optlc_net_556 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_83 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_17 ( .IN1 ( optlc_net_523 ) , .IN2 ( optlc_net_523 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_84 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_18 ( .IN1 ( optlc_net_530 ) , .IN2 ( optlc_net_530 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_85 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_19 ( .IN1 ( optlc_net_576 ) , .IN2 ( optlc_net_599 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_86 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_20 ( .IN1 ( optlc_net_544 ) , .IN2 ( optlc_net_544 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_87 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_21 ( .IN1 ( optlc_net_543 ) , .IN2 ( optlc_net_538 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_88 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_22 ( .IN1 ( optlc_net_571 ) , .IN2 ( optlc_net_571 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_89 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_23 ( .IN1 ( optlc_net_560 ) , .IN2 ( optlc_net_562 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_90 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_24 ( .IN1 ( optlc_net_527 ) , .IN2 ( optlc_net_527 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_91 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_866 ( .ZN ( optlc_net_523 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_867 ( .ZN ( optlc_net_524 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_869 ( .ZN ( optlc_net_525 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_880 ( .ZN ( optlc_net_526 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_883 ( .ZN ( optlc_net_527 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_884 ( .ZN ( optlc_net_528 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_888 ( .ZN ( optlc_net_529 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_890 ( .ZN ( optlc_net_530 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_891 ( .ZN ( optlc_net_531 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_893 ( .ZN ( optlc_net_532 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_900 ( .ZN ( optlc_net_533 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_901 ( .ZN ( optlc_net_534 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_904 ( .ZN ( optlc_net_535 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_906 ( .ZN ( optlc_net_536 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_909 ( .ZN ( optlc_net_537 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_911 ( .ZN ( optlc_net_538 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_913 ( .ZN ( optlc_net_539 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_915 ( .ZN ( optlc_net_540 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_916 ( .ZN ( optlc_net_541 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_917 ( .ZN ( optlc_net_542 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_918 ( .ZN ( optlc_net_543 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_920 ( .ZN ( optlc_net_544 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_923 ( .ZN ( optlc_net_545 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_925 ( .ZN ( optlc_net_546 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_927 ( .ZN ( optlc_net_547 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_928 ( .ZN ( optlc_net_548 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_929 ( .ZN ( optlc_net_549 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_930 ( .ZN ( optlc_net_550 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_931 ( .ZN ( optlc_net_551 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_933 ( .ZN ( optlc_net_552 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_935 ( .ZN ( optlc_net_553 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_942 ( .ZN ( optlc_net_554 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_948 ( .ZN ( optlc_net_555 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_960 ( .ZN ( optlc_net_556 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_962 ( .ZN ( optlc_net_557 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_964 ( .ZN ( optlc_net_558 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_966 ( .ZN ( optlc_net_559 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_967 ( .ZN ( optlc_net_560 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_968 ( .ZN ( optlc_net_561 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_969 ( .ZN ( optlc_net_562 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_973 ( .ZN ( optlc_net_563 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_974 ( .ZN ( optlc_net_564 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_977 ( .ZN ( optlc_net_565 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_979 ( .ZN ( optlc_net_566 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_985 ( .ZN ( optlc_net_567 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_989 ( .ZN ( optlc_net_568 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_993 ( .ZN ( optlc_net_569 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_996 ( .ZN ( optlc_net_570 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1002 ( .ZN ( optlc_net_571 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1003 ( .ZN ( optlc_net_572 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1007 ( .ZN ( optlc_net_573 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1008 ( .ZN ( optlc_net_574 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1009 ( .ZN ( optlc_net_575 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1010 ( .ZN ( optlc_net_576 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1012 ( .ZN ( optlc_net_577 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1017 ( .ZN ( optlc_net_578 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1026 ( .ZN ( optlc_net_579 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1027 ( .ZN ( optlc_net_580 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1028 ( .ZN ( optlc_net_581 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1033 ( .ZN ( optlc_net_582 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1034 ( .ZN ( optlc_net_583 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1035 ( .ZN ( optlc_net_584 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1037 ( .ZN ( optlc_net_585 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1039 ( .ZN ( optlc_net_586 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1045 ( .ZN ( optlc_net_587 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1046 ( .ZN ( optlc_net_588 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1053 ( .ZN ( optlc_net_589 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1054 ( .ZN ( optlc_net_590 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1055 ( .ZN ( optlc_net_591 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1056 ( .ZN ( optlc_net_592 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1057 ( .ZN ( optlc_net_593 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1058 ( .ZN ( optlc_net_594 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1062 ( .ZN ( optlc_net_595 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1063 ( .ZN ( optlc_net_596 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1065 ( .ZN ( optlc_net_597 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1068 ( .ZN ( optlc_net_598 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1076 ( .ZN ( optlc_net_599 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1078 ( .ZN ( optlc_net_600 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1079 ( .ZN ( optlc_net_601 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1080 ( .ZN ( optlc_net_602 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1082 ( .ZN ( optlc_net_603 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1086 ( .ZN ( optlc_net_604 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1089 ( .ZN ( optlc_net_605 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1092 ( .ZN ( optlc_net_606 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1093 ( .ZN ( optlc_net_607 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1094 ( .ZN ( optlc_net_608 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1095 ( .ZN ( optlc_net_609 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1099 ( .ZN ( optlc_net_610 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1102 ( .ZN ( optlc_net_611 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1103 ( .ZN ( optlc_net_612 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1104 ( .ZN ( optlc_net_613 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1105 ( .ZN ( optlc_net_614 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1106 ( .ZN ( optlc_net_615 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1108 ( .ZN ( optlc_net_616 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1111 ( .ZN ( optlc_net_617 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1112 ( .ZN ( optlc_net_618 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1113 ( .ZN ( optlc_net_619 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1116 ( .ZN ( optlc_net_620 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1118 ( .ZN ( optlc_net_621 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1119 ( .ZN ( optlc_net_622 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1120 ( .ZN ( optlc_net_623 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 PLACE_HFSBUF_172_363 ( .INP ( RST_MUX ) , .Z ( PLACE_HFSNET_1 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 PLACE_HFSBUF_41_364 ( .INP ( RST_MUX ) , .Z ( PLACE_HFSNET_2 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_1121 ( .ZN ( optlc_net_624 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


