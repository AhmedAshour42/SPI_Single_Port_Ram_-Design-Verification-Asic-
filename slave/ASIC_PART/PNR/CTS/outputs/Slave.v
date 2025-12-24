// IC Compiler II Verilog Writer
// Generated on 12/21/2025 at 00:31:23
// Library Name: Slave.dlib
// Block Name: PL_DONE
// User Label: 
// Write Command: write_verilog -include { all } outputs/Slave.v
module serializer_test_1 ( clk , rst_n , data_out , tx_valid , MISO , 
    test_si2 , test_si1 , test_so2 , test_so1 , test_se , VDD , VSS , 
    dftopt2 , dftopt0 , dftopt1 , dftopt5 , dftopt7 , dftopt9 , dftopt3 , 
    \counter[1] , PLACE_HFSNET_1 , dftopt12 , n29 , cts1 ) ;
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
output n29 ;
input  cts1 ;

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
wire [3:0] counter ;
supply1 VDD ;
supply0 VSS ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;

assign counter[1] = \counter[1] ;

SDFFARX1 \counter_reg[0] ( .D ( N25 ) , .SI ( dftopt3 ) , .SE ( test_se ) , 
    .CLK ( cts1 ) , .RSTB ( PLACE_HFSNET_1 ) , .Q ( counter[0] ) , 
    .QN ( n11 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[2] ( .D ( N27 ) , .SI ( dftopt12 ) , .SE ( test_se ) , 
    .CLK ( cts1 ) , .RSTB ( PLACE_HFSNET_1 ) , .Q ( n26 ) , .QN ( n9 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[3] ( .D ( N28 ) , .SI ( counter[0] ) , .SE ( test_se ) , 
    .CLK ( cts1 ) , .RSTB ( PLACE_HFSNET_1 ) , .Q ( counter[3] ) , 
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
INVX32 U33 ( .INP ( clk ) , .ZN ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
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
    PLACE_HFSNET_8 , dftopt4 , dftopt5 , dftopt6 , dftopt7 , cts0 , cts1 ) ;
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
input  cts0 ;
input  cts1 ;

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
    .CLK ( cts1 ) , .RSTB ( PLACE_HFSNET_0 ) , .Q ( Done ) , 
    .QN ( dftopt2_gOb5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[1] ( .D ( n69 ) , .SI ( dftopt4 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( clk ) , .RSTB ( PLACE_HFSNET_1 ) , 
    .Q ( counter[1] ) , .QN ( n32 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_read_address_reg ( .D ( n63 ) , .SI ( n93 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( cts1 ) , .RSTB ( PLACE_HFSNET_0 ) , 
    .Q ( enable_read_address ) , .QN ( n94 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_hold_address_reg ( .D ( n65 ) , .SI ( n94 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( cts1 ) , .RSTB ( PLACE_HFSNET_0 ) , 
    .Q ( enable_hold_address ) , .QN ( dftopt5 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1 enable_read_data_reg ( .D ( n62 ) , .SI ( n32 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( cts1 ) , .RSTB ( PLACE_HFSNET_0 ) , 
    .Q ( enable_read_data ) , .QN ( n93 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_write_data_reg ( .D ( n64 ) , .SI ( dftopt10 ) , 
    .SE ( PLACE_HFSNET_7 ) , .CLK ( cts1 ) , .RSTB ( PLACE_HFSNET_1 ) , 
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
LATCHX1 LOCKUP ( .CLK ( cts0 ) , .D ( data_out[8] ) , .Q ( test_so2 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_4 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
LATCHX1 LOCKUP1 ( .CLK ( cts0 ) , .D ( data_out[9] ) , .Q ( test_so4 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module spi_slave_wrapper_test_1 ( clk , rst_n , MOSI , SS_n , rx_valid , 
    data_out , test_si3 , test_si2 , test_si1 , test_so3 , test_so2 , 
    test_so1 , test_se , VDD , VSS , dftopt0 , dftopt2 , dftopt3 , dftopt5 , 
    dftopt7 , dftopt8 , dftopt9 , dftopt10 , PLACE_HFSNET_1 , PLACE_HFSNET_2 , 
    PLACE_HFSNET_8 , dftopt1 , dftopt12 , cts0 , cts1 ) ;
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
input  cts0 ;
input  cts1 ;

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
    .dftopt7 ( dftopt14 ) , .cts0 ( cts0 ) , .cts1 ( cts1 ) ) ;
slave_ram_test_1 slave_ram_inst ( .clk ( cts1 ) , .rst_n ( PLACE_HFSNET_0 ) , 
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

MUX21X2 U1 ( .IN1 ( IN_0 ) , .IN2 ( IN_1 ) , .S ( SEL ) , .Q ( OUT ) , 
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
wire optlc_net_729 ;
wire optlc_net_730 ;
wire optlc_net_731 ;
supply1 VDD ;
supply0 VSS ;
wire optlc_net_732 ;
wire optlc_net_733 ;
wire optlc_net_734 ;
wire optlc_net_735 ;
wire optlc_net_736 ;
wire optlc_net_737 ;
wire optlc_net_738 ;
wire optlc_net_739 ;
wire optlc_net_740 ;
wire optlc_net_741 ;
wire optlc_net_742 ;
wire optlc_net_743 ;
wire optlc_net_744 ;
wire optlc_net_745 ;
wire optlc_net_746 ;
wire optlc_net_747 ;
wire optlc_net_748 ;
wire optlc_net_749 ;
wire optlc_net_750 ;
wire optlc_net_751 ;
wire optlc_net_752 ;
wire optlc_net_753 ;
wire optlc_net_754 ;
wire optlc_net_755 ;
wire optlc_net_756 ;
wire optlc_net_757 ;
wire optlc_net_758 ;
wire optlc_net_759 ;
wire optlc_net_760 ;
wire optlc_net_761 ;
wire optlc_net_762 ;
wire optlc_net_763 ;
wire optlc_net_764 ;
wire optlc_net_765 ;
wire optlc_net_766 ;
wire optlc_net_767 ;
wire optlc_net_768 ;
wire optlc_net_769 ;
wire optlc_net_770 ;
wire optlc_net_771 ;
wire optlc_net_772 ;
wire optlc_net_773 ;
wire optlc_net_774 ;
wire optlc_net_775 ;
wire optlc_net_776 ;
wire optlc_net_777 ;
wire optlc_net_778 ;
wire optlc_net_779 ;
wire optlc_net_780 ;
wire optlc_net_781 ;
wire optlc_net_782 ;
wire optlc_net_783 ;
wire optlc_net_784 ;
wire optlc_net_785 ;
wire optlc_net_786 ;
wire optlc_net_787 ;
wire optlc_net_788 ;
wire optlc_net_789 ;
wire optlc_net_790 ;
wire optlc_net_791 ;
wire optlc_net_792 ;
wire optlc_net_793 ;
wire optlc_net_794 ;
wire optlc_net_795 ;
wire optlc_net_796 ;
wire optlc_net_797 ;
wire optlc_net_798 ;
wire optlc_net_799 ;
wire optlc_net_800 ;
wire optlc_net_801 ;
wire optlc_net_802 ;
wire optlc_net_803 ;
wire optlc_net_804 ;
wire optlc_net_805 ;
wire optlc_net_806 ;
wire optlc_net_807 ;
wire optlc_net_808 ;
wire optlc_net_809 ;
wire optlc_net_810 ;
wire optlc_net_811 ;
wire optlc_net_812 ;
wire optlc_net_813 ;
wire optlc_net_814 ;
wire optlc_net_815 ;
wire optlc_net_816 ;
wire optlc_net_817 ;
wire optlc_net_818 ;
wire optlc_net_819 ;
wire optlc_net_820 ;
wire optlc_net_821 ;
wire optlc_net_822 ;
wire optlc_net_823 ;
wire optlc_net_824 ;
wire optlc_net_825 ;
wire optlc_net_826 ;
wire optlc_net_827 ;
wire optlc_net_828 ;
wire optlc_net_829 ;
wire optlc_net_830 ;
wire optlc_net_831 ;
wire optlc_net_832 ;
wire optlc_net_833 ;
wire cts0 ;
wire cts1 ;
wire dftopt6 ;
wire dftopt2 ;
wire dftopt3 ;
wire cts2 ;
wire optlc_net_834 ;
wire optlc_net_835 ;
wire optlc_net_836 ;
wire optlc_net_837 ;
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
TIEL PLACE_optlc_2153 ( .ZN ( optlc_net_729 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2157 ( .ZN ( optlc_net_730 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2162 ( .ZN ( optlc_net_731 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
MUX_dft_1 MUX_dft_clk ( .IN_0 ( clk ) , .IN_1 ( scan_clk ) , 
    .SEL ( test_mode ) , .OUT ( CLK_MUX ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
MUX_dft_0 MUX_dft_rst ( .IN_0 ( rst_n ) , .IN_1 ( scan_rst ) , 
    .SEL ( test_mode ) , .OUT ( RST_MUX ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
spi_slave_wrapper_test_1 spi_slave_inst ( .clk ( cts2 ) , .rst_n ( RST_MUX ) , 
    .MOSI ( MOSI ) , .SS_n ( SS_n ) , .rx_valid ( rx_valid ) ,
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
    .dftopt1 ( MISO ) , .dftopt12 ( dftopt6 ) , .cts0 ( cts0 ) , 
    .cts1 ( cts1 ) ) ;
serializer_test_1 serializer_inst ( .clk ( cts2 ) , 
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
    .PLACE_HFSNET_1 ( PLACE_HFSNET_1 ) , .dftopt12 ( dftopt6 ) , 
    .n29 ( cts0 ) , .cts1 ( cts1 ) ) ;
NAND2X2 SpareCell_0 ( .IN1 ( optlc_net_788 ) , .IN2 ( optlc_net_786 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_1 ( .IN1 ( optlc_net_818 ) , .IN2 ( optlc_net_820 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_18 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_2 ( .IN1 ( optlc_net_833 ) , .IN2 ( optlc_net_832 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_19 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_3 ( .IN1 ( optlc_net_811 ) , .IN2 ( optlc_net_815 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_20 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_4 ( .IN1 ( optlc_net_837 ) , .IN2 ( optlc_net_836 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_21 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_5 ( .IN1 ( optlc_net_797 ) , .IN2 ( optlc_net_803 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_22 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_6 ( .IN1 ( optlc_net_801 ) , .IN2 ( optlc_net_806 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_23 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_7 ( .IN1 ( optlc_net_831 ) , .IN2 ( optlc_net_829 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_8 ( .IN1 ( optlc_net_812 ) , .IN2 ( optlc_net_809 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_25 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_9 ( .IN1 ( optlc_net_825 ) , .IN2 ( optlc_net_822 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_10 ( .IN1 ( optlc_net_830 ) , .IN2 ( optlc_net_828 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_11 ( .IN1 ( optlc_net_824 ) , .IN2 ( optlc_net_826 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_12 ( .IN1 ( optlc_net_776 ) , .IN2 ( optlc_net_784 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_13 ( .IN1 ( optlc_net_810 ) , .IN2 ( optlc_net_814 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_30 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_14 ( .IN1 ( optlc_net_823 ) , .IN2 ( optlc_net_827 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_31 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_15 ( .IN1 ( optlc_net_816 ) , .IN2 ( optlc_net_821 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_32 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_16 ( .IN1 ( optlc_net_805 ) , .IN2 ( optlc_net_798 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_33 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_17 ( .IN1 ( optlc_net_808 ) , .IN2 ( optlc_net_813 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_34 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_18 ( .IN1 ( optlc_net_834 ) , .IN2 ( optlc_net_835 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_35 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_19 ( .IN1 ( optlc_net_802 ) , .IN2 ( optlc_net_800 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_36 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_20 ( .IN1 ( optlc_net_796 ) , .IN2 ( optlc_net_804 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_37 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_21 ( .IN1 ( optlc_net_787 ) , .IN2 ( optlc_net_790 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_38 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_22 ( .IN1 ( optlc_net_765 ) , .IN2 ( optlc_net_764 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_39 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_23 ( .IN1 ( optlc_net_789 ) , .IN2 ( optlc_net_794 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_40 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X2 SpareCell_24 ( .IN1 ( optlc_net_778 ) , .IN2 ( optlc_net_775 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_41 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_0 ( .INP ( optlc_net_769 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_42 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_1 ( .INP ( optlc_net_729 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_43 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_2 ( .INP ( optlc_net_731 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_44 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_3 ( .INP ( optlc_net_736 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_45 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_4 ( .INP ( optlc_net_779 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_46 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_5 ( .INP ( optlc_net_739 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_47 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_6 ( .INP ( optlc_net_766 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_48 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_7 ( .INP ( optlc_net_783 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_49 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_8 ( .INP ( optlc_net_773 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_50 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_9 ( .INP ( optlc_net_768 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_51 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_10 ( .INP ( optlc_net_817 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_52 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_11 ( .INP ( optlc_net_761 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_53 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_12 ( .INP ( optlc_net_746 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_54 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_13 ( .INP ( optlc_net_781 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_55 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_14 ( .INP ( optlc_net_758 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_56 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_15 ( .INP ( optlc_net_799 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_57 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_16 ( .INP ( optlc_net_737 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_58 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_17 ( .INP ( optlc_net_762 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_59 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_18 ( .INP ( optlc_net_750 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_60 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_19 ( .INP ( optlc_net_757 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_61 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_20 ( .INP ( optlc_net_782 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_62 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_21 ( .INP ( optlc_net_745 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_63 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_22 ( .INP ( optlc_net_785 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_64 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_23 ( .INP ( optlc_net_740 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_65 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX2 SpareCell_0_24 ( .INP ( optlc_net_767 ) , 
    .ZN ( SYNOPSYS_UNCONNECTED_66 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_0 ( .IN1 ( optlc_net_770 ) , .IN2 ( optlc_net_770 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_67 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_1 ( .IN1 ( optlc_net_760 ) , .IN2 ( optlc_net_760 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_68 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_2 ( .IN1 ( optlc_net_771 ) , .IN2 ( optlc_net_763 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_69 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_3 ( .IN1 ( optlc_net_738 ) , .IN2 ( optlc_net_738 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_70 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_4 ( .IN1 ( optlc_net_777 ) , .IN2 ( optlc_net_777 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_71 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_5 ( .IN1 ( optlc_net_730 ) , .IN2 ( optlc_net_730 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_72 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_6 ( .IN1 ( optlc_net_735 ) , .IN2 ( optlc_net_755 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_73 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_7 ( .IN1 ( optlc_net_795 ) , .IN2 ( optlc_net_791 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_74 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_8 ( .IN1 ( optlc_net_733 ) , .IN2 ( optlc_net_733 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_75 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_9 ( .IN1 ( optlc_net_751 ) , .IN2 ( optlc_net_751 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_76 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_10 ( .IN1 ( optlc_net_792 ) , .IN2 ( optlc_net_819 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_77 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_11 ( .IN1 ( optlc_net_772 ) , .IN2 ( optlc_net_772 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_78 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_12 ( .IN1 ( optlc_net_747 ) , .IN2 ( optlc_net_747 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_79 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_13 ( .IN1 ( optlc_net_774 ) , .IN2 ( optlc_net_774 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_80 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_14 ( .IN1 ( optlc_net_734 ) , .IN2 ( optlc_net_734 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_81 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_15 ( .IN1 ( optlc_net_807 ) , .IN2 ( optlc_net_749 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_82 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_16 ( .IN1 ( optlc_net_741 ) , .IN2 ( optlc_net_753 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_83 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_17 ( .IN1 ( optlc_net_743 ) , .IN2 ( optlc_net_743 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_84 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_18 ( .IN1 ( optlc_net_732 ) , .IN2 ( optlc_net_742 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_85 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_19 ( .IN1 ( optlc_net_780 ) , .IN2 ( optlc_net_780 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_86 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_20 ( .IN1 ( optlc_net_752 ) , .IN2 ( optlc_net_744 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_87 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_21 ( .IN1 ( optlc_net_748 ) , .IN2 ( optlc_net_759 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_88 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_22 ( .IN1 ( optlc_net_756 ) , .IN2 ( optlc_net_756 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_89 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_23 ( .IN1 ( optlc_net_793 ) , .IN2 ( optlc_net_793 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_90 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
XOR2X1 SpareCell_1_24 ( .IN1 ( optlc_net_754 ) , .IN2 ( optlc_net_754 ) , 
    .Q ( SYNOPSYS_UNCONNECTED_91 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2163 ( .ZN ( optlc_net_732 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2165 ( .ZN ( optlc_net_733 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2167 ( .ZN ( optlc_net_734 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2168 ( .ZN ( optlc_net_735 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2169 ( .ZN ( optlc_net_736 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2174 ( .ZN ( optlc_net_737 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2176 ( .ZN ( optlc_net_738 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2181 ( .ZN ( optlc_net_739 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2186 ( .ZN ( optlc_net_740 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2188 ( .ZN ( optlc_net_741 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2189 ( .ZN ( optlc_net_742 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2199 ( .ZN ( optlc_net_743 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2200 ( .ZN ( optlc_net_744 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2202 ( .ZN ( optlc_net_745 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2204 ( .ZN ( optlc_net_746 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2206 ( .ZN ( optlc_net_747 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2207 ( .ZN ( optlc_net_748 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2208 ( .ZN ( optlc_net_749 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2209 ( .ZN ( optlc_net_750 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2212 ( .ZN ( optlc_net_751 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2214 ( .ZN ( optlc_net_752 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2215 ( .ZN ( optlc_net_753 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2217 ( .ZN ( optlc_net_754 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2219 ( .ZN ( optlc_net_755 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2221 ( .ZN ( optlc_net_756 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2222 ( .ZN ( optlc_net_757 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2223 ( .ZN ( optlc_net_758 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2224 ( .ZN ( optlc_net_759 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2230 ( .ZN ( optlc_net_760 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2233 ( .ZN ( optlc_net_761 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2234 ( .ZN ( optlc_net_762 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2236 ( .ZN ( optlc_net_763 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2245 ( .ZN ( optlc_net_764 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2249 ( .ZN ( optlc_net_765 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2251 ( .ZN ( optlc_net_766 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2252 ( .ZN ( optlc_net_767 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2255 ( .ZN ( optlc_net_768 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2256 ( .ZN ( optlc_net_769 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2258 ( .ZN ( optlc_net_770 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2260 ( .ZN ( optlc_net_771 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2267 ( .ZN ( optlc_net_772 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2268 ( .ZN ( optlc_net_773 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2272 ( .ZN ( optlc_net_774 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2273 ( .ZN ( optlc_net_775 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2279 ( .ZN ( optlc_net_776 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2282 ( .ZN ( optlc_net_777 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2289 ( .ZN ( optlc_net_778 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2297 ( .ZN ( optlc_net_779 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2299 ( .ZN ( optlc_net_780 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2302 ( .ZN ( optlc_net_781 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2304 ( .ZN ( optlc_net_782 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2306 ( .ZN ( optlc_net_783 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2307 ( .ZN ( optlc_net_784 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2310 ( .ZN ( optlc_net_785 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2324 ( .ZN ( optlc_net_786 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2325 ( .ZN ( optlc_net_787 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2326 ( .ZN ( optlc_net_788 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2329 ( .ZN ( optlc_net_789 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2332 ( .ZN ( optlc_net_790 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2334 ( .ZN ( optlc_net_791 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2337 ( .ZN ( optlc_net_792 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2339 ( .ZN ( optlc_net_793 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2340 ( .ZN ( optlc_net_794 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2341 ( .ZN ( optlc_net_795 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2342 ( .ZN ( optlc_net_796 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2344 ( .ZN ( optlc_net_797 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2345 ( .ZN ( optlc_net_798 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2346 ( .ZN ( optlc_net_799 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2347 ( .ZN ( optlc_net_800 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2350 ( .ZN ( optlc_net_801 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2357 ( .ZN ( optlc_net_802 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2359 ( .ZN ( optlc_net_803 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2364 ( .ZN ( optlc_net_804 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2365 ( .ZN ( optlc_net_805 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2366 ( .ZN ( optlc_net_806 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2367 ( .ZN ( optlc_net_807 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2369 ( .ZN ( optlc_net_808 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2371 ( .ZN ( optlc_net_809 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2372 ( .ZN ( optlc_net_810 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2375 ( .ZN ( optlc_net_811 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2384 ( .ZN ( optlc_net_812 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2385 ( .ZN ( optlc_net_813 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2386 ( .ZN ( optlc_net_814 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2387 ( .ZN ( optlc_net_815 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2389 ( .ZN ( optlc_net_816 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2392 ( .ZN ( optlc_net_817 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2396 ( .ZN ( optlc_net_818 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2399 ( .ZN ( optlc_net_819 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2400 ( .ZN ( optlc_net_820 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2401 ( .ZN ( optlc_net_821 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2402 ( .ZN ( optlc_net_822 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2403 ( .ZN ( optlc_net_823 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2406 ( .ZN ( optlc_net_824 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2410 ( .ZN ( optlc_net_825 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2411 ( .ZN ( optlc_net_826 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2412 ( .ZN ( optlc_net_827 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2413 ( .ZN ( optlc_net_828 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2416 ( .ZN ( optlc_net_829 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2418 ( .ZN ( optlc_net_830 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2419 ( .ZN ( optlc_net_831 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2420 ( .ZN ( optlc_net_832 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 PLACE_HFSBUF_172_363 ( .INP ( RST_MUX ) , .Z ( PLACE_HFSNET_1 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 PLACE_HFSBUF_41_364 ( .INP ( RST_MUX ) , .Z ( PLACE_HFSNET_2 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2423 ( .ZN ( optlc_net_833 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4 CTS_cto_buf_drc_1799 ( .INP ( CLK_MUX ) , .Z ( cts1 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NBUFFX16 CTS_cto_buf_drc_1800 ( .INP ( CLK_MUX ) , .Z ( cts2 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2424 ( .ZN ( optlc_net_834 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2426 ( .ZN ( optlc_net_835 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2427 ( .ZN ( optlc_net_836 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
TIEL PLACE_optlc_2428 ( .ZN ( optlc_net_837 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


