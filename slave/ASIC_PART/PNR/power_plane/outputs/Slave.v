// IC Compiler II Verilog Writer
// Generated on 12/20/2025 at 22:19:57
// Library Name: Slave.dlib
// Block Name: Slave_pp
// User Label: 
// Write Command: write_verilog -include { all } outputs/Slave.v
module serializer_test_1 ( clk , rst_n , data_out , tx_valid , MISO , 
    test_si2 , test_si1 , test_so2 , test_so1 , test_se , VDD , VSS ) ;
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
wire n8 ;
wire n12 ;
wire n17 ;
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
wire n35 ;
wire n36 ;
wire [3:0] counter ;
supply1 VDD ;
supply0 VSS ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;

SDFFARX1 \counter_reg[0] ( .D ( N25 ) , .SI ( test_si1 ) , .SE ( n36 ) , 
    .CLK ( clk ) , .RSTB ( n17 ) , .Q ( counter[0] ) , .QN ( n11 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[2] ( .D ( N27 ) , .SI ( counter[1] ) , .SE ( n36 ) , 
    .CLK ( clk ) , .RSTB ( n12 ) , .Q ( n26 ) , .QN ( n9 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[3] ( .D ( N28 ) , .SI ( n9 ) , .SE ( n36 ) , 
    .CLK ( clk ) , .RSTB ( n12 ) , .Q ( counter[3] ) , .QN ( test_so1 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 MISO_reg ( .D ( N29 ) , .SI ( test_si2 ) , .SE ( test_se ) , 
    .CLK ( clk ) , .RSTB ( n8 ) , .Q ( MISO ) , 
    .QN ( SYNOPSYS_UNCONNECTED_1 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[1] ( .D ( N26 ) , .SI ( counter[0] ) , .SE ( test_se ) , 
    .CLK ( clk ) , .RSTB ( n8 ) , .Q ( counter[1] ) , .QN ( n10 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1 U13 ( .IN1 ( N15 ) , .IN2 ( n13 ) , .Q ( N29 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR4X0 U14 ( .IN1 ( n9 ) , .IN2 ( n10 ) , .IN3 ( n2 ) , .IN4 ( n27 ) , 
    .QN ( N28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21X1 U15 ( .IN1 ( n9 ) , .IN2 ( n14 ) , .IN3 ( n15 ) , .QN ( N27 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4X0 U16 ( .IN1 ( n13 ) , .IN2 ( counter[0] ) , .IN3 ( counter[1] ) , 
    .IN4 ( n9 ) , .QN ( n15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AOI21X1 U17 ( .IN1 ( n10 ) , .IN2 ( n13 ) , .IN3 ( N25 ) , .QN ( n14 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
XNOR2X1 U18 ( .IN1 ( counter[0] ) , .IN2 ( counter[1] ) , .Q ( n16 ) , 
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
DELLN1X2 U23 ( .INP ( rst_n ) , .Z ( n8 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U24 ( .INP ( rst_n ) , .Z ( n12 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U25 ( .INP ( rst_n ) , .Z ( n17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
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
LATCHX1 LOCKUP ( .CLK ( n29 ) , .D ( MISO ) , .Q ( test_so2 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_2 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U33 ( .INP ( clk ) , .ZN ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U34 ( .INP ( test_se ) , .ZN ( n35 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U35 ( .INP ( n35 ) , .ZN ( n36 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module slave_ram_test_1 ( clk , rst_n , enable_Idle , enable_hold_address , 
    enable_write_data , enable_read_address , enable_read_data , Done , 
    rx_valid , test_si , test_so , test_se , VDD , VSS ) ;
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
wire n6 ;
wire n7 ;
wire n9 ;
wire n19 ;
wire n21 ;
wire n22 ;
wire [2:0] current_state ;
supply1 VDD ;
supply0 VSS ;

assign n4 = test_so ;

SDFFARX1 \current_state_reg[0] ( .D ( n18 ) , .SI ( test_si ) , 
    .SE ( test_se ) , .CLK ( clk ) , .RSTB ( n7 ) , .Q ( current_state[0] ) , 
    .QN ( n22 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \current_state_reg[2] ( .D ( n16 ) , .SI ( n21 ) , .SE ( test_se ) , 
    .CLK ( clk ) , .RSTB ( n6 ) , .Q ( current_state[2] ) , .QN ( test_so ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \current_state_reg[1] ( .D ( n17 ) , .SI ( n22 ) , .SE ( test_se ) , 
    .CLK ( clk ) , .RSTB ( n6 ) , .Q ( current_state[1] ) , .QN ( n21 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO21X1 U15 ( .IN1 ( current_state[2] ) , .IN2 ( n8 ) , .IN3 ( Done ) , 
    .Q ( rx_valid ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4X0 U16 ( .IN1 ( enable_read_data ) , .IN2 ( n11 ) , .IN3 ( test_so ) , 
    .IN4 ( n9 ) , .QN ( n10 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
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
OAI21X1 U9 ( .IN1 ( Done ) , .IN2 ( test_so ) , .IN3 ( n10 ) , .QN ( n5 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U10 ( .IN1 ( Done ) , .IN2 ( current_state[2] ) , .QN ( n12 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U11 ( .IN1 ( enable_hold_address ) , .IN2 ( n11 ) , .QN ( n13 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U12 ( .INP ( enable_write_data ) , .ZN ( n19 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0 U13 ( .INP ( enable_hold_address ) , .ZN ( n9 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
DELLN1X2 U14 ( .INP ( rst_n ) , .Z ( n6 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U21 ( .INP ( rst_n ) , .Z ( n7 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module DEserializer_test_1 ( clk , rst_n , MOSI , SS_n , enable_Idle , 
    enable_hold_address , enable_write_data , enable_read_address , 
    enable_read_data , Done , data_out , SI , test_si4 , test_si3 , test_si2 , 
    test_si1 , test_so4 , test_so3 , test_so2 , test_so1 , test_se , VDD , 
    VSS ) ;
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

wire n25 ;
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
wire n1 ;
wire n2 ;
wire n24 ;
wire n26 ;
wire n27 ;
wire n28 ;
wire n29 ;
wire n31 ;
wire n33 ;
wire n72 ;
wire n73 ;
wire n74 ;
wire n75 ;
wire n76 ;
wire n77 ;
wire n78 ;
wire n79 ;
wire n80 ;
wire n81 ;
wire n82 ;
wire n83 ;
wire n84 ;
wire n85 ;
wire n86 ;
wire n87 ;
wire n88 ;
wire n89 ;
wire n93 ;
wire n94 ;
wire n95 ;
wire n97 ;
wire n98 ;
wire n99 ;
wire n100 ;
wire n101 ;
wire n102 ;
wire n103 ;
wire n104 ;
wire n105 ;
wire n110 ;
wire n111 ;
wire n112 ;
wire n113 ;
wire n114 ;
wire n115 ;
wire n116 ;
wire n117 ;
wire n118 ;
wire [3:0] counter ;
supply1 VDD ;
supply0 VSS ;
wire SYNOPSYS_UNCONNECTED_1 ;
wire SYNOPSYS_UNCONNECTED_2 ;
wire SYNOPSYS_UNCONNECTED_3 ;
wire SYNOPSYS_UNCONNECTED_4 ;
wire SYNOPSYS_UNCONNECTED_5 ;

assign n25 = test_so1 ;

SDFFARX1 \counter_reg[0] ( .D ( n71 ) , .SI ( n105 ) , .SE ( n113 ) , 
    .CLK ( clk ) , .RSTB ( n78 ) , .Q ( counter[0] ) , .QN ( n104 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[3] ( .D ( n70 ) , .SI ( n30 ) , .SE ( n115 ) , 
    .CLK ( clk ) , .RSTB ( n77 ) , .Q ( counter[3] ) , .QN ( test_so1 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[0] ( .D ( n66 ) , .SI ( test_si2 ) , .SE ( n113 ) , 
    .CLK ( clk ) , .RSTB ( n77 ) , .Q ( data_out[0] ) , .QN ( n23 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[1] ( .D ( n61 ) , .SI ( n23 ) , .SE ( n113 ) , 
    .CLK ( clk ) , .RSTB ( n76 ) , .Q ( data_out[1] ) , .QN ( n103 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[2] ( .D ( n60 ) , .SI ( n103 ) , .SE ( n112 ) , 
    .CLK ( clk ) , .RSTB ( n76 ) , .Q ( data_out[2] ) , .QN ( n102 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[3] ( .D ( n59 ) , .SI ( n102 ) , .SE ( n116 ) , 
    .CLK ( clk ) , .RSTB ( n75 ) , .Q ( data_out[3] ) , .QN ( n101 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[4] ( .D ( n58 ) , .SI ( n101 ) , .SE ( n112 ) , 
    .CLK ( clk ) , .RSTB ( n75 ) , .Q ( data_out[4] ) , .QN ( n100 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[5] ( .D ( n57 ) , .SI ( n100 ) , .SE ( n112 ) , 
    .CLK ( clk ) , .RSTB ( n74 ) , .Q ( data_out[5] ) , .QN ( n99 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[6] ( .D ( n56 ) , .SI ( n99 ) , .SE ( n115 ) , 
    .CLK ( clk ) , .RSTB ( n74 ) , .Q ( data_out[6] ) , .QN ( n98 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[7] ( .D ( n55 ) , .SI ( n98 ) , .SE ( n117 ) , 
    .CLK ( clk ) , .RSTB ( n73 ) , .Q ( data_out[7] ) , .QN ( n97 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[8] ( .D ( n54 ) , .SI ( n97 ) , .SE ( n115 ) , 
    .CLK ( clk ) , .RSTB ( n73 ) , .Q ( data_out[8] ) , 
    .QN ( SYNOPSYS_UNCONNECTED_1 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \data_out_reg[9] ( .D ( n53 ) , .SI ( test_si4 ) , .SE ( n114 ) , 
    .CLK ( clk ) , .RSTB ( n72 ) , .Q ( data_out[9] ) , 
    .QN ( SYNOPSYS_UNCONNECTED_2 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[2] ( .D ( n68 ) , .SI ( n32 ) , .SE ( n116 ) , 
    .CLK ( clk ) , .RSTB ( n72 ) , .Q ( counter[2] ) , .QN ( n30 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 Done_reg ( .D ( n67 ) , .SI ( test_si1 ) , .SE ( n117 ) , 
    .CLK ( clk ) , .RSTB ( n33 ) , .Q ( Done ) , .QN ( n105 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
SDFFARX1 \counter_reg[1] ( .D ( n69 ) , .SI ( n104 ) , .SE ( n118 ) , 
    .CLK ( clk ) , .RSTB ( n33 ) , .Q ( counter[1] ) , .QN ( n32 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_read_address_reg ( .D ( n63 ) , .SI ( n95 ) , .SE ( n118 ) , 
    .CLK ( clk ) , .RSTB ( n31 ) , .Q ( enable_read_address ) , .QN ( n94 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_hold_address_reg ( .D ( n65 ) , .SI ( enable_Idle ) , 
    .SE ( n117 ) , .CLK ( clk ) , .RSTB ( n31 ) , .Q ( enable_hold_address ) , 
    .QN ( n95 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_read_data_reg ( .D ( n62 ) , .SI ( n94 ) , .SE ( n118 ) , 
    .CLK ( clk ) , .RSTB ( n29 ) , .Q ( enable_read_data ) , .QN ( n93 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFARX1 enable_write_data_reg ( .D ( n64 ) , .SI ( n93 ) , .SE ( n116 ) , 
    .CLK ( clk ) , .RSTB ( n29 ) , .Q ( enable_write_data ) , 
    .QN ( test_so3 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U54 ( .IN1 ( enable_read_address ) , .IN2 ( n35 ) , .IN3 ( n37 ) , 
    .IN4 ( n38 ) , .Q ( n63 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U55 ( .IN1 ( enable_write_data ) , .IN2 ( n35 ) , .IN3 ( n39 ) , 
    .IN4 ( MOSI ) , .Q ( n64 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U56 ( .IN1 ( enable_hold_address ) , .IN2 ( n35 ) , .IN3 ( n40 ) , 
    .IN4 ( n38 ) , .Q ( n65 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND2X1 U57 ( .IN1 ( n87 ) , .IN2 ( n41 ) , .Q ( n35 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NAND4X0 U58 ( .IN1 ( counter[0] ) , .IN2 ( n32 ) , .IN3 ( n30 ) , 
    .IN4 ( test_so1 ) , .QN ( n41 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U60 ( .IN1 ( Done ) , .IN2 ( n85 ) , .IN3 ( n43 ) , .IN4 ( n87 ) , 
    .Q ( n67 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21X1 U61 ( .IN1 ( n44 ) , .IN2 ( n30 ) , .IN3 ( n45 ) , .QN ( n68 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4X0 U62 ( .IN1 ( n46 ) , .IN2 ( n82 ) , .IN3 ( n47 ) , .IN4 ( n30 ) , 
    .QN ( n45 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OAI21X1 U63 ( .IN1 ( n48 ) , .IN2 ( n32 ) , .IN3 ( n49 ) , .QN ( n69 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND4X0 U64 ( .IN1 ( n46 ) , .IN2 ( n24 ) , .IN3 ( n47 ) , .IN4 ( n32 ) , 
    .QN ( n49 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U65 ( .IN1 ( counter[3] ) , .IN2 ( n81 ) , .IN3 ( n50 ) , 
    .IN4 ( counter[2] ) , .Q ( n70 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U66 ( .IN1 ( n85 ) , .IN2 ( n24 ) , .IN3 ( n52 ) , .IN4 ( n46 ) , 
    .Q ( n71 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
SDFFASX1 enable_Idle_reg ( .D ( n1 ) , .SI ( test_si3 ) , .SE ( n114 ) , 
    .CLK ( clk ) , .SETB ( n78 ) , .Q ( enable_Idle ) , 
    .QN ( SYNOPSYS_UNCONNECTED_3 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AND4X1 U23 ( .IN1 ( counter[0] ) , .IN2 ( counter[3] ) , .IN3 ( n32 ) , 
    .IN4 ( n30 ) , .Q ( n43 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U24 ( .IN1 ( data_out[8] ) , .IN2 ( n27 ) , .IN3 ( data_out[9] ) , 
    .IN4 ( n2 ) , .Q ( n53 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U25 ( .IN1 ( data_out[7] ) , .IN2 ( n28 ) , .IN3 ( data_out[8] ) , 
    .IN4 ( n2 ) , .Q ( n54 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U26 ( .IN1 ( data_out[6] ) , .IN2 ( n27 ) , .IN3 ( data_out[7] ) , 
    .IN4 ( n2 ) , .Q ( n55 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U27 ( .IN1 ( data_out[5] ) , .IN2 ( n28 ) , .IN3 ( data_out[6] ) , 
    .IN4 ( n2 ) , .Q ( n56 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U28 ( .IN1 ( data_out[4] ) , .IN2 ( n27 ) , .IN3 ( data_out[5] ) , 
    .IN4 ( n2 ) , .Q ( n57 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U29 ( .IN1 ( data_out[3] ) , .IN2 ( n28 ) , .IN3 ( data_out[4] ) , 
    .IN4 ( n86 ) , .Q ( n58 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U30 ( .IN1 ( data_out[2] ) , .IN2 ( n27 ) , .IN3 ( data_out[3] ) , 
    .IN4 ( n86 ) , .Q ( n59 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U31 ( .IN1 ( data_out[1] ) , .IN2 ( n28 ) , .IN3 ( data_out[2] ) , 
    .IN4 ( n86 ) , .Q ( n60 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U32 ( .IN1 ( data_out[0] ) , .IN2 ( n27 ) , .IN3 ( data_out[1] ) , 
    .IN4 ( n86 ) , .Q ( n61 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 U33 ( .INP ( SS_n ) , .Z ( n1 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X2 U34 ( .IN1 ( enable_read_data ) , .IN2 ( n35 ) , .IN3 ( n36 ) , 
    .IN4 ( MOSI ) , .Q ( n62 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
AO22X1 U35 ( .IN1 ( MOSI ) , .IN2 ( n28 ) , .IN3 ( data_out[0] ) , 
    .IN4 ( n86 ) , .Q ( n66 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U36 ( .INP ( n26 ) , .ZN ( n2 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 U37 ( .INP ( counter[0] ) , .Z ( n24 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 U38 ( .INP ( n34 ) , .Z ( n26 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4 U39 ( .INP ( n34 ) , .Z ( n27 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 U40 ( .INP ( n34 ) , .Z ( n28 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U41 ( .INP ( n47 ) , .ZN ( n85 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA21X1 U42 ( .IN1 ( n84 ) , .IN2 ( n82 ) , .IN3 ( n47 ) , .Q ( n44 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U43 ( .INP ( n80 ) , .Z ( n29 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U44 ( .INP ( n80 ) , .Z ( n31 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U45 ( .INP ( n80 ) , .Z ( n33 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4 U46 ( .INP ( n80 ) , .Z ( n72 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 U47 ( .INP ( n80 ) , .Z ( n73 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U48 ( .INP ( n79 ) , .Z ( n74 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U49 ( .INP ( n79 ) , .Z ( n75 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U50 ( .INP ( n79 ) , .Z ( n76 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX4 U51 ( .INP ( n79 ) , .Z ( n77 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NBUFFX2 U52 ( .INP ( n79 ) , .Z ( n78 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U53 ( .INP ( n38 ) , .ZN ( n83 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U59 ( .INP ( n46 ) , .ZN ( n84 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X1 U67 ( .IN1 ( n42 ) , .IN2 ( n87 ) , .QN ( n47 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0 U68 ( .INP ( n26 ) , .ZN ( n86 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U69 ( .INP ( n51 ) , .ZN ( n82 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U70 ( .IN1 ( n43 ) , .IN2 ( n1 ) , .QN ( n46 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2X0 U71 ( .IN1 ( n35 ) , .IN2 ( n1 ) , .QN ( n38 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
INVX0 U72 ( .INP ( SS_n ) , .ZN ( n87 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U73 ( .IN1 ( n23 ) , .IN2 ( n83 ) , .QN ( n36 ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
NOR2X0 U74 ( .IN1 ( data_out[0] ) , .IN2 ( n83 ) , .QN ( n39 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NOR2X0 U75 ( .IN1 ( n24 ) , .IN2 ( n85 ) , .QN ( n52 ) , .VDD ( VDD ) , 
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
OA21X1 U81 ( .IN1 ( n24 ) , .IN2 ( n84 ) , .IN3 ( n47 ) , .Q ( n48 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
NAND2X0 U82 ( .IN1 ( counter[1] ) , .IN2 ( counter[0] ) , .QN ( n51 ) , 
    .VDD ( VDD ) , .VSS ( VSS ) ) ;
OA21X1 U83 ( .IN1 ( counter[1] ) , .IN2 ( counter[2] ) , .IN3 ( counter[3] ) , 
    .Q ( n42 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U84 ( .INP ( rst_n ) , .Z ( n79 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN1X2 U85 ( .INP ( rst_n ) , .Z ( n80 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
LATCHX1 LOCKUP ( .CLK ( n89 ) , .D ( data_out[8] ) , .Q ( test_so2 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_4 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
LATCHX1 LOCKUP1 ( .CLK ( n88 ) , .D ( data_out[9] ) , .Q ( test_so4 ) , 
    .QN ( SYNOPSYS_UNCONNECTED_5 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U86 ( .INP ( clk ) , .ZN ( n88 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U87 ( .INP ( clk ) , .ZN ( n89 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
DELLN2X2 U88 ( .INP ( test_se ) , .Z ( n114 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U89 ( .INP ( n114 ) , .ZN ( n110 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U90 ( .INP ( n114 ) , .ZN ( n111 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U91 ( .INP ( n111 ) , .ZN ( n112 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U92 ( .INP ( n110 ) , .ZN ( n113 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U93 ( .INP ( n111 ) , .ZN ( n115 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U94 ( .INP ( n110 ) , .ZN ( n116 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U95 ( .INP ( n110 ) , .ZN ( n117 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U96 ( .INP ( n111 ) , .ZN ( n118 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


module spi_slave_wrapper_test_1 ( clk , rst_n , MOSI , SS_n , rx_valid , 
    data_out , test_si3 , test_si2 , test_si1 , test_so3 , test_so2 , 
    test_so1 , test_se , VDD , VSS ) ;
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

wire enable_Idle ;
wire enable_hold_address ;
wire enable_write_data ;
wire enable_read_address ;
wire enable_read_data ;
wire Done ;
wire n3 ;
wire n4 ;
supply1 VDD ;
supply0 VSS ;

DEserializer_test_1 deserializer_inst ( .clk ( clk ) , .rst_n ( rst_n ) , 
    .MOSI ( MOSI ) , .SS_n ( SS_n ) , .enable_Idle ( enable_Idle ) , 
    .enable_hold_address ( enable_hold_address ) , 
    .enable_write_data ( enable_write_data ) , 
    .enable_read_address ( enable_read_address ) , 
    .enable_read_data ( enable_read_data ) , .Done ( Done ) , 
    .data_out ( data_out ) , .SI ( VSS ) , .test_si4 ( n3 ) , 
    .test_si3 ( test_si3 ) , .test_si2 ( test_si2 ) , .test_si1 ( test_si1 ) , 
    .test_so4 ( test_so3 ) , .test_so3 ( n4 ) , .test_so2 ( test_so2 ) , 
    .test_so1 ( test_so1 ) , .test_se ( test_se ) , .VDD ( VDD ) , 
    .VSS ( VSS ) ) ;
slave_ram_test_1 slave_ram_inst ( .clk ( clk ) , .rst_n ( rst_n ) , 
    .enable_Idle ( enable_Idle ) , 
    .enable_hold_address ( enable_hold_address ) , 
    .enable_write_data ( enable_write_data ) , 
    .enable_read_address ( enable_read_address ) , 
    .enable_read_data ( enable_read_data ) , .Done ( Done ) , 
    .rx_valid ( rx_valid ) , .test_si ( n4 ) , .test_so ( n3 ) , 
    .test_se ( test_se ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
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

MUX21X1 U1 ( .IN1 ( IN_0 ) , .IN2 ( IN_1 ) , .S ( SEL ) , .Q ( OUT ) , 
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
wire n9 ;
wire n10 ;
wire n14 ;
wire n15 ;
wire n16 ;
wire n17 ;
supply1 VDD ;
supply0 VSS ;

MUX21X1 U1 ( .IN1 ( n12 ) , .IN2 ( n2 ) , .S ( n15 ) , 
    .Q ( deserialized_data[9] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
MUX21X1 U2 ( .IN1 ( n13 ) , .IN2 ( n5 ) , .S ( n15 ) , 
    .Q ( deserialized_data[8] ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U3 ( .INP ( SE ) , .ZN ( n14 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U4 ( .INP ( n14 ) , .ZN ( n15 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U5 ( .INP ( n14 ) , .ZN ( n16 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
INVX0 U6 ( .INP ( n14 ) , .ZN ( n17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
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
    .test_si3 ( test_si3 ) , .test_si2 ( test_si2 ) , .test_si1 ( n10 ) , 
    .test_so3 ( n2 ) , .test_so2 ( n5 ) , .test_so1 ( n9 ) , 
    .test_se ( n16 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
serializer_test_1 serializer_inst ( .clk ( CLK_MUX ) , .rst_n ( RST_MUX ) , 
    .data_out ( data_out ) , .tx_valid ( tx_valid ) , .MISO ( MISO ) , 
    .test_si2 ( n9 ) , .test_si1 ( SI ) , .test_so2 ( SO ) , 
    .test_so1 ( n10 ) , .test_se ( n17 ) , .VDD ( VDD ) , .VSS ( VSS ) ) ;
endmodule


