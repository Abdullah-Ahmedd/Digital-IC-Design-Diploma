/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Wed Oct  1 06:03:00 2025
/////////////////////////////////////////////////////////////


module mux2X1_0 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X6M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_6 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_5 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_4 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_3 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_2 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module mux2X1_1 ( IN_0, IN_1, SEL, OUT );
  input IN_0, IN_1, SEL;
  output OUT;
  wire   N0;
  assign N0 = SEL;

  MX2X2M U1 ( .A(IN_0), .B(IN_1), .S0(N0), .Y(OUT) );
endmodule


module RST_SYNC_00000002_test_0 ( RST, CLK, SYNC_RST, test_si, test_so, 
        test_se );
  input RST, CLK, test_si, test_se;
  output SYNC_RST, test_so;

  wire   [1:0] sync_reg;
  assign test_so = sync_reg[1];

  SDFFRQX2M SYNC_RST_reg ( .D(sync_reg[0]), .SI(test_si), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(SYNC_RST) );
  SDFFRQX2M \sync_reg_reg[1]  ( .D(1'b1), .SI(sync_reg[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_reg[1]) );
  SDFFRQX1M \sync_reg_reg[0]  ( .D(sync_reg[1]), .SI(SYNC_RST), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_reg[0]) );
endmodule


module RST_SYNC_00000002_test_1 ( RST, CLK, SYNC_RST, test_si, test_so, 
        test_se );
  input RST, CLK, test_si, test_se;
  output SYNC_RST, test_so;

  wire   [1:0] sync_reg;
  assign test_so = sync_reg[1];

  SDFFRQX2M SYNC_RST_reg ( .D(sync_reg[0]), .SI(test_si), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(SYNC_RST) );
  SDFFRQX2M \sync_reg_reg[1]  ( .D(1'b1), .SI(sync_reg[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(sync_reg[1]) );
  SDFFRQX1M \sync_reg_reg[0]  ( .D(sync_reg[1]), .SI(SYNC_RST), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(sync_reg[0]) );
endmodule


module ClkDiv_0_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module ClkDiv_test_0 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, o_div_clk, 
        test_si, test_so, test_se );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N2, div_clk, odd_edge_tog, N16, N17, N18, N19, N20, N21, N22, N23,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n1, n2, n3, n4, n5,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n37, n38, n39,
         n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53,
         n54, n55, n56, n57, n58, n59, n60, n61, n62;
  wire   [7:0] count;
  wire   [6:0] Counter_half;
  assign test_so = odd_edge_tog;

  SDFFRQX2M div_clk_reg ( .D(n28), .SI(count[7]), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(div_clk) );
  SDFFSQX2M odd_edge_tog_reg ( .D(n27), .SI(div_clk), .SE(test_se), .CK(
        i_ref_clk), .SN(i_rst_n), .Q(odd_edge_tog) );
  SDFFRQX2M \count_reg[7]  ( .D(n29), .SI(n24), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[7]) );
  SDFFRQX2M \count_reg[0]  ( .D(n36), .SI(test_si), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(count[0]) );
  SDFFRQX2M \count_reg[6]  ( .D(n30), .SI(n23), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[6]) );
  SDFFRQX2M \count_reg[5]  ( .D(n31), .SI(count[4]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(count[5]) );
  SDFFRQX2M \count_reg[4]  ( .D(n32), .SI(count[3]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(count[4]) );
  SDFFRQX2M \count_reg[3]  ( .D(n33), .SI(n20), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[3]) );
  SDFFRQX2M \count_reg[2]  ( .D(n34), .SI(n19), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[2]) );
  SDFFRQX2M \count_reg[1]  ( .D(n35), .SI(n17), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[1]) );
  OR2X2M U5 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n1) );
  NOR2BX2M U6 ( .AN(i_clk_en), .B(n61), .Y(N2) );
  INVX2M U11 ( .A(i_div_ratio[5]), .Y(n16) );
  MX2X2M U16 ( .A(i_ref_clk), .B(div_clk), .S0(N2), .Y(o_div_clk) );
  CLKINVX1M U17 ( .A(i_div_ratio[1]), .Y(Counter_half[0]) );
  OAI2BB1X1M U18 ( .A0N(i_div_ratio[1]), .A1N(i_div_ratio[2]), .B0(n1), .Y(
        Counter_half[1]) );
  OR2X1M U19 ( .A(n1), .B(i_div_ratio[3]), .Y(n2) );
  OAI2BB1X1M U20 ( .A0N(n1), .A1N(i_div_ratio[3]), .B0(n2), .Y(Counter_half[2]) );
  NOR2X1M U21 ( .A(n2), .B(i_div_ratio[4]), .Y(n3) );
  AO21XLM U22 ( .A0(n2), .A1(i_div_ratio[4]), .B0(n3), .Y(Counter_half[3]) );
  CLKNAND2X2M U23 ( .A(n3), .B(n16), .Y(n4) );
  OAI21X1M U24 ( .A0(n3), .A1(n16), .B0(n4), .Y(Counter_half[4]) );
  XNOR2X1M U25 ( .A(i_div_ratio[6]), .B(n4), .Y(Counter_half[5]) );
  NOR2X1M U26 ( .A(i_div_ratio[6]), .B(n4), .Y(n5) );
  CLKXOR2X2M U27 ( .A(i_div_ratio[7]), .B(n5), .Y(Counter_half[6]) );
  OAI2BB2X1M U28 ( .B0(N2), .B1(n17), .A0N(N16), .A1N(n18), .Y(n36) );
  OAI2BB2X1M U29 ( .B0(N2), .B1(n19), .A0N(N17), .A1N(n18), .Y(n35) );
  OAI2BB2X1M U30 ( .B0(N2), .B1(n20), .A0N(N18), .A1N(n18), .Y(n34) );
  OAI2BB2X1M U31 ( .B0(N2), .B1(n21), .A0N(N19), .A1N(n18), .Y(n33) );
  OAI2BB2X1M U32 ( .B0(N2), .B1(n22), .A0N(N20), .A1N(n18), .Y(n32) );
  OAI2BB2X1M U33 ( .B0(N2), .B1(n23), .A0N(N21), .A1N(n18), .Y(n31) );
  OAI2BB2X1M U34 ( .B0(N2), .B1(n24), .A0N(N22), .A1N(n18), .Y(n30) );
  OAI2BB2X1M U35 ( .B0(N2), .B1(n25), .A0N(N23), .A1N(n18), .Y(n29) );
  AND3X1M U36 ( .A(n26), .B(n37), .C(N2), .Y(n18) );
  CLKXOR2X2M U37 ( .A(div_clk), .B(n38), .Y(n28) );
  AOI21BX1M U38 ( .A0(n37), .A1(n26), .B0N(N2), .Y(n38) );
  NAND3BX1M U39 ( .AN(i_div_ratio[0]), .B(n39), .C(n40), .Y(n26) );
  XNOR2X1M U40 ( .A(odd_edge_tog), .B(n41), .Y(n27) );
  NAND2BX1M U41 ( .AN(n37), .B(N2), .Y(n41) );
  CLKNAND2X2M U42 ( .A(n42), .B(i_div_ratio[0]), .Y(n37) );
  MXI2X1M U43 ( .A(n43), .B(n44), .S0(odd_edge_tog), .Y(n42) );
  CLKNAND2X2M U44 ( .A(n40), .B(n39), .Y(n44) );
  AND4X1M U45 ( .A(n45), .B(n46), .C(n47), .D(n48), .Y(n39) );
  CLKXOR2X2M U46 ( .A(n21), .B(Counter_half[3]), .Y(n48) );
  CLKINVX1M U47 ( .A(count[3]), .Y(n21) );
  CLKXOR2X2M U48 ( .A(n22), .B(Counter_half[4]), .Y(n47) );
  CLKINVX1M U49 ( .A(count[4]), .Y(n22) );
  CLKXOR2X2M U50 ( .A(n23), .B(Counter_half[5]), .Y(n46) );
  CLKINVX1M U51 ( .A(count[5]), .Y(n23) );
  CLKXOR2X2M U52 ( .A(n24), .B(Counter_half[6]), .Y(n45) );
  CLKINVX1M U53 ( .A(count[6]), .Y(n24) );
  AND4X1M U54 ( .A(n49), .B(n50), .C(n51), .D(n25), .Y(n40) );
  CLKINVX1M U55 ( .A(count[7]), .Y(n25) );
  CLKXOR2X2M U56 ( .A(n17), .B(Counter_half[0]), .Y(n51) );
  CLKINVX1M U57 ( .A(count[0]), .Y(n17) );
  CLKXOR2X2M U58 ( .A(n19), .B(Counter_half[1]), .Y(n50) );
  CLKINVX1M U59 ( .A(count[1]), .Y(n19) );
  CLKXOR2X2M U60 ( .A(n20), .B(Counter_half[2]), .Y(n49) );
  CLKINVX1M U61 ( .A(count[2]), .Y(n20) );
  CLKNAND2X2M U62 ( .A(n52), .B(n53), .Y(n43) );
  NOR4X1M U63 ( .A(count[7]), .B(n54), .C(n55), .D(n56), .Y(n53) );
  CLKXOR2X2M U64 ( .A(i_div_ratio[3]), .B(count[2]), .Y(n56) );
  CLKXOR2X2M U65 ( .A(i_div_ratio[2]), .B(count[1]), .Y(n55) );
  CLKXOR2X2M U66 ( .A(i_div_ratio[1]), .B(count[0]), .Y(n54) );
  NOR4X1M U67 ( .A(n57), .B(n58), .C(n59), .D(n60), .Y(n52) );
  CLKXOR2X2M U68 ( .A(i_div_ratio[7]), .B(count[6]), .Y(n60) );
  CLKXOR2X2M U69 ( .A(i_div_ratio[6]), .B(count[5]), .Y(n59) );
  CLKXOR2X2M U70 ( .A(i_div_ratio[5]), .B(count[4]), .Y(n58) );
  CLKXOR2X2M U71 ( .A(i_div_ratio[4]), .B(count[3]), .Y(n57) );
  NOR4BX1M U72 ( .AN(n62), .B(i_div_ratio[2]), .C(i_div_ratio[3]), .D(
        i_div_ratio[1]), .Y(n61) );
  NOR4X1M U73 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n62) );
  ClkDiv_0_DW01_inc_0 add_48 ( .A(count), .SUM({N23, N22, N21, N20, N19, N18, 
        N17, N16}) );
endmodule


module ClkDiv_1_DW01_inc_0 ( A, SUM );
  input [7:0] A;
  output [7:0] SUM;

  wire   [7:2] carry;

  ADDHX1M U1_1_6 ( .A(A[6]), .B(carry[6]), .CO(carry[7]), .S(SUM[6]) );
  ADDHX1M U1_1_5 ( .A(A[5]), .B(carry[5]), .CO(carry[6]), .S(SUM[5]) );
  ADDHX1M U1_1_4 ( .A(A[4]), .B(carry[4]), .CO(carry[5]), .S(SUM[4]) );
  ADDHX1M U1_1_3 ( .A(A[3]), .B(carry[3]), .CO(carry[4]), .S(SUM[3]) );
  ADDHX1M U1_1_2 ( .A(A[2]), .B(carry[2]), .CO(carry[3]), .S(SUM[2]) );
  ADDHX1M U1_1_1 ( .A(A[1]), .B(A[0]), .CO(carry[2]), .S(SUM[1]) );
  CLKXOR2X2M U1 ( .A(carry[7]), .B(A[7]), .Y(SUM[7]) );
  CLKINVX1M U2 ( .A(A[0]), .Y(SUM[0]) );
endmodule


module ClkDiv_test_1 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, o_div_clk, 
        test_si, test_so, test_se );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en, test_si, test_se;
  output o_div_clk, test_so;
  wire   N2, div_clk, odd_edge_tog, N16, N17, N18, N19, N20, N21, N22, N23, n2,
         n3, n4, n5, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64,
         n65, n66, n67, n68, n69, n70, n71, n72, n73;
  wire   [7:0] count;
  wire   [6:0] Counter_half;
  assign test_so = odd_edge_tog;

  SDFFRQX2M div_clk_reg ( .D(n72), .SI(count[7]), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(div_clk) );
  SDFFRQX2M \count_reg[7]  ( .D(n71), .SI(n25), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[7]) );
  SDFFRQX2M \count_reg[0]  ( .D(n64), .SI(test_si), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(count[0]) );
  SDFFRQX2M \count_reg[6]  ( .D(n70), .SI(n24), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[6]) );
  SDFFRQX2M \count_reg[5]  ( .D(n69), .SI(count[4]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(count[5]) );
  SDFFRQX2M \count_reg[4]  ( .D(n68), .SI(count[3]), .SE(test_se), .CK(
        i_ref_clk), .RN(i_rst_n), .Q(count[4]) );
  SDFFRQX2M \count_reg[3]  ( .D(n67), .SI(n21), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[3]) );
  SDFFRQX2M \count_reg[2]  ( .D(n66), .SI(n20), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[2]) );
  SDFFRQX2M \count_reg[1]  ( .D(n65), .SI(n18), .SE(test_se), .CK(i_ref_clk), 
        .RN(i_rst_n), .Q(count[1]) );
  SDFFSQX1M odd_edge_tog_reg ( .D(n73), .SI(div_clk), .SE(test_se), .CK(
        i_ref_clk), .SN(i_rst_n), .Q(odd_edge_tog) );
  OR2X2M U6 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n2) );
  INVX2M U11 ( .A(i_div_ratio[5]), .Y(n17) );
  NOR2BX2M U16 ( .AN(i_clk_en), .B(n62), .Y(N2) );
  MX2X2M U17 ( .A(i_ref_clk), .B(div_clk), .S0(N2), .Y(o_div_clk) );
  CLKINVX1M U18 ( .A(i_div_ratio[1]), .Y(Counter_half[0]) );
  OAI2BB1X1M U19 ( .A0N(i_div_ratio[1]), .A1N(i_div_ratio[2]), .B0(n2), .Y(
        Counter_half[1]) );
  OR2X1M U20 ( .A(n2), .B(i_div_ratio[3]), .Y(n3) );
  OAI2BB1X1M U21 ( .A0N(n2), .A1N(i_div_ratio[3]), .B0(n3), .Y(Counter_half[2]) );
  NOR2X1M U22 ( .A(n3), .B(i_div_ratio[4]), .Y(n4) );
  AO21XLM U23 ( .A0(n3), .A1(i_div_ratio[4]), .B0(n4), .Y(Counter_half[3]) );
  CLKNAND2X2M U24 ( .A(n4), .B(n17), .Y(n5) );
  OAI21X1M U25 ( .A0(n4), .A1(n17), .B0(n5), .Y(Counter_half[4]) );
  XNOR2X1M U26 ( .A(i_div_ratio[6]), .B(n5), .Y(Counter_half[5]) );
  NOR2X1M U27 ( .A(i_div_ratio[6]), .B(n5), .Y(n16) );
  CLKXOR2X2M U28 ( .A(i_div_ratio[7]), .B(n16), .Y(Counter_half[6]) );
  OAI2BB2X1M U29 ( .B0(N2), .B1(n18), .A0N(N16), .A1N(n19), .Y(n64) );
  OAI2BB2X1M U30 ( .B0(N2), .B1(n20), .A0N(N17), .A1N(n19), .Y(n65) );
  OAI2BB2X1M U31 ( .B0(N2), .B1(n21), .A0N(N18), .A1N(n19), .Y(n66) );
  OAI2BB2X1M U32 ( .B0(N2), .B1(n22), .A0N(N19), .A1N(n19), .Y(n67) );
  OAI2BB2X1M U33 ( .B0(N2), .B1(n23), .A0N(N20), .A1N(n19), .Y(n68) );
  OAI2BB2X1M U34 ( .B0(N2), .B1(n24), .A0N(N21), .A1N(n19), .Y(n69) );
  OAI2BB2X1M U35 ( .B0(N2), .B1(n25), .A0N(N22), .A1N(n19), .Y(n70) );
  OAI2BB2X1M U36 ( .B0(N2), .B1(n26), .A0N(N23), .A1N(n19), .Y(n71) );
  AND3X1M U37 ( .A(n37), .B(n38), .C(N2), .Y(n19) );
  CLKXOR2X2M U38 ( .A(div_clk), .B(n39), .Y(n72) );
  AOI21BX1M U39 ( .A0(n38), .A1(n37), .B0N(N2), .Y(n39) );
  NAND3BX1M U40 ( .AN(i_div_ratio[0]), .B(n40), .C(n41), .Y(n37) );
  XNOR2X1M U41 ( .A(odd_edge_tog), .B(n42), .Y(n73) );
  NAND2BX1M U42 ( .AN(n38), .B(N2), .Y(n42) );
  CLKNAND2X2M U43 ( .A(n43), .B(i_div_ratio[0]), .Y(n38) );
  MXI2X1M U44 ( .A(n44), .B(n45), .S0(odd_edge_tog), .Y(n43) );
  CLKNAND2X2M U45 ( .A(n41), .B(n40), .Y(n45) );
  AND4X1M U46 ( .A(n46), .B(n47), .C(n48), .D(n49), .Y(n40) );
  CLKXOR2X2M U47 ( .A(n22), .B(Counter_half[3]), .Y(n49) );
  CLKINVX1M U48 ( .A(count[3]), .Y(n22) );
  CLKXOR2X2M U49 ( .A(n23), .B(Counter_half[4]), .Y(n48) );
  CLKINVX1M U50 ( .A(count[4]), .Y(n23) );
  CLKXOR2X2M U51 ( .A(n24), .B(Counter_half[5]), .Y(n47) );
  CLKINVX1M U52 ( .A(count[5]), .Y(n24) );
  CLKXOR2X2M U53 ( .A(n25), .B(Counter_half[6]), .Y(n46) );
  CLKINVX1M U54 ( .A(count[6]), .Y(n25) );
  AND4X1M U55 ( .A(n50), .B(n51), .C(n52), .D(n26), .Y(n41) );
  CLKINVX1M U56 ( .A(count[7]), .Y(n26) );
  CLKXOR2X2M U57 ( .A(n18), .B(Counter_half[0]), .Y(n52) );
  CLKINVX1M U58 ( .A(count[0]), .Y(n18) );
  CLKXOR2X2M U59 ( .A(n20), .B(Counter_half[1]), .Y(n51) );
  CLKINVX1M U60 ( .A(count[1]), .Y(n20) );
  CLKXOR2X2M U61 ( .A(n21), .B(Counter_half[2]), .Y(n50) );
  CLKINVX1M U62 ( .A(count[2]), .Y(n21) );
  CLKNAND2X2M U63 ( .A(n53), .B(n54), .Y(n44) );
  NOR4X1M U64 ( .A(count[7]), .B(n55), .C(n56), .D(n57), .Y(n54) );
  CLKXOR2X2M U65 ( .A(i_div_ratio[3]), .B(count[2]), .Y(n57) );
  CLKXOR2X2M U66 ( .A(i_div_ratio[2]), .B(count[1]), .Y(n56) );
  CLKXOR2X2M U67 ( .A(i_div_ratio[1]), .B(count[0]), .Y(n55) );
  NOR4X1M U68 ( .A(n58), .B(n59), .C(n60), .D(n61), .Y(n53) );
  CLKXOR2X2M U69 ( .A(i_div_ratio[7]), .B(count[6]), .Y(n61) );
  CLKXOR2X2M U70 ( .A(i_div_ratio[6]), .B(count[5]), .Y(n60) );
  CLKXOR2X2M U71 ( .A(i_div_ratio[5]), .B(count[4]), .Y(n59) );
  CLKXOR2X2M U72 ( .A(i_div_ratio[4]), .B(count[3]), .Y(n58) );
  NOR4BX1M U73 ( .AN(n63), .B(i_div_ratio[2]), .C(i_div_ratio[3]), .D(
        i_div_ratio[1]), .Y(n62) );
  NOR4X1M U74 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n63) );
  ClkDiv_1_DW01_inc_0 add_48 ( .A(count), .SUM({N23, N22, N21, N20, N19, N18, 
        N17, N16}) );
endmodule


module SYS_CTRL_00000008_00000004_test_1 ( ALU_OUT, OUT_VALID, RX_p_data, 
        RX_d_valid, Rd_data, RdData_valid, FIFO_full, CLK, RST, ALU_EN, 
        ALU_FUN, CLK_EN, Address, WrEN, RdEN, WrData, TX_p_data, TX_d_valid, 
        clk_div_en, test_si2, test_si1, test_so2, test_so1, test_se );
  input [7:0] ALU_OUT;
  input [7:0] RX_p_data;
  input [7:0] Rd_data;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  output [7:0] WrData;
  output [7:0] TX_p_data;
  input OUT_VALID, RX_d_valid, RdData_valid, FIFO_full, CLK, RST, test_si2,
         test_si1, test_se;
  output ALU_EN, CLK_EN, WrEN, RdEN, TX_d_valid, clk_div_en, test_so2,
         test_so1;
  wire   N257, n53, n54, n55, n56, n57, n58, n59, n60, n70, n71, n72, n73, n74,
         n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n86, n87, n88,
         n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101,
         n102, n103, n104, n105, n106, n107, n108, n109, n110, n111, n112,
         n113, n114, n115, n116, n117, n118, n119, n120, n121, n122, n123,
         n124, n125, n126, n127, n128, n129, n130, n131, n132, n133, n134,
         n135, n136, n137, n138, n139, n140, n141, n142, n143, n144, n145,
         n146, n147, n148, n149, n150, n151, n152, n153, n154, n155, n156,
         n157, n41, n42, n43, n45, n46, n47, n48, n49, n50, n51, n52, n61, n62,
         n63, n64, n65, n66, n67, n68, n69, n158, n159, n160, n161, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n174,
         n175, n176, n177, n178, n180, n181, n182, n183, n184, n185, n186,
         n187, n188, n189, n190, n194, n195;
  wire   [3:0] Current_state;
  wire   [7:0] command;
  wire   [7:0] RF_Data;
  wire   [7:0] command_reg;
  assign test_so2 = command_reg[7];
  assign test_so1 = command_reg[6];

  SDFFRX1M \TX_data_reg[6]  ( .D(n140), .SI(n185), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n184), .QN(n54) );
  SDFFRX1M \TX_data_reg[5]  ( .D(n139), .SI(n186), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n185), .QN(n55) );
  SDFFRX1M \TX_data_reg[4]  ( .D(n138), .SI(n187), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n186), .QN(n56) );
  SDFFRX1M \TX_data_reg[3]  ( .D(n137), .SI(n188), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n187), .QN(n57) );
  SDFFRX1M \TX_data_reg[2]  ( .D(n136), .SI(n189), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n188), .QN(n58) );
  SDFFRX1M \TX_data_reg[1]  ( .D(n135), .SI(n190), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n189), .QN(n59) );
  SDFFRX1M \TX_data_reg[0]  ( .D(n134), .SI(RdEN), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n190), .QN(n60) );
  SDFFRQX2M \RF_Data_reg[7]  ( .D(n149), .SI(RF_Data[6]), .SE(n195), .CK(CLK), 
        .RN(n169), .Q(RF_Data[7]) );
  SDFFRQX2M \RF_Data_reg[6]  ( .D(n148), .SI(RF_Data[5]), .SE(n195), .CK(CLK), 
        .RN(n169), .Q(RF_Data[6]) );
  SDFFRQX2M \RF_Data_reg[5]  ( .D(n147), .SI(RF_Data[4]), .SE(n195), .CK(CLK), 
        .RN(n169), .Q(RF_Data[5]) );
  SDFFRQX2M \RF_Data_reg[4]  ( .D(n146), .SI(RF_Data[3]), .SE(n195), .CK(CLK), 
        .RN(n169), .Q(RF_Data[4]) );
  SDFFRQX2M \RF_Data_reg[3]  ( .D(n145), .SI(RF_Data[2]), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(RF_Data[3]) );
  SDFFRQX2M \RF_Data_reg[2]  ( .D(n144), .SI(RF_Data[1]), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(RF_Data[2]) );
  SDFFRQX2M \RF_Data_reg[1]  ( .D(n143), .SI(RF_Data[0]), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(RF_Data[1]) );
  SDFFRQX2M \RF_Data_reg[0]  ( .D(n142), .SI(n181), .SE(test_se), .CK(CLK), 
        .RN(n169), .Q(RF_Data[0]) );
  SDFFRQX2M \command_reg_reg[7]  ( .D(n129), .SI(test_si2), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(command_reg[7]) );
  SDFFRQX2M \command_reg_reg[3]  ( .D(n125), .SI(command_reg[2]), .SE(test_se), 
        .CK(CLK), .RN(n169), .Q(command_reg[3]) );
  SDFFRQX2M RdEN_reg ( .D(n176), .SI(RF_Data[7]), .SE(test_se), .CK(CLK), .RN(
        n169), .Q(RdEN) );
  SDFFRQX2M \Address_reg[1]  ( .D(n151), .SI(Address[0]), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(Address[1]) );
  SDFFRQX2M WrEN_reg ( .D(N257), .SI(n183), .SE(test_se), .CK(CLK), .RN(n169), 
        .Q(WrEN) );
  SDFFRQX2M \Address_reg[2]  ( .D(n152), .SI(Address[1]), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(Address[2]) );
  SDFFRQX2M \Address_reg[3]  ( .D(n153), .SI(Address[2]), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(Address[3]) );
  SDFFRQX2M \ALU_FUN_reg[3]  ( .D(n133), .SI(ALU_FUN[2]), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(ALU_FUN[3]) );
  SDFFRQX2M \command_reg_reg[6]  ( .D(n128), .SI(command_reg[5]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(command_reg[6]) );
  SDFFRQX2M \command_reg_reg[5]  ( .D(n127), .SI(command_reg[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(command_reg[5]) );
  SDFFRQX2M \command_reg_reg[4]  ( .D(n126), .SI(command_reg[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(command_reg[4]) );
  SDFFRQX2M \command_reg_reg[2]  ( .D(n124), .SI(command_reg[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(command_reg[2]) );
  SDFFRQX2M \command_reg_reg[1]  ( .D(n123), .SI(command_reg[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(command_reg[1]) );
  SDFFRQX2M \command_reg_reg[0]  ( .D(n122), .SI(WrEN), .SE(test_se), .CK(CLK), 
        .RN(n169), .Q(command_reg[0]) );
  SDFFRQX2M \Current_state_reg[2]  ( .D(n155), .SI(n182), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(Current_state[2]) );
  SDFFRQX2M \Address_reg[0]  ( .D(n150), .SI(ALU_FUN[3]), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(Address[0]) );
  SDFFRQX2M \Current_state_reg[3]  ( .D(n156), .SI(n164), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(Current_state[3]) );
  SDFFRQX2M \ALU_FUN_reg[2]  ( .D(n132), .SI(ALU_FUN[1]), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(ALU_FUN[2]) );
  SDFFRQX2M \Current_state_reg[1]  ( .D(n154), .SI(n178), .SE(test_se), .CK(
        CLK), .RN(n169), .Q(Current_state[1]) );
  SDFFRQX2M \ALU_FUN_reg[0]  ( .D(n130), .SI(test_si1), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(ALU_FUN[0]) );
  SDFFRQX2M \ALU_FUN_reg[1]  ( .D(n131), .SI(ALU_FUN[0]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ALU_FUN[1]) );
  SDFFRQX2M \Current_state_reg[0]  ( .D(n157), .SI(Address[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Current_state[0]) );
  SDFFRX1M \TX_data_reg[7]  ( .D(n141), .SI(n184), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(n183), .QN(n53) );
  AOI21BX2M U43 ( .A0(n181), .A1(n62), .B0N(n64), .Y(n41) );
  MXI2X1M U44 ( .A(command_reg[5]), .B(n51), .S0(n67), .Y(n42) );
  MXI2X1M U45 ( .A(command_reg[1]), .B(n47), .S0(n67), .Y(n43) );
  OAI222X1M U47 ( .A0(n115), .A1(RX_d_valid), .B0(RdData_valid), .B1(n108), 
        .C0(OUT_VALID), .C1(n83), .Y(n101) );
  BUFX2M U48 ( .A(Current_state[2]), .Y(n164) );
  BUFX2M U49 ( .A(n84), .Y(n168) );
  INVX2M U50 ( .A(n108), .Y(n176) );
  INVX2M U51 ( .A(n90), .Y(n174) );
  INVX2M U52 ( .A(n103), .Y(n175) );
  INVX2M U53 ( .A(n170), .Y(n169) );
  NOR3BX2M U54 ( .AN(n116), .B(n178), .C(n164), .Y(n85) );
  NOR3BX2M U55 ( .AN(n119), .B(command[0]), .C(command[4]), .Y(n104) );
  OAI31X1M U56 ( .A0(n98), .A1(n167), .A2(n173), .B0(n103), .Y(n94) );
  INVX2M U57 ( .A(n104), .Y(n173) );
  OAI21X2M U58 ( .A0(n171), .A1(n182), .B0(n91), .Y(n154) );
  OAI31X1M U59 ( .A0(n92), .A1(n93), .A2(n94), .B0(n171), .Y(n91) );
  OAI22X1M U60 ( .A0(n90), .A1(n95), .B0(n96), .B1(n70), .Y(n92) );
  OA21X2M U61 ( .A0(n97), .A1(n98), .B0(n95), .Y(n96) );
  OAI22X1M U62 ( .A0(n99), .A1(n66), .B0(n100), .B1(n101), .Y(n155) );
  NOR3X2M U63 ( .A(n94), .B(n85), .C(n102), .Y(n100) );
  NOR3X2M U64 ( .A(n97), .B(n90), .C(n98), .Y(n102) );
  INVX2M U65 ( .A(n101), .Y(n171) );
  OAI21X2M U66 ( .A0(n171), .A1(n181), .B0(n105), .Y(n156) );
  OAI31X1M U67 ( .A0(n106), .A1(n72), .A2(n180), .B0(n171), .Y(n105) );
  OAI31X1M U68 ( .A0(n107), .A1(n166), .A2(n98), .B0(n177), .Y(n106) );
  INVX2M U69 ( .A(n93), .Y(n177) );
  AND4X2M U70 ( .A(command[6]), .B(command[2]), .C(n43), .D(n42), .Y(n119) );
  NOR3BX2M U71 ( .AN(n118), .B(command[0]), .C(command[4]), .Y(n113) );
  AO21XLM U72 ( .A0(ALU_EN), .A1(OUT_VALID), .B0(n176), .Y(n73) );
  INVX2M U73 ( .A(n83), .Y(ALU_EN) );
  NOR4X1M U74 ( .A(n42), .B(n43), .C(command[2]), .D(command[6]), .Y(n118) );
  NOR2BX2M U75 ( .AN(n73), .B(n83), .Y(n75) );
  AOI2BB1X2M U76 ( .A0N(n114), .A1N(n70), .B0(n101), .Y(n99) );
  AOI31X2M U77 ( .A0(n107), .A1(n97), .A2(n117), .B0(n98), .Y(n114) );
  NOR2X2M U78 ( .A(n104), .B(n113), .Y(n117) );
  NAND4X2M U79 ( .A(n164), .B(n178), .C(n182), .D(n181), .Y(n108) );
  NAND3X2M U80 ( .A(n178), .B(n66), .C(n116), .Y(n90) );
  NAND3X2M U81 ( .A(n164), .B(n178), .C(n116), .Y(n103) );
  NAND2BX2M U82 ( .AN(n98), .B(n113), .Y(n95) );
  OR2X2M U83 ( .A(n89), .B(n90), .Y(n86) );
  NAND3X2M U84 ( .A(command[0]), .B(n118), .C(command[4]), .Y(n97) );
  NAND3X2M U85 ( .A(command[0]), .B(n119), .C(command[4]), .Y(n107) );
  MX2X2M U86 ( .A(n178), .B(n181), .S0(n164), .Y(n65) );
  INVX2M U87 ( .A(n87), .Y(n180) );
  INVX2M U88 ( .A(n164), .Y(n66) );
  INVX2M U89 ( .A(n165), .Y(TX_d_valid) );
  NAND3X2M U90 ( .A(n108), .B(n109), .C(n83), .Y(n93) );
  NAND3X2M U91 ( .A(n87), .B(n109), .C(n103), .Y(N257) );
  NAND2X2M U92 ( .A(n182), .B(n66), .Y(n112) );
  INVX2M U93 ( .A(RST), .Y(n170) );
  INVX2M U94 ( .A(Current_state[0]), .Y(n178) );
  NOR2X2M U95 ( .A(n182), .B(Current_state[3]), .Y(n116) );
  NOR4X1M U96 ( .A(n85), .B(n180), .C(n174), .D(n175), .Y(n115) );
  INVX2M U97 ( .A(Current_state[1]), .Y(n182) );
  MX2X2M U98 ( .A(command_reg[2]), .B(n48), .S0(n67), .Y(command[2]) );
  NOR2X2M U99 ( .A(n178), .B(n158), .Y(n48) );
  INVX2M U100 ( .A(RX_p_data[2]), .Y(n158) );
  MX2X2M U101 ( .A(command_reg[6]), .B(n52), .S0(n67), .Y(command[6]) );
  NOR2X2M U102 ( .A(n178), .B(n162), .Y(n52) );
  INVX2M U103 ( .A(RX_p_data[6]), .Y(n162) );
  OAI21X2M U104 ( .A0(n99), .A1(n178), .B0(n110), .Y(n157) );
  OAI31X1M U105 ( .A0(n111), .A1(n85), .A2(n175), .B0(n171), .Y(n110) );
  OAI32X1M U106 ( .A0(n112), .A1(Current_state[0]), .A2(n172), .B0(n90), .B1(
        n95), .Y(n111) );
  INVX2M U107 ( .A(RX_d_valid), .Y(n172) );
  AOI211X2M U108 ( .A0(RX_d_valid), .A1(n174), .B0(n175), .C0(n180), .Y(n89)
         );
  NOR3X2M U109 ( .A(Current_state[1]), .B(n164), .C(n181), .Y(CLK_EN) );
  BUFX2M U110 ( .A(n120), .Y(n165) );
  NAND3X2M U111 ( .A(Current_state[1]), .B(Current_state[3]), .C(n121), .Y(
        n120) );
  NOR3X2M U112 ( .A(Current_state[0]), .B(FIFO_full), .C(n164), .Y(n121) );
  NAND2X2M U113 ( .A(CLK_EN), .B(Current_state[0]), .Y(n83) );
  NAND3X2M U114 ( .A(n164), .B(Current_state[0]), .C(n116), .Y(n87) );
  INVX2M U115 ( .A(Current_state[3]), .Y(n181) );
  OAI211X2M U116 ( .A0(n68), .A1(n86), .B0(n87), .C0(n88), .Y(n150) );
  NAND2X2M U117 ( .A(Address[0]), .B(n89), .Y(n88) );
  MX2X2M U118 ( .A(command_reg[4]), .B(n50), .S0(n67), .Y(command[4]) );
  NOR2X2M U119 ( .A(n178), .B(n160), .Y(n50) );
  INVX2M U120 ( .A(RX_p_data[4]), .Y(n160) );
  MX2X2M U121 ( .A(command_reg[0]), .B(n46), .S0(n45), .Y(command[0]) );
  NOR3BX2M U122 ( .AN(n66), .B(Current_state[3]), .C(Current_state[1]), .Y(n45) );
  NOR2X2M U123 ( .A(n68), .B(n178), .Y(n46) );
  INVX2M U124 ( .A(RX_p_data[0]), .Y(n68) );
  MX2X2M U125 ( .A(RF_Data[0]), .B(RX_p_data[0]), .S0(n41), .Y(WrData[0]) );
  MX2X2M U126 ( .A(RF_Data[1]), .B(RX_p_data[1]), .S0(n41), .Y(WrData[1]) );
  MX2X2M U127 ( .A(RF_Data[2]), .B(RX_p_data[2]), .S0(n41), .Y(WrData[2]) );
  MX2X2M U128 ( .A(RF_Data[3]), .B(RX_p_data[3]), .S0(n41), .Y(WrData[3]) );
  MX2X2M U129 ( .A(RF_Data[4]), .B(RX_p_data[4]), .S0(n41), .Y(WrData[4]) );
  MX2X2M U130 ( .A(RF_Data[5]), .B(RX_p_data[5]), .S0(n41), .Y(WrData[5]) );
  MX2X2M U131 ( .A(RF_Data[6]), .B(RX_p_data[6]), .S0(n41), .Y(WrData[6]) );
  MX2X2M U132 ( .A(RF_Data[7]), .B(RX_p_data[7]), .S0(n41), .Y(WrData[7]) );
  NAND2X2M U133 ( .A(command[7]), .B(command[3]), .Y(n98) );
  MX2X2M U134 ( .A(command_reg[7]), .B(n61), .S0(n67), .Y(command[7]) );
  MX2X2M U135 ( .A(command_reg[3]), .B(n49), .S0(n67), .Y(command[3]) );
  NOR2X2M U136 ( .A(n178), .B(n163), .Y(n61) );
  OAI2BB2X1M U137 ( .B0(n69), .B1(n86), .A0N(Address[1]), .A1N(n89), .Y(n151)
         );
  OAI2BB2X1M U138 ( .B0(n158), .B1(n86), .A0N(Address[2]), .A1N(n89), .Y(n152)
         );
  OAI2BB2X1M U139 ( .B0(n159), .B1(n86), .A0N(Address[3]), .A1N(n89), .Y(n153)
         );
  OAI2BB2X1M U140 ( .B0(n160), .B1(n168), .A0N(RF_Data[4]), .A1N(n168), .Y(
        n146) );
  OAI2BB2X1M U141 ( .B0(n161), .B1(n168), .A0N(RF_Data[5]), .A1N(n168), .Y(
        n147) );
  OAI2BB2X1M U142 ( .B0(n162), .B1(n168), .A0N(RF_Data[6]), .A1N(n168), .Y(
        n148) );
  OAI2BB2X1M U143 ( .B0(n163), .B1(n168), .A0N(RF_Data[7]), .A1N(n168), .Y(
        n149) );
  OAI2BB2X1M U144 ( .B0(n68), .B1(n168), .A0N(RF_Data[0]), .A1N(n168), .Y(n142) );
  OAI2BB2X1M U145 ( .B0(n69), .B1(n168), .A0N(RF_Data[1]), .A1N(n168), .Y(n143) );
  OAI2BB2X1M U146 ( .B0(n158), .B1(n168), .A0N(RF_Data[2]), .A1N(n168), .Y(
        n144) );
  OAI2BB2X1M U147 ( .B0(n159), .B1(n168), .A0N(RF_Data[3]), .A1N(n168), .Y(
        n145) );
  OAI21X2M U148 ( .A0(n73), .A1(n60), .B0(n74), .Y(n134) );
  AOI22X1M U149 ( .A0(ALU_OUT[0]), .A1(n75), .B0(Rd_data[0]), .B1(n176), .Y(
        n74) );
  OAI21X2M U150 ( .A0(n73), .A1(n59), .B0(n76), .Y(n135) );
  AOI22X1M U151 ( .A0(ALU_OUT[1]), .A1(n75), .B0(Rd_data[1]), .B1(n176), .Y(
        n76) );
  OAI21X2M U152 ( .A0(n73), .A1(n58), .B0(n77), .Y(n136) );
  AOI22X1M U153 ( .A0(ALU_OUT[2]), .A1(n75), .B0(Rd_data[2]), .B1(n176), .Y(
        n77) );
  OAI21X2M U154 ( .A0(n73), .A1(n57), .B0(n78), .Y(n137) );
  AOI22X1M U155 ( .A0(ALU_OUT[3]), .A1(n75), .B0(Rd_data[3]), .B1(n176), .Y(
        n78) );
  OAI21X2M U156 ( .A0(n73), .A1(n56), .B0(n79), .Y(n138) );
  AOI22X1M U157 ( .A0(ALU_OUT[4]), .A1(n75), .B0(Rd_data[4]), .B1(n176), .Y(
        n79) );
  OAI21X2M U158 ( .A0(n73), .A1(n55), .B0(n80), .Y(n139) );
  AOI22X1M U159 ( .A0(ALU_OUT[5]), .A1(n75), .B0(Rd_data[5]), .B1(n176), .Y(
        n80) );
  OAI21X2M U160 ( .A0(n73), .A1(n54), .B0(n81), .Y(n140) );
  AOI22X1M U161 ( .A0(ALU_OUT[6]), .A1(n75), .B0(Rd_data[6]), .B1(n176), .Y(
        n81) );
  OAI21X2M U162 ( .A0(n73), .A1(n53), .B0(n82), .Y(n141) );
  AOI22X1M U163 ( .A0(ALU_OUT[7]), .A1(n75), .B0(Rd_data[7]), .B1(n176), .Y(
        n82) );
  NAND2X2M U164 ( .A(n85), .B(RX_d_valid), .Y(n84) );
  NOR2X2M U165 ( .A(n178), .B(n159), .Y(n49) );
  INVX2M U166 ( .A(RX_p_data[3]), .Y(n159) );
  INVX2M U167 ( .A(n63), .Y(n67) );
  NAND3BX2M U168 ( .AN(Current_state[3]), .B(n182), .C(n66), .Y(n63) );
  OR2X2M U169 ( .A(n182), .B(n66), .Y(n62) );
  MX2X2M U170 ( .A(n66), .B(n65), .S0(Current_state[1]), .Y(n64) );
  NOR2X2M U171 ( .A(n178), .B(n161), .Y(n51) );
  INVX2M U172 ( .A(RX_p_data[5]), .Y(n161) );
  NOR2X2M U173 ( .A(n178), .B(n69), .Y(n47) );
  INVX2M U174 ( .A(RX_p_data[1]), .Y(n69) );
  NAND4X2M U175 ( .A(Current_state[0]), .B(n182), .C(n66), .D(n181), .Y(n167)
         );
  NAND4X2M U176 ( .A(Current_state[0]), .B(n182), .C(n66), .D(n181), .Y(n166)
         );
  NAND4X2M U177 ( .A(Current_state[0]), .B(n182), .C(n66), .D(n181), .Y(n70)
         );
  NAND4X2M U178 ( .A(n164), .B(Current_state[0]), .C(n182), .D(n181), .Y(n109)
         );
  NAND2X2M U179 ( .A(RX_d_valid), .B(n72), .Y(n71) );
  NOR2BX2M U180 ( .AN(CLK_EN), .B(Current_state[0]), .Y(n72) );
  OAI2BB2X1M U181 ( .B0(n167), .B1(n68), .A0N(command_reg[0]), .A1N(n167), .Y(
        n122) );
  OAI2BB2X1M U182 ( .B0(n166), .B1(n69), .A0N(command_reg[1]), .A1N(n166), .Y(
        n123) );
  OAI2BB2X1M U183 ( .B0(n167), .B1(n159), .A0N(command_reg[3]), .A1N(n167), 
        .Y(n125) );
  OAI2BB2X1M U184 ( .B0(n166), .B1(n160), .A0N(command_reg[4]), .A1N(n166), 
        .Y(n126) );
  OAI2BB2X1M U185 ( .B0(n167), .B1(n162), .A0N(command_reg[6]), .A1N(n167), 
        .Y(n128) );
  OAI2BB2X1M U186 ( .B0(n166), .B1(n163), .A0N(command_reg[7]), .A1N(n166), 
        .Y(n129) );
  OAI2BB2X1M U187 ( .B0(n70), .B1(n158), .A0N(command_reg[2]), .A1N(n70), .Y(
        n124) );
  OAI2BB2X1M U188 ( .B0(n70), .B1(n161), .A0N(command_reg[5]), .A1N(n70), .Y(
        n127) );
  NOR2X2M U189 ( .A(n60), .B(n165), .Y(TX_p_data[0]) );
  NOR2X2M U190 ( .A(n59), .B(n165), .Y(TX_p_data[1]) );
  NOR2X2M U191 ( .A(n58), .B(n165), .Y(TX_p_data[2]) );
  NOR2X2M U192 ( .A(n57), .B(n165), .Y(TX_p_data[3]) );
  NOR2X2M U193 ( .A(n56), .B(n165), .Y(TX_p_data[4]) );
  NOR2X2M U194 ( .A(n55), .B(n165), .Y(TX_p_data[5]) );
  NOR2X2M U195 ( .A(n54), .B(n165), .Y(TX_p_data[6]) );
  NOR2X2M U196 ( .A(n53), .B(n165), .Y(TX_p_data[7]) );
  OAI2BB2X1M U197 ( .B0(n68), .B1(n71), .A0N(ALU_FUN[0]), .A1N(n71), .Y(n130)
         );
  OAI2BB2X1M U198 ( .B0(n69), .B1(n71), .A0N(ALU_FUN[1]), .A1N(n71), .Y(n131)
         );
  OAI2BB2X1M U199 ( .B0(n158), .B1(n71), .A0N(ALU_FUN[2]), .A1N(n71), .Y(n132)
         );
  OAI2BB2X1M U200 ( .B0(n159), .B1(n71), .A0N(ALU_FUN[3]), .A1N(n71), .Y(n133)
         );
  INVX2M U201 ( .A(RX_p_data[7]), .Y(n163) );
  INVXLM U202 ( .A(test_se), .Y(n194) );
  INVXLM U203 ( .A(n194), .Y(n195) );
  INVX2M U3 ( .A(1'b0), .Y(clk_div_en) );
endmodule


module DATA_SYNC_00000002_00000008_test_1 ( unsync_bus, bus_enable, CLK, RST, 
        sync_bus, enable_pulse, test_si, test_so, test_se );
  input [7:0] unsync_bus;
  output [7:0] sync_bus;
  input bus_enable, CLK, RST, test_si, test_se;
  output enable_pulse, test_so;
  wire   \syn_reg[1] , N2, N4, N5, pulse_gen, n15, n17, n19, n21, n23, n25,
         n27, n29, n34, n36, n38, n40, n42, n44, n46, n48, n2, n3, n4, n5, n6,
         n7, n8, n9, n10, n11, n12, n13, n49, n50, n51, n52, n53, n54, n55,
         n56, n57, n58, n59, n60, n61, n62;
  wire   [7:0] unsync_reg;
  assign test_so = n59;

  SDFFRQX2M \syn_reg_reg[1]  ( .D(N5), .SI(n62), .SE(test_se), .CK(CLK), .RN(
        n3), .Q(\syn_reg[1] ) );
  SDFFRQX2M \unsync_reg_reg[2]  ( .D(n44), .SI(n53), .SE(test_se), .CK(CLK), 
        .RN(n3), .Q(unsync_reg[2]) );
  SDFFRQX2M \unsync_reg_reg[3]  ( .D(n42), .SI(n54), .SE(test_se), .CK(CLK), 
        .RN(n3), .Q(unsync_reg[3]) );
  SDFFRQX2M \unsync_reg_reg[4]  ( .D(n40), .SI(n55), .SE(test_se), .CK(CLK), 
        .RN(n3), .Q(unsync_reg[4]) );
  SDFFRQX2M \unsync_reg_reg[5]  ( .D(n38), .SI(n56), .SE(test_se), .CK(CLK), 
        .RN(n3), .Q(unsync_reg[5]) );
  SDFFRQX2M \unsync_reg_reg[6]  ( .D(n36), .SI(n57), .SE(test_se), .CK(CLK), 
        .RN(n3), .Q(unsync_reg[6]) );
  SDFFRQX2M \unsync_reg_reg[7]  ( .D(n34), .SI(n58), .SE(test_se), .CK(CLK), 
        .RN(n3), .Q(unsync_reg[7]) );
  SDFFRQX2M \unsync_reg_reg[0]  ( .D(n48), .SI(sync_bus[7]), .SE(test_se), 
        .CK(CLK), .RN(n3), .Q(unsync_reg[0]) );
  SDFFRQX2M \unsync_reg_reg[1]  ( .D(n46), .SI(n52), .SE(test_se), .CK(CLK), 
        .RN(n3), .Q(unsync_reg[1]) );
  SDFFRQX2M \sync_bus_reg[7]  ( .D(n29), .SI(sync_bus[6]), .SE(test_se), .CK(
        CLK), .RN(n3), .Q(sync_bus[7]) );
  SDFFRQX2M \sync_bus_reg[3]  ( .D(n21), .SI(sync_bus[2]), .SE(test_se), .CK(
        CLK), .RN(n3), .Q(sync_bus[3]) );
  SDFFRQX2M enable_pulse_reg ( .D(pulse_gen), .SI(test_si), .SE(test_se), .CK(
        CLK), .RN(n3), .Q(enable_pulse) );
  SDFFRQX2M \sync_bus_reg[6]  ( .D(n27), .SI(sync_bus[5]), .SE(test_se), .CK(
        CLK), .RN(n3), .Q(sync_bus[6]) );
  SDFFRQX2M \sync_bus_reg[5]  ( .D(n25), .SI(sync_bus[4]), .SE(test_se), .CK(
        CLK), .RN(n3), .Q(sync_bus[5]) );
  SDFFRQX2M \sync_bus_reg[4]  ( .D(n23), .SI(sync_bus[3]), .SE(test_se), .CK(
        CLK), .RN(n3), .Q(sync_bus[4]) );
  SDFFRQX2M \sync_bus_reg[2]  ( .D(n19), .SI(sync_bus[1]), .SE(test_se), .CK(
        CLK), .RN(n3), .Q(sync_bus[2]) );
  SDFFRQX2M \sync_bus_reg[1]  ( .D(n17), .SI(sync_bus[0]), .SE(test_se), .CK(
        CLK), .RN(n3), .Q(sync_bus[1]) );
  SDFFRQX2M \sync_bus_reg[0]  ( .D(n15), .SI(\syn_reg[1] ), .SE(test_se), .CK(
        CLK), .RN(n3), .Q(sync_bus[0]) );
  SDFFRX1M \syn_reg_reg[0]  ( .D(N4), .SI(enable_pulse), .SE(test_se), .CK(CLK), .RN(RST), .Q(n62), .QN(n61) );
  INVX2M U4 ( .A(pulse_gen), .Y(n60) );
  NOR2X2M U5 ( .A(n2), .B(n61), .Y(N5) );
  NOR2BX2M U6 ( .AN(bus_enable), .B(n2), .Y(N4) );
  INVX2M U7 ( .A(n4), .Y(n3) );
  INVX2M U8 ( .A(RST), .Y(n4) );
  NOR2X2M U9 ( .A(\syn_reg[1] ), .B(n61), .Y(pulse_gen) );
  BUFX2M U10 ( .A(N2), .Y(n2) );
  OAI2BB2X1M U11 ( .B0(n60), .B1(n52), .A0N(sync_bus[0]), .A1N(n60), .Y(n15)
         );
  OAI2BB2X1M U12 ( .B0(n60), .B1(n53), .A0N(sync_bus[1]), .A1N(n60), .Y(n17)
         );
  OAI2BB2X1M U13 ( .B0(n60), .B1(n54), .A0N(sync_bus[2]), .A1N(n60), .Y(n19)
         );
  OAI2BB2X1M U14 ( .B0(n60), .B1(n55), .A0N(sync_bus[3]), .A1N(n60), .Y(n21)
         );
  OAI2BB2X1M U15 ( .B0(n60), .B1(n56), .A0N(sync_bus[4]), .A1N(n60), .Y(n23)
         );
  OAI2BB2X1M U16 ( .B0(n60), .B1(n57), .A0N(sync_bus[5]), .A1N(n60), .Y(n25)
         );
  OAI2BB2X1M U17 ( .B0(n60), .B1(n58), .A0N(sync_bus[6]), .A1N(n60), .Y(n27)
         );
  OAI2BB2X1M U18 ( .B0(n60), .B1(n59), .A0N(sync_bus[7]), .A1N(n60), .Y(n29)
         );
  OAI2BB2X1M U19 ( .B0(n2), .B1(n59), .A0N(unsync_bus[7]), .A1N(n2), .Y(n34)
         );
  OAI2BB2X1M U20 ( .B0(n2), .B1(n58), .A0N(unsync_bus[6]), .A1N(n2), .Y(n36)
         );
  OAI2BB2X1M U21 ( .B0(n2), .B1(n57), .A0N(unsync_bus[5]), .A1N(n2), .Y(n38)
         );
  OAI2BB2X1M U22 ( .B0(n2), .B1(n56), .A0N(unsync_bus[4]), .A1N(n2), .Y(n40)
         );
  OAI2BB2X1M U23 ( .B0(n2), .B1(n55), .A0N(unsync_bus[3]), .A1N(n2), .Y(n42)
         );
  OAI2BB2X1M U24 ( .B0(n2), .B1(n54), .A0N(unsync_bus[2]), .A1N(n2), .Y(n44)
         );
  OAI2BB2X1M U25 ( .B0(n2), .B1(n53), .A0N(unsync_bus[1]), .A1N(n2), .Y(n46)
         );
  OAI2BB2X1M U26 ( .B0(n2), .B1(n52), .A0N(unsync_bus[0]), .A1N(n2), .Y(n48)
         );
  INVX2M U27 ( .A(unsync_reg[1]), .Y(n53) );
  INVX2M U28 ( .A(unsync_reg[0]), .Y(n52) );
  INVX2M U29 ( .A(unsync_reg[7]), .Y(n59) );
  INVX2M U30 ( .A(unsync_reg[6]), .Y(n58) );
  INVX2M U31 ( .A(unsync_reg[5]), .Y(n57) );
  INVX2M U32 ( .A(unsync_reg[4]), .Y(n56) );
  INVX2M U52 ( .A(unsync_reg[3]), .Y(n55) );
  INVX2M U53 ( .A(unsync_reg[2]), .Y(n54) );
  NAND4X2M U54 ( .A(n51), .B(n50), .C(n49), .D(n13), .Y(N2) );
  NOR2BX1M U55 ( .AN(unsync_bus[0]), .B(unsync_reg[0]), .Y(n5) );
  OAI2B2X1M U56 ( .A1N(unsync_reg[1]), .A0(n5), .B0(unsync_bus[1]), .B1(n5), 
        .Y(n51) );
  NOR2BX1M U57 ( .AN(unsync_reg[0]), .B(unsync_bus[0]), .Y(n6) );
  OAI2B2X1M U58 ( .A1N(unsync_bus[1]), .A0(n6), .B0(unsync_reg[1]), .B1(n6), 
        .Y(n50) );
  CLKXOR2X2M U59 ( .A(unsync_bus[2]), .B(unsync_reg[2]), .Y(n8) );
  CLKXOR2X2M U60 ( .A(unsync_bus[3]), .B(unsync_reg[3]), .Y(n7) );
  NOR2X1M U61 ( .A(n8), .B(n7), .Y(n49) );
  CLKXOR2X2M U62 ( .A(unsync_bus[4]), .B(unsync_reg[4]), .Y(n12) );
  CLKXOR2X2M U63 ( .A(unsync_bus[5]), .B(unsync_reg[5]), .Y(n11) );
  CLKXOR2X2M U64 ( .A(unsync_bus[6]), .B(unsync_reg[6]), .Y(n10) );
  CLKXOR2X2M U65 ( .A(unsync_bus[7]), .B(unsync_reg[7]), .Y(n9) );
  NOR4X1M U66 ( .A(n12), .B(n11), .C(n10), .D(n9), .Y(n13) );
endmodule


module edge_bit_counter_test_1 ( CLK, RST, reset_counters, enable, prescale, 
        bit_cnt, edge_cnt, test_si, test_se );
  input [5:0] prescale;
  output [3:0] bit_cnt;
  output [5:0] edge_cnt;
  input CLK, RST, reset_counters, enable, test_si, test_se;
  wire   N3, N5, N6, N7, N8, N9, N10, N28, N29, N30, N31, N32, N33, N34, n17,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, \add_31/carry[5] ,
         \add_31/carry[4] , \add_31/carry[3] , \add_31/carry[2] , n2, n3, n4,
         n5, n16, n18, n19, n20, n21, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n54, n55;

  SDFFRQX2M \edge_cnt_reg[5]  ( .D(n37), .SI(edge_cnt[4]), .SE(n55), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[5]) );
  SDFFRQX2M \edge_cnt_reg[4]  ( .D(n38), .SI(edge_cnt[3]), .SE(n55), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[4]) );
  SDFFRQX2M \edge_cnt_reg[3]  ( .D(n39), .SI(edge_cnt[2]), .SE(n55), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[3]) );
  SDFFRQX2M \edge_cnt_reg[2]  ( .D(n40), .SI(edge_cnt[1]), .SE(n55), .CK(CLK), 
        .RN(RST), .Q(edge_cnt[2]) );
  SDFFRQX2M \edge_cnt_reg[1]  ( .D(n41), .SI(N5), .SE(n55), .CK(CLK), .RN(RST), 
        .Q(edge_cnt[1]) );
  SDFFRQX2M \edge_cnt_reg[0]  ( .D(n42), .SI(n17), .SE(n55), .CK(CLK), .RN(RST), .Q(edge_cnt[0]) );
  SDFFRQX2M \bit_cnt_reg[2]  ( .D(n34), .SI(n50), .SE(n55), .CK(CLK), .RN(RST), 
        .Q(bit_cnt[2]) );
  SDFFRQX2M \bit_cnt_reg[1]  ( .D(n35), .SI(n49), .SE(n55), .CK(CLK), .RN(RST), 
        .Q(bit_cnt[1]) );
  SDFFRQX2M \bit_cnt_reg[0]  ( .D(n36), .SI(test_si), .SE(n55), .CK(CLK), .RN(
        RST), .Q(bit_cnt[0]) );
  SDFFRX1M \bit_cnt_reg[3]  ( .D(n33), .SI(n51), .SE(n55), .CK(CLK), .RN(RST), 
        .Q(bit_cnt[3]), .QN(n17) );
  INVX2M U8 ( .A(n30), .Y(n48) );
  INVX2M U15 ( .A(n28), .Y(n47) );
  AOI21X2M U16 ( .A0(N3), .A1(n28), .B0(reset_counters), .Y(n30) );
  AND2X2M U17 ( .A(enable), .B(N3), .Y(n25) );
  NOR2X2M U18 ( .A(n47), .B(N3), .Y(n32) );
  AOI21X2M U19 ( .A0(n49), .A1(n28), .B0(n30), .Y(n29) );
  NOR2BX2M U20 ( .AN(enable), .B(reset_counters), .Y(n28) );
  NOR2X2M U21 ( .A(reset_counters), .B(n28), .Y(n31) );
  OAI32X1M U22 ( .A0(n26), .A1(bit_cnt[2]), .A2(n50), .B0(n27), .B1(n51), .Y(
        n34) );
  INVX2M U23 ( .A(bit_cnt[2]), .Y(n51) );
  AOI21BX2M U24 ( .A0(n28), .A1(n50), .B0N(n29), .Y(n27) );
  NAND3X2M U25 ( .A(bit_cnt[0]), .B(n48), .C(n28), .Y(n26) );
  AOI2B1XLM U26 ( .A1N(n22), .A0(n23), .B0(reset_counters), .Y(n33) );
  NAND4X2M U27 ( .A(bit_cnt[2]), .B(n24), .C(n25), .D(n17), .Y(n23) );
  AOI31X2M U28 ( .A0(bit_cnt[2]), .A1(n25), .A2(n24), .B0(n17), .Y(n22) );
  NOR2X2M U29 ( .A(n50), .B(n49), .Y(n24) );
  OR2X2M U30 ( .A(prescale[1]), .B(prescale[0]), .Y(n2) );
  OAI32X1M U31 ( .A0(n47), .A1(bit_cnt[0]), .A2(n30), .B0(n49), .B1(n48), .Y(
        n36) );
  OAI22X1M U32 ( .A0(n29), .A1(n50), .B0(bit_cnt[1]), .B1(n26), .Y(n35) );
  AO22X1M U33 ( .A0(edge_cnt[1]), .A1(n31), .B0(N6), .B1(n32), .Y(n41) );
  AO22X1M U34 ( .A0(edge_cnt[2]), .A1(n31), .B0(N7), .B1(n32), .Y(n40) );
  AO22X1M U35 ( .A0(edge_cnt[3]), .A1(n31), .B0(N8), .B1(n32), .Y(n39) );
  AO22X1M U36 ( .A0(edge_cnt[4]), .A1(n31), .B0(N9), .B1(n32), .Y(n38) );
  AO22X1M U37 ( .A0(edge_cnt[5]), .A1(n31), .B0(N10), .B1(n32), .Y(n37) );
  AO22X1M U38 ( .A0(edge_cnt[0]), .A1(n31), .B0(N5), .B1(n32), .Y(n42) );
  INVX2M U39 ( .A(bit_cnt[0]), .Y(n49) );
  INVX2M U40 ( .A(bit_cnt[1]), .Y(n50) );
  ADDHX1M U41 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_31/carry[2] ), .S(
        N6) );
  ADDHX1M U42 ( .A(edge_cnt[2]), .B(\add_31/carry[2] ), .CO(\add_31/carry[3] ), 
        .S(N7) );
  ADDHX1M U43 ( .A(edge_cnt[3]), .B(\add_31/carry[3] ), .CO(\add_31/carry[4] ), 
        .S(N8) );
  ADDHX1M U44 ( .A(edge_cnt[4]), .B(\add_31/carry[4] ), .CO(\add_31/carry[5] ), 
        .S(N9) );
  CLKINVX1M U45 ( .A(prescale[0]), .Y(N28) );
  OAI2BB1X1M U46 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n2), .Y(N29) );
  OR2X1M U47 ( .A(n2), .B(prescale[2]), .Y(n3) );
  OAI2BB1X1M U48 ( .A0N(n2), .A1N(prescale[2]), .B0(n3), .Y(N30) );
  OR2X1M U49 ( .A(n3), .B(prescale[3]), .Y(n4) );
  OAI2BB1X1M U50 ( .A0N(n3), .A1N(prescale[3]), .B0(n4), .Y(N31) );
  OR2X1M U51 ( .A(n4), .B(prescale[4]), .Y(n5) );
  OAI2BB1X1M U52 ( .A0N(n4), .A1N(prescale[4]), .B0(n5), .Y(N32) );
  NOR2X1M U53 ( .A(n5), .B(prescale[5]), .Y(N34) );
  AO21XLM U54 ( .A0(n5), .A1(prescale[5]), .B0(N34), .Y(N33) );
  CLKINVX1M U55 ( .A(edge_cnt[0]), .Y(N5) );
  CLKXOR2X2M U56 ( .A(\add_31/carry[5] ), .B(edge_cnt[5]), .Y(N10) );
  NOR2BX1M U57 ( .AN(N28), .B(edge_cnt[0]), .Y(n16) );
  OAI2B2X1M U58 ( .A1N(edge_cnt[1]), .A0(n16), .B0(N29), .B1(n16), .Y(n21) );
  XNOR2X1M U59 ( .A(N33), .B(edge_cnt[5]), .Y(n20) );
  NOR2BX1M U60 ( .AN(edge_cnt[0]), .B(N28), .Y(n18) );
  OAI2B2X1M U61 ( .A1N(N29), .A0(n18), .B0(edge_cnt[1]), .B1(n18), .Y(n19) );
  NAND4BX1M U62 ( .AN(N34), .B(n21), .C(n20), .D(n19), .Y(n46) );
  CLKXOR2X2M U63 ( .A(N32), .B(edge_cnt[4]), .Y(n45) );
  CLKXOR2X2M U64 ( .A(N30), .B(edge_cnt[2]), .Y(n44) );
  CLKXOR2X2M U65 ( .A(N31), .B(edge_cnt[3]), .Y(n43) );
  NOR4X1M U66 ( .A(n46), .B(n45), .C(n44), .D(n43), .Y(N3) );
  INVXLM U67 ( .A(test_se), .Y(n54) );
  INVXLM U68 ( .A(n54), .Y(n55) );
endmodule


module data_sampling_test_1 ( CLK, RST, data_sample_enable, RX_IN, prescale, 
        edge_cnt, sampled_bit, test_si, test_se );
  input [5:0] prescale;
  input [5:0] edge_cnt;
  input CLK, RST, data_sample_enable, RX_IN, test_si, test_se;
  output sampled_bit;
  wire   sample1, sample2, sample3, N5, N6, N7, N8, N9, N10, N11, N14, N15,
         N16, N17, N18, n21, n22, n23, n24, \add_37/carry[4] ,
         \add_37/carry[3] , \add_37/carry[2] , n2, n3, n4, n5, n6, n7, n8, n9,
         n10, n15, n16, n17, n18, n19, n20, n25, n26, n27, n28, n29, n30, n31,
         n32, n33, n34, n35, n36, n37, n38, n39, n40, n41;

  SDFFSQX2M sample1_reg ( .D(n24), .SI(test_si), .SE(test_se), .CK(CLK), .SN(
        RST), .Q(sample1) );
  SDFFSQX2M sample3_reg ( .D(n22), .SI(n20), .SE(test_se), .CK(CLK), .SN(RST), 
        .Q(sample3) );
  SDFFSQX2M sampled_bit_reg ( .D(n21), .SI(sample3), .SE(test_se), .CK(CLK), 
        .SN(RST), .Q(sampled_bit) );
  SDFFSX1M sample2_reg ( .D(n23), .SI(n17), .SE(test_se), .CK(CLK), .SN(RST), 
        .Q(sample2), .QN(n20) );
  ADDHX1M U8 ( .A(prescale[3]), .B(\add_37/carry[2] ), .CO(\add_37/carry[3] ), 
        .S(N15) );
  OR2X2M U9 ( .A(prescale[2]), .B(prescale[1]), .Y(n2) );
  ADDHX1M U10 ( .A(prescale[2]), .B(prescale[1]), .CO(\add_37/carry[2] ), .S(
        N14) );
  ADDHX1M U11 ( .A(prescale[5]), .B(\add_37/carry[4] ), .CO(N18), .S(N17) );
  ADDHX1M U12 ( .A(prescale[4]), .B(\add_37/carry[3] ), .CO(\add_37/carry[4] ), 
        .S(N16) );
  CLKINVX1M U13 ( .A(prescale[1]), .Y(N5) );
  OAI2BB1X1M U14 ( .A0N(prescale[1]), .A1N(prescale[2]), .B0(n2), .Y(N6) );
  OR2X1M U15 ( .A(n2), .B(prescale[3]), .Y(n3) );
  OAI2BB1X1M U16 ( .A0N(n2), .A1N(prescale[3]), .B0(n3), .Y(N7) );
  XNOR2X1M U17 ( .A(prescale[4]), .B(n3), .Y(N8) );
  NOR3X1M U18 ( .A(prescale[4]), .B(prescale[5]), .C(n3), .Y(N10) );
  OAI21X1M U19 ( .A0(prescale[4]), .A1(n3), .B0(prescale[5]), .Y(n4) );
  NAND2BX1M U20 ( .AN(N10), .B(n4), .Y(N9) );
  NOR2BX1M U21 ( .AN(edge_cnt[0]), .B(N5), .Y(n5) );
  OAI2B2X1M U22 ( .A1N(N6), .A0(n5), .B0(edge_cnt[1]), .B1(n5), .Y(n8) );
  NOR2BX1M U23 ( .AN(N5), .B(edge_cnt[0]), .Y(n6) );
  OAI2B2X1M U24 ( .A1N(edge_cnt[1]), .A0(n6), .B0(N6), .B1(n6), .Y(n7) );
  NAND4BBX1M U25 ( .AN(N10), .BN(edge_cnt[5]), .C(n8), .D(n7), .Y(n16) );
  CLKXOR2X2M U26 ( .A(N9), .B(edge_cnt[4]), .Y(n15) );
  CLKXOR2X2M U27 ( .A(N7), .B(edge_cnt[2]), .Y(n10) );
  CLKXOR2X2M U28 ( .A(N8), .B(edge_cnt[3]), .Y(n9) );
  NOR4X1M U29 ( .A(n16), .B(n15), .C(n10), .D(n9), .Y(N11) );
  MXI2X1M U30 ( .A(n17), .B(n18), .S0(n19), .Y(n24) );
  AND2X1M U31 ( .A(N11), .B(data_sample_enable), .Y(n19) );
  MXI2X1M U32 ( .A(n20), .B(n18), .S0(n25), .Y(n23) );
  NOR4X1M U33 ( .A(n26), .B(n27), .C(n28), .D(n29), .Y(n25) );
  CLKXOR2X2M U34 ( .A(prescale[3]), .B(edge_cnt[2]), .Y(n29) );
  CLKXOR2X2M U35 ( .A(prescale[5]), .B(edge_cnt[4]), .Y(n28) );
  CLKXOR2X2M U36 ( .A(prescale[4]), .B(edge_cnt[3]), .Y(n27) );
  NAND4BX1M U37 ( .AN(edge_cnt[5]), .B(n30), .C(n31), .D(data_sample_enable), 
        .Y(n26) );
  XNOR2X1M U38 ( .A(edge_cnt[0]), .B(prescale[1]), .Y(n31) );
  XNOR2X1M U39 ( .A(edge_cnt[1]), .B(prescale[2]), .Y(n30) );
  CLKINVX1M U40 ( .A(RX_IN), .Y(n18) );
  CLKMX2X2M U41 ( .A(sample3), .B(RX_IN), .S0(n32), .Y(n22) );
  CLKMX2X2M U42 ( .A(sampled_bit), .B(n33), .S0(n32), .Y(n21) );
  AND4X1M U43 ( .A(n34), .B(n35), .C(n36), .D(n37), .Y(n32) );
  NOR4BX1M U44 ( .AN(data_sample_enable), .B(n38), .C(n39), .D(n40), .Y(n37)
         );
  CLKXOR2X2M U45 ( .A(edge_cnt[2]), .B(N15), .Y(n40) );
  CLKXOR2X2M U46 ( .A(edge_cnt[1]), .B(N14), .Y(n39) );
  CLKXOR2X2M U47 ( .A(edge_cnt[0]), .B(N5), .Y(n38) );
  XNOR2X1M U48 ( .A(edge_cnt[4]), .B(N17), .Y(n36) );
  XNOR2X1M U49 ( .A(edge_cnt[5]), .B(N18), .Y(n35) );
  XNOR2X1M U50 ( .A(edge_cnt[3]), .B(N16), .Y(n34) );
  OAI21X1M U51 ( .A0(n17), .A1(n20), .B0(n41), .Y(n33) );
  OAI21X1M U52 ( .A0(sample1), .A1(sample2), .B0(sample3), .Y(n41) );
  CLKINVX1M U53 ( .A(sample1), .Y(n17) );
endmodule


module deserializer_00000008_test_1 ( CLK, RST, sampled_bit, 
        deserializer_enable, bit_cnt, P_DATA, test_si, test_se );
  input [3:0] bit_cnt;
  output [7:0] P_DATA;
  input CLK, RST, sampled_bit, deserializer_enable, test_si, test_se;
  wire   n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n1, n2, n3, n4;

  SDFFRQX2M \P_DATA_reg[0]  ( .D(n29), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[0]) );
  SDFFRQX2M \P_DATA_reg[1]  ( .D(n30), .SI(P_DATA[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[1]) );
  SDFFRQX2M \P_DATA_reg[7]  ( .D(n36), .SI(P_DATA[6]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[7]) );
  SDFFRQX2M \P_DATA_reg[6]  ( .D(n35), .SI(P_DATA[5]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[6]) );
  SDFFRQX2M \P_DATA_reg[5]  ( .D(n34), .SI(P_DATA[4]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[5]) );
  SDFFRQX2M \P_DATA_reg[4]  ( .D(n33), .SI(P_DATA[3]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[4]) );
  SDFFRQX2M \P_DATA_reg[3]  ( .D(n32), .SI(P_DATA[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[3]) );
  SDFFRQX2M \P_DATA_reg[2]  ( .D(n31), .SI(P_DATA[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(P_DATA[2]) );
  AOI2B1X1M U11 ( .A1N(n28), .A0(bit_cnt[3]), .B0(n1), .Y(n21) );
  NOR3X2M U12 ( .A(bit_cnt[0]), .B(bit_cnt[2]), .C(bit_cnt[1]), .Y(n28) );
  INVX2M U13 ( .A(deserializer_enable), .Y(n1) );
  NOR2BX2M U14 ( .AN(n21), .B(bit_cnt[2]), .Y(n18) );
  OAI2BB2X1M U15 ( .B0(n2), .B1(n22), .A0N(P_DATA[3]), .A1N(n22), .Y(n32) );
  NAND3X2M U16 ( .A(n3), .B(n4), .C(n23), .Y(n22) );
  OAI2BB2X1M U17 ( .B0(n17), .B1(n2), .A0N(P_DATA[0]), .A1N(n17), .Y(n29) );
  NAND3X2M U18 ( .A(n18), .B(n4), .C(bit_cnt[0]), .Y(n17) );
  OAI2BB2X1M U19 ( .B0(n2), .B1(n19), .A0N(P_DATA[1]), .A1N(n19), .Y(n30) );
  NAND3X2M U20 ( .A(n18), .B(n3), .C(bit_cnt[1]), .Y(n19) );
  OAI2BB2X1M U21 ( .B0(n2), .B1(n20), .A0N(P_DATA[2]), .A1N(n20), .Y(n31) );
  NAND3X2M U22 ( .A(bit_cnt[0]), .B(n18), .C(bit_cnt[1]), .Y(n20) );
  OAI2BB2X1M U23 ( .B0(n2), .B1(n24), .A0N(P_DATA[4]), .A1N(n24), .Y(n33) );
  NAND3X2M U24 ( .A(bit_cnt[0]), .B(n4), .C(n23), .Y(n24) );
  OAI2BB2X1M U25 ( .B0(n2), .B1(n25), .A0N(P_DATA[5]), .A1N(n25), .Y(n34) );
  NAND3X2M U26 ( .A(bit_cnt[1]), .B(n3), .C(n23), .Y(n25) );
  OAI2BB2X1M U27 ( .B0(n2), .B1(n26), .A0N(P_DATA[6]), .A1N(n26), .Y(n35) );
  NAND3X2M U28 ( .A(bit_cnt[1]), .B(bit_cnt[0]), .C(n23), .Y(n26) );
  AND2X2M U29 ( .A(bit_cnt[2]), .B(n21), .Y(n23) );
  INVX2M U30 ( .A(bit_cnt[0]), .Y(n3) );
  INVX2M U31 ( .A(bit_cnt[1]), .Y(n4) );
  OAI2BB2X1M U32 ( .B0(n2), .B1(n27), .A0N(P_DATA[7]), .A1N(n27), .Y(n36) );
  NAND2X2M U33 ( .A(n21), .B(bit_cnt[3]), .Y(n27) );
  INVX2M U34 ( .A(sampled_bit), .Y(n2) );
endmodule


module parity_checker_00000008_test_1 ( CLK, RST, PAR_TYP, 
        parity_checker_enable, bit_cnt, sampled_bit, parity_error, test_si, 
        test_se );
  input [3:0] bit_cnt;
  input CLK, RST, PAR_TYP, parity_checker_enable, sampled_bit, test_si,
         test_se;
  output parity_error;
  wire   P_flag, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n1, n2, n3, n4;
  wire   [6:0] data;

  SDFFRQX2M \data_reg[5]  ( .D(n45), .SI(data[4]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(data[5]) );
  SDFFRQX2M \data_reg[1]  ( .D(n41), .SI(data[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(data[1]) );
  SDFFRQX2M \data_reg[4]  ( .D(n44), .SI(data[3]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(data[4]) );
  SDFFRQX2M \data_reg[0]  ( .D(n40), .SI(P_flag), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(data[0]) );
  SDFFRQX2M P_flag_reg ( .D(n39), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(P_flag) );
  SDFFRQX2M \data_reg[2]  ( .D(n42), .SI(data[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(data[2]) );
  SDFFRQX2M \data_reg[3]  ( .D(n43), .SI(data[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(data[3]) );
  SDFFRQX2M \data_reg[6]  ( .D(n46), .SI(data[5]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(data[6]) );
  SDFFRQX2M parity_error_reg ( .D(n38), .SI(data[6]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(parity_error) );
  OAI2BB2X1M U12 ( .B0(n18), .B1(n19), .A0N(parity_error), .A1N(n19), .Y(n38)
         );
  XOR3XLM U13 ( .A(n1), .B(PAR_TYP), .C(P_flag), .Y(n18) );
  NAND2X2M U14 ( .A(bit_cnt[0]), .B(n20), .Y(n19) );
  OAI2BB2X1M U15 ( .B0(n1), .B1(n37), .A0N(n37), .A1N(data[6]), .Y(n46) );
  NAND3X2M U16 ( .A(bit_cnt[1]), .B(bit_cnt[0]), .C(n34), .Y(n37) );
  OAI2BB2X1M U17 ( .B0(n1), .B1(n33), .A0N(n33), .A1N(data[3]), .Y(n43) );
  NAND3X2M U18 ( .A(n2), .B(n3), .C(n34), .Y(n33) );
  OAI2BB2X1M U19 ( .B0(n1), .B1(n32), .A0N(n32), .A1N(data[2]), .Y(n42) );
  NAND2X2M U20 ( .A(n31), .B(bit_cnt[0]), .Y(n32) );
  OAI2BB2X1M U21 ( .B0(n21), .B1(n22), .A0N(n22), .A1N(P_flag), .Y(n39) );
  CLKXOR2X2M U22 ( .A(n24), .B(n25), .Y(n21) );
  NAND2X2M U23 ( .A(n20), .B(n2), .Y(n22) );
  XOR3XLM U24 ( .A(data[5]), .B(data[4]), .C(n26), .Y(n25) );
  OAI2BB2X1M U25 ( .B0(n1), .B1(n28), .A0N(n28), .A1N(data[0]), .Y(n40) );
  NAND2X2M U26 ( .A(n29), .B(n23), .Y(n28) );
  OAI2BB2X1M U27 ( .B0(n1), .B1(n30), .A0N(n30), .A1N(data[1]), .Y(n41) );
  NAND2X2M U28 ( .A(n31), .B(n2), .Y(n30) );
  OAI2BB2X1M U29 ( .B0(n1), .B1(n35), .A0N(n35), .A1N(data[4]), .Y(n44) );
  NAND3X2M U30 ( .A(bit_cnt[0]), .B(n3), .C(n34), .Y(n35) );
  OAI2BB2X1M U31 ( .B0(n1), .B1(n36), .A0N(n36), .A1N(data[5]), .Y(n45) );
  NAND3X2M U32 ( .A(bit_cnt[1]), .B(n2), .C(n34), .Y(n36) );
  NOR3BX2M U33 ( .AN(n29), .B(bit_cnt[2]), .C(n3), .Y(n31) );
  AOI211X2M U34 ( .A0(n2), .A1(n23), .B0(bit_cnt[3]), .C0(n4), .Y(n29) );
  INVX2M U35 ( .A(parity_checker_enable), .Y(n4) );
  INVX2M U36 ( .A(bit_cnt[0]), .Y(n2) );
  NOR2X2M U37 ( .A(bit_cnt[1]), .B(bit_cnt[2]), .Y(n23) );
  XOR3XLM U38 ( .A(data[1]), .B(data[0]), .C(n27), .Y(n24) );
  XNOR2X2M U39 ( .A(data[2]), .B(data[3]), .Y(n27) );
  INVX2M U40 ( .A(bit_cnt[1]), .Y(n3) );
  AND3X2M U41 ( .A(bit_cnt[3]), .B(n23), .C(parity_checker_enable), .Y(n20) );
  INVX2M U42 ( .A(sampled_bit), .Y(n1) );
  AND2X2M U43 ( .A(bit_cnt[2]), .B(n29), .Y(n34) );
  CLKXOR2X2M U44 ( .A(sampled_bit), .B(data[6]), .Y(n26) );
endmodule


module start_checker_test_1 ( CLK, RST, start_checker_enable, sampled_bit, 
        start_glitch, test_si, test_se );
  input CLK, RST, start_checker_enable, sampled_bit, test_si, test_se;
  output start_glitch;
  wire   n2;

  SDFFRQX2M start_glitch_reg ( .D(n2), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(start_glitch) );
  AO2B2X2M U2 ( .B0(start_checker_enable), .B1(sampled_bit), .A0(start_glitch), 
        .A1N(start_checker_enable), .Y(n2) );
endmodule


module stop_checker_test_1 ( CLK, RST, stop_checker_enable, sampled_bit, 
        stop_error, test_si, test_se );
  input CLK, RST, stop_checker_enable, sampled_bit, test_si, test_se;
  output stop_error;
  wire   n3, n1;

  SDFFRQX2M stop_error_reg ( .D(n3), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(stop_error) );
  OAI2BB2X1M U2 ( .B0(sampled_bit), .B1(n1), .A0N(stop_error), .A1N(n1), .Y(n3) );
  INVX2M U3 ( .A(stop_checker_enable), .Y(n1) );
endmodule


module UART_RX_FSM_00000008_test_1 ( CLK, RST, RX_IN, edge_cnt, bit_cnt, 
        prescale, stop_error, start_glitch, parity_error, PAR_EN, 
        data_sample_enable, enable, deserializer_enable, data_valid, 
        stop_checker_enable, start_checker_enable, parity_checker_enable, 
        reset_counters, test_si, test_so, test_se );
  input [5:0] edge_cnt;
  input [3:0] bit_cnt;
  input [5:0] prescale;
  input CLK, RST, RX_IN, stop_error, start_glitch, parity_error, PAR_EN,
         test_si, test_se;
  output data_sample_enable, enable, deserializer_enable, data_valid,
         stop_checker_enable, start_checker_enable, parity_checker_enable,
         reset_counters, test_so;
  wire   N65, N66, N67, N68, N69, N70, N71, N72, n31, n32, n33, n34, n35, n36,
         n37, n40, n41, n42, n43, n44, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10,
         n11, n12, n19, n20, n21, n23, n24, n25, n26, n27, n28, n29, n30;
  wire   [5:0] Current_state;
  wire   [5:0] Next_state;
  assign test_so = Current_state[5];

  SDFFSQX2M \Current_state_reg[0]  ( .D(Next_state[0]), .SI(test_si), .SE(
        test_se), .CK(CLK), .SN(RST), .Q(Current_state[0]) );
  SDFFRQX2M \Current_state_reg[5]  ( .D(Next_state[5]), .SI(Current_state[4]), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(Current_state[5]) );
  SDFFRQX2M \Current_state_reg[1]  ( .D(Next_state[1]), .SI(n23), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Current_state[1]) );
  SDFFRQX2M \Current_state_reg[4]  ( .D(Next_state[4]), .SI(n26), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Current_state[4]) );
  SDFFRQX2M \Current_state_reg[2]  ( .D(Next_state[2]), .SI(n25), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Current_state[2]) );
  SDFFRQX2M \Current_state_reg[3]  ( .D(n24), .SI(n27), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(Current_state[3]) );
  NOR3BX2M U6 ( .AN(n44), .B(Current_state[5]), .C(n23), .Y(reset_counters) );
  INVX2M U7 ( .A(N72), .Y(n28) );
  NOR2X2M U11 ( .A(reset_counters), .B(data_valid), .Y(n40) );
  NAND4X2M U12 ( .A(n34), .B(n33), .C(n37), .D(n31), .Y(data_sample_enable) );
  OR2X2M U13 ( .A(data_sample_enable), .B(data_valid), .Y(enable) );
  INVX2M U14 ( .A(n33), .Y(parity_checker_enable) );
  OAI222X1M U15 ( .A0(n40), .A1(n30), .B0(n41), .B1(n28), .C0(reset_counters), 
        .C1(enable), .Y(Next_state[0]) );
  INVX2M U16 ( .A(RX_IN), .Y(n30) );
  AOI222X1M U17 ( .A0(start_glitch), .A1(start_checker_enable), .B0(stop_error), .B1(stop_checker_enable), .C0(parity_error), .C1(parity_checker_enable), .Y(
        n41) );
  INVX2M U18 ( .A(n31), .Y(stop_checker_enable) );
  OAI21BX1M U19 ( .A0(N72), .A1(n31), .B0N(n32), .Y(Next_state[4]) );
  OAI33X2M U20 ( .A0(n28), .A1(parity_error), .A2(n33), .B0(n29), .B1(PAR_EN), 
        .B2(n34), .Y(n32) );
  INVX2M U21 ( .A(n35), .Y(n29) );
  OR2X2M U22 ( .A(prescale[1]), .B(prescale[0]), .Y(n3) );
  INVX2M U23 ( .A(n36), .Y(n24) );
  AOI32X1M U24 ( .A0(PAR_EN), .A1(n35), .A2(deserializer_enable), .B0(n28), 
        .B1(parity_checker_enable), .Y(n36) );
  OAI32X1M U25 ( .A0(n37), .A1(start_glitch), .A2(n28), .B0(n34), .B1(n35), 
        .Y(Next_state[2]) );
  OAI22XLM U26 ( .A0(N72), .A1(n37), .B0(RX_IN), .B1(n40), .Y(Next_state[1])
         );
  NOR3X2M U27 ( .A(n28), .B(stop_error), .C(n31), .Y(Next_state[5]) );
  NOR3X2M U28 ( .A(Current_state[4]), .B(Current_state[5]), .C(
        Current_state[0]), .Y(n42) );
  INVX2M U29 ( .A(n34), .Y(deserializer_enable) );
  NAND4X2M U30 ( .A(n23), .B(n25), .C(Current_state[4]), .D(n43), .Y(n31) );
  NOR3X2M U31 ( .A(Current_state[2]), .B(Current_state[5]), .C(
        Current_state[3]), .Y(n43) );
  NAND4X2M U32 ( .A(Current_state[1]), .B(n42), .C(n27), .D(n26), .Y(n37) );
  NAND4X2M U33 ( .A(Current_state[2]), .B(n42), .C(n25), .D(n26), .Y(n34) );
  NAND4X2M U34 ( .A(Current_state[3]), .B(n42), .C(n25), .D(n27), .Y(n33) );
  NOR4X1M U35 ( .A(Current_state[1]), .B(Current_state[2]), .C(
        Current_state[3]), .D(Current_state[4]), .Y(n44) );
  AND3X2M U36 ( .A(n44), .B(n23), .C(Current_state[5]), .Y(data_valid) );
  INVX2M U37 ( .A(Current_state[1]), .Y(n25) );
  INVX2M U38 ( .A(Current_state[3]), .Y(n26) );
  INVX2M U39 ( .A(Current_state[2]), .Y(n27) );
  INVX2M U40 ( .A(Current_state[0]), .Y(n23) );
  AO21XLM U41 ( .A0(bit_cnt[3]), .A1(n1), .B0(n2), .Y(n35) );
  OR3X2M U42 ( .A(bit_cnt[0]), .B(bit_cnt[2]), .C(bit_cnt[1]), .Y(n1) );
  NOR4X1M U43 ( .A(bit_cnt[0]), .B(bit_cnt[1]), .C(bit_cnt[2]), .D(bit_cnt[3]), 
        .Y(n2) );
  INVX2M U44 ( .A(n37), .Y(start_checker_enable) );
  CLKINVX1M U45 ( .A(prescale[0]), .Y(N65) );
  OAI2BB1X1M U46 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n3), .Y(N66) );
  OR2X1M U47 ( .A(n3), .B(prescale[2]), .Y(n4) );
  OAI2BB1X1M U48 ( .A0N(n3), .A1N(prescale[2]), .B0(n4), .Y(N67) );
  OR2X1M U49 ( .A(n4), .B(prescale[3]), .Y(n5) );
  OAI2BB1X1M U50 ( .A0N(n4), .A1N(prescale[3]), .B0(n5), .Y(N68) );
  OR2X1M U51 ( .A(n5), .B(prescale[4]), .Y(n6) );
  OAI2BB1X1M U52 ( .A0N(n5), .A1N(prescale[4]), .B0(n6), .Y(N69) );
  NOR2X1M U53 ( .A(n6), .B(prescale[5]), .Y(N71) );
  AO21XLM U54 ( .A0(n6), .A1(prescale[5]), .B0(N71), .Y(N70) );
  NOR2BX1M U55 ( .AN(N65), .B(edge_cnt[0]), .Y(n7) );
  OAI2B2X1M U56 ( .A1N(edge_cnt[1]), .A0(n7), .B0(N66), .B1(n7), .Y(n11) );
  XNOR2X1M U57 ( .A(N70), .B(edge_cnt[5]), .Y(n10) );
  NOR2BX1M U58 ( .AN(edge_cnt[0]), .B(N65), .Y(n8) );
  OAI2B2X1M U59 ( .A1N(N66), .A0(n8), .B0(edge_cnt[1]), .B1(n8), .Y(n9) );
  NAND4BX1M U60 ( .AN(N71), .B(n11), .C(n10), .D(n9), .Y(n21) );
  CLKXOR2X2M U61 ( .A(N69), .B(edge_cnt[4]), .Y(n20) );
  CLKXOR2X2M U62 ( .A(N67), .B(edge_cnt[2]), .Y(n19) );
  CLKXOR2X2M U63 ( .A(N68), .B(edge_cnt[3]), .Y(n12) );
  NOR4X1M U64 ( .A(n21), .B(n20), .C(n19), .D(n12), .Y(N72) );
endmodule


module UART_RX_00000008_test_1 ( CLK, RST, RX_IN, prescale, PAR_EN, PAR_TYP, 
        RX_P_DATA, RX_data_valid, parity_error, framing_error, test_si, 
        test_se );
  input [5:0] prescale;
  output [7:0] RX_P_DATA;
  input CLK, RST, RX_IN, PAR_EN, PAR_TYP, test_si, test_se;
  output RX_data_valid, parity_error, framing_error;
  wire   reset_counters_internal, enable_internal, data_sample_enable_internal,
         sampled_bit_internal, deserializer_enable_internal,
         start_checker_enable_internal, start_glitch_internal,
         stop_checker_enable_internal, n1, n2, n3;
  wire   [3:0] bit_cnt_internal;
  wire   [5:0] edge_cnt_counter_internal;

  INVX4M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  edge_bit_counter_test_1 ebc ( .CLK(CLK), .RST(n1), .reset_counters(
        reset_counters_internal), .enable(enable_internal), .prescale(prescale), .bit_cnt(bit_cnt_internal), .edge_cnt(edge_cnt_counter_internal), .test_si(
        sampled_bit_internal), .test_se(test_se) );
  data_sampling_test_1 ds ( .CLK(CLK), .RST(n1), .data_sample_enable(
        data_sample_enable_internal), .RX_IN(RX_IN), .prescale(prescale), 
        .edge_cnt(edge_cnt_counter_internal), .sampled_bit(
        sampled_bit_internal), .test_si(RX_P_DATA[7]), .test_se(test_se) );
  deserializer_00000008_test_1 d ( .CLK(CLK), .RST(n1), .sampled_bit(
        sampled_bit_internal), .deserializer_enable(
        deserializer_enable_internal), .bit_cnt(bit_cnt_internal), .P_DATA(
        RX_P_DATA), .test_si(n3), .test_se(test_se) );
  parity_checker_00000008_test_1 pc ( .CLK(CLK), .RST(n1), .PAR_TYP(PAR_TYP), 
        .parity_checker_enable(1'b0), .bit_cnt(bit_cnt_internal), 
        .sampled_bit(sampled_bit_internal), .parity_error(parity_error), 
        .test_si(edge_cnt_counter_internal[5]), .test_se(test_se) );
  start_checker_test_1 start ( .CLK(CLK), .RST(n1), .start_checker_enable(
        start_checker_enable_internal), .sampled_bit(sampled_bit_internal), 
        .start_glitch(start_glitch_internal), .test_si(parity_error), 
        .test_se(test_se) );
  stop_checker_test_1 stop ( .CLK(CLK), .RST(n1), .stop_checker_enable(
        stop_checker_enable_internal), .sampled_bit(sampled_bit_internal), 
        .stop_error(framing_error), .test_si(start_glitch_internal), .test_se(
        test_se) );
  UART_RX_FSM_00000008_test_1 FSM1 ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), 
        .edge_cnt(edge_cnt_counter_internal), .bit_cnt(bit_cnt_internal), 
        .prescale(prescale), .stop_error(framing_error), .start_glitch(
        start_glitch_internal), .parity_error(parity_error), .PAR_EN(PAR_EN), 
        .data_sample_enable(data_sample_enable_internal), .enable(
        enable_internal), .deserializer_enable(deserializer_enable_internal), 
        .data_valid(RX_data_valid), .stop_checker_enable(
        stop_checker_enable_internal), .start_checker_enable(
        start_checker_enable_internal), .reset_counters(
        reset_counters_internal), .test_si(test_si), .test_so(n3), .test_se(
        test_se) );
endmodule


module uart_tx_fsm_test_1 ( CLK, RST, Data_Valid, ser_done, parity_enable, 
        Ser_enable, mux_sel, busy, test_si, test_so, test_se );
  output [1:0] mux_sel;
  input CLK, RST, Data_Valid, ser_done, parity_enable, test_si, test_se;
  output Ser_enable, busy, test_so;
  wire   busy_c, n8, n9, n10, n11, n12, n13, n5, n6, n7;
  wire   [2:0] current_state;
  wire   [2:0] next_state;
  assign test_so = current_state[2];

  SDFFRQX2M busy_reg ( .D(busy_c), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(busy) );
  SDFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .SI(current_state[0]), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(current_state[1]) );
  SDFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .SI(n7), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(current_state[2]) );
  SDFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .SI(busy), .SE(test_se), .CK(CLK), .RN(RST), .Q(current_state[0]) );
  INVX2M U7 ( .A(n13), .Y(n5) );
  NOR3X2M U8 ( .A(n9), .B(ser_done), .C(current_state[2]), .Y(Ser_enable) );
  OAI21X2M U9 ( .A0(current_state[1]), .A1(n6), .B0(n12), .Y(n13) );
  NAND2X2M U10 ( .A(current_state[1]), .B(n6), .Y(n12) );
  NAND2X2M U11 ( .A(n5), .B(current_state[0]), .Y(n9) );
  INVX2M U12 ( .A(current_state[0]), .Y(n6) );
  OAI2B2X1M U13 ( .A1N(current_state[2]), .A0(n12), .B0(current_state[2]), 
        .B1(n13), .Y(mux_sel[0]) );
  OAI21X2M U14 ( .A0(current_state[2]), .A1(current_state[0]), .B0(n12), .Y(
        mux_sel[1]) );
  NOR3X2M U15 ( .A(n7), .B(current_state[2]), .C(n8), .Y(next_state[2]) );
  AOI2B1X1M U16 ( .A1N(parity_enable), .A0(ser_done), .B0(n6), .Y(n8) );
  AOI21X2M U17 ( .A0(n5), .A1(n9), .B0(current_state[2]), .Y(next_state[1]) );
  AOI21X2M U18 ( .A0(n10), .A1(n11), .B0(current_state[2]), .Y(next_state[0])
         );
  OAI21X2M U19 ( .A0(Data_Valid), .A1(current_state[0]), .B0(n7), .Y(n11) );
  NAND2BX2M U20 ( .AN(ser_done), .B(current_state[0]), .Y(n10) );
  OAI21X2M U21 ( .A0(current_state[2]), .A1(n6), .B0(n12), .Y(busy_c) );
  INVX2M U22 ( .A(current_state[1]), .Y(n7) );
endmodule


module Serializer_00000008_test_1 ( CLK, RST, DATA, Enable, Busy, Data_Valid, 
        ser_out, ser_done, test_si, test_so, test_se );
  input [7:0] DATA;
  input CLK, RST, Enable, Busy, Data_Valid, test_si, test_se;
  output ser_out, ser_done, test_so;
  wire   N23, N24, N25, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n12, n13, n14;
  wire   [7:1] DATA_V;
  wire   [2:0] ser_count;
  assign test_so = n14;

  SDFFRQX2M \DATA_V_reg[0]  ( .D(n28), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(ser_out) );
  SDFFRQX2M \DATA_V_reg[6]  ( .D(n30), .SI(DATA_V[5]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[6]) );
  SDFFRQX2M \DATA_V_reg[5]  ( .D(n31), .SI(DATA_V[4]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[5]) );
  SDFFRQX2M \DATA_V_reg[4]  ( .D(n32), .SI(DATA_V[3]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[4]) );
  SDFFRQX2M \DATA_V_reg[3]  ( .D(n33), .SI(DATA_V[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[3]) );
  SDFFRQX2M \DATA_V_reg[2]  ( .D(n34), .SI(DATA_V[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[2]) );
  SDFFRQX2M \DATA_V_reg[1]  ( .D(n35), .SI(ser_out), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[1]) );
  SDFFRQX2M \DATA_V_reg[7]  ( .D(n29), .SI(DATA_V[6]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[7]) );
  SDFFRQX2M \ser_count_reg[2]  ( .D(N25), .SI(n13), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(ser_count[2]) );
  SDFFRQX2M \ser_count_reg[1]  ( .D(N24), .SI(ser_count[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(ser_count[1]) );
  SDFFRQX2M \ser_count_reg[0]  ( .D(N23), .SI(DATA_V[7]), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(ser_count[0]) );
  NOR2BX2M U14 ( .AN(Data_Valid), .B(Busy), .Y(n18) );
  NOR2X2M U15 ( .A(n12), .B(n18), .Y(n17) );
  NOR2X2M U16 ( .A(n18), .B(n17), .Y(n15) );
  INVX2M U17 ( .A(Enable), .Y(n12) );
  OAI2BB1X2M U18 ( .A0N(ser_out), .A1N(n15), .B0(n16), .Y(n28) );
  AOI22X1M U19 ( .A0(DATA_V[1]), .A1(n17), .B0(DATA[0]), .B1(n18), .Y(n16) );
  OAI2BB1X2M U20 ( .A0N(DATA_V[1]), .A1N(n15), .B0(n24), .Y(n35) );
  AOI22X1M U21 ( .A0(DATA_V[2]), .A1(n17), .B0(DATA[1]), .B1(n18), .Y(n24) );
  OAI2BB1X2M U22 ( .A0N(n15), .A1N(DATA_V[2]), .B0(n23), .Y(n34) );
  AOI22X1M U23 ( .A0(DATA_V[3]), .A1(n17), .B0(DATA[2]), .B1(n18), .Y(n23) );
  OAI2BB1X2M U24 ( .A0N(n15), .A1N(DATA_V[3]), .B0(n22), .Y(n33) );
  AOI22X1M U25 ( .A0(DATA_V[4]), .A1(n17), .B0(DATA[3]), .B1(n18), .Y(n22) );
  OAI2BB1X2M U26 ( .A0N(n15), .A1N(DATA_V[4]), .B0(n21), .Y(n32) );
  AOI22X1M U27 ( .A0(DATA_V[5]), .A1(n17), .B0(DATA[4]), .B1(n18), .Y(n21) );
  OAI2BB1X2M U28 ( .A0N(n15), .A1N(DATA_V[5]), .B0(n20), .Y(n31) );
  AOI22X1M U29 ( .A0(DATA_V[6]), .A1(n17), .B0(DATA[5]), .B1(n18), .Y(n20) );
  OAI2BB1X2M U30 ( .A0N(n15), .A1N(DATA_V[6]), .B0(n19), .Y(n30) );
  AOI22X1M U31 ( .A0(DATA_V[7]), .A1(n17), .B0(DATA[6]), .B1(n18), .Y(n19) );
  AO22X1M U32 ( .A0(n15), .A1(DATA_V[7]), .B0(DATA[7]), .B1(n18), .Y(n29) );
  OAI32X1M U33 ( .A0(n25), .A1(n13), .A2(n12), .B0(n26), .B1(n14), .Y(N25) );
  NAND2X2M U34 ( .A(ser_count[0]), .B(n14), .Y(n25) );
  AOI21X2M U35 ( .A0(Enable), .A1(n13), .B0(N23), .Y(n26) );
  INVX2M U36 ( .A(ser_count[2]), .Y(n14) );
  AND3X2M U37 ( .A(ser_count[0]), .B(ser_count[2]), .C(ser_count[1]), .Y(
        ser_done) );
  NOR2X2M U38 ( .A(n12), .B(ser_count[0]), .Y(N23) );
  NOR2X2M U39 ( .A(n27), .B(n12), .Y(N24) );
  CLKXOR2X2M U40 ( .A(ser_count[0]), .B(n13), .Y(n27) );
  INVX2M U41 ( .A(ser_count[1]), .Y(n13) );
endmodule


module mux_test_1 ( CLK, RST, IN_0, IN_1, IN_2, IN_3, SEL, OUT, test_si, 
        test_se );
  input [1:0] SEL;
  input CLK, RST, IN_0, IN_1, IN_2, IN_3, test_si, test_se;
  output OUT;
  wire   mux_out, n3, n4, n2;

  SDFFRQX2M OUT_reg ( .D(mux_out), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(OUT) );
  INVX2M U4 ( .A(SEL[0]), .Y(n2) );
  OAI2B2X1M U5 ( .A1N(SEL[1]), .A0(n3), .B0(SEL[1]), .B1(n4), .Y(mux_out) );
  AOI22X1M U6 ( .A0(IN_0), .A1(n2), .B0(SEL[0]), .B1(IN_1), .Y(n4) );
  AOI22X1M U7 ( .A0(IN_2), .A1(n2), .B0(IN_3), .B1(SEL[0]), .Y(n3) );
endmodule


module parity_calc_00000008_test_1 ( CLK, RST, parity_enable, parity_type, 
        Busy, DATA, Data_Valid, parity, test_si, test_se );
  input [7:0] DATA;
  input CLK, RST, parity_enable, parity_type, Busy, Data_Valid, test_si,
         test_se;
  output parity;
  wire   n1, n3, n4, n5, n6, n7, n9, n11, n13, n15, n17, n19, n21, n23, n25,
         n2;
  wire   [7:0] DATA_V;

  SDFFRQX2M parity_reg ( .D(n9), .SI(DATA_V[7]), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(parity) );
  SDFFRQX2M \DATA_V_reg[5]  ( .D(n21), .SI(DATA_V[4]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[5]) );
  SDFFRQX2M \DATA_V_reg[1]  ( .D(n13), .SI(DATA_V[0]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[1]) );
  SDFFRQX2M \DATA_V_reg[4]  ( .D(n19), .SI(DATA_V[3]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[4]) );
  SDFFRQX2M \DATA_V_reg[0]  ( .D(n11), .SI(test_si), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[0]) );
  SDFFRQX2M \DATA_V_reg[2]  ( .D(n15), .SI(DATA_V[1]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[2]) );
  SDFFRQX2M \DATA_V_reg[3]  ( .D(n17), .SI(DATA_V[2]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[3]) );
  SDFFRQX2M \DATA_V_reg[6]  ( .D(n23), .SI(DATA_V[5]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[6]) );
  SDFFRQX2M \DATA_V_reg[7]  ( .D(n25), .SI(DATA_V[6]), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(DATA_V[7]) );
  NOR2BX2M U2 ( .AN(Data_Valid), .B(Busy), .Y(n7) );
  XNOR2X2M U3 ( .A(DATA_V[2]), .B(DATA_V[3]), .Y(n5) );
  XOR3XLM U4 ( .A(DATA_V[5]), .B(DATA_V[4]), .C(n6), .Y(n3) );
  CLKXOR2X2M U5 ( .A(DATA_V[7]), .B(DATA_V[6]), .Y(n6) );
  OAI2BB2X1M U6 ( .B0(n1), .B1(n2), .A0N(parity), .A1N(n2), .Y(n9) );
  INVX2M U7 ( .A(parity_enable), .Y(n2) );
  XOR3XLM U8 ( .A(n3), .B(parity_type), .C(n4), .Y(n1) );
  XOR3XLM U9 ( .A(DATA_V[1]), .B(DATA_V[0]), .C(n5), .Y(n4) );
  AO2B2X2M U10 ( .B0(DATA[0]), .B1(n7), .A0(DATA_V[0]), .A1N(n7), .Y(n11) );
  AO2B2X2M U11 ( .B0(DATA[1]), .B1(n7), .A0(DATA_V[1]), .A1N(n7), .Y(n13) );
  AO2B2X2M U12 ( .B0(DATA[2]), .B1(n7), .A0(DATA_V[2]), .A1N(n7), .Y(n15) );
  AO2B2X2M U13 ( .B0(DATA[3]), .B1(n7), .A0(DATA_V[3]), .A1N(n7), .Y(n17) );
  AO2B2X2M U14 ( .B0(DATA[4]), .B1(n7), .A0(DATA_V[4]), .A1N(n7), .Y(n19) );
  AO2B2X2M U15 ( .B0(DATA[5]), .B1(n7), .A0(DATA_V[5]), .A1N(n7), .Y(n21) );
  AO2B2X2M U16 ( .B0(DATA[6]), .B1(n7), .A0(DATA_V[6]), .A1N(n7), .Y(n23) );
  AO2B2X2M U17 ( .B0(DATA[7]), .B1(n7), .A0(DATA_V[7]), .A1N(n7), .Y(n25) );
endmodule


module UART_TX_00000008_test_1 ( CLK, RST, P_DATA, Data_Valid, parity_enable, 
        parity_type, TX_OUT, busy, test_si2, test_si1, test_so1, test_se );
  input [7:0] P_DATA;
  input CLK, RST, Data_Valid, parity_enable, parity_type, test_si2, test_si1,
         test_se;
  output TX_OUT, busy, test_so1;
  wire   seriz_done, seriz_en, ser_data, parity, n1, n2, n3, n4;
  wire   [1:0] mux_sel;
  assign test_so1 = parity;

  INVX2M U3 ( .A(n2), .Y(n1) );
  INVX2M U4 ( .A(RST), .Y(n2) );
  uart_tx_fsm_test_1 U0_fsm ( .CLK(CLK), .RST(n1), .Data_Valid(Data_Valid), 
        .ser_done(seriz_done), .parity_enable(parity_enable), .Ser_enable(
        seriz_en), .mux_sel(mux_sel), .busy(busy), .test_si(n4), .test_so(n3), 
        .test_se(test_se) );
  Serializer_00000008_test_1 U0_Serializer ( .CLK(CLK), .RST(n1), .DATA(P_DATA), .Enable(seriz_en), .Busy(busy), .Data_Valid(Data_Valid), .ser_out(ser_data), 
        .ser_done(seriz_done), .test_si(test_si1), .test_so(n4), .test_se(
        test_se) );
  mux_test_1 U0_mux ( .CLK(CLK), .RST(n1), .IN_0(1'b0), .IN_1(ser_data), 
        .IN_2(parity), .IN_3(1'b1), .SEL(mux_sel), .OUT(TX_OUT), .test_si(
        test_si2), .test_se(test_se) );
  parity_calc_00000008_test_1 U0_parity_calc ( .CLK(CLK), .RST(n1), 
        .parity_enable(parity_enable), .parity_type(parity_type), .Busy(busy), 
        .DATA(P_DATA), .Data_Valid(Data_Valid), .parity(parity), .test_si(n3), 
        .test_se(test_se) );
endmodule


module PULSE_GEN_test_1 ( LVL_SIG, CLK, RST, PULSE_SIG, test_si, test_se );
  input LVL_SIG, CLK, RST, test_si, test_se;
  output PULSE_SIG;
  wire   PREV, N1;

  SDFFRQX2M PREV_reg ( .D(LVL_SIG), .SI(test_si), .SE(test_se), .CK(CLK), .RN(
        RST), .Q(PREV) );
  SDFFRQX2M PULSE_SIG_reg ( .D(N1), .SI(PREV), .SE(test_se), .CK(CLK), .RN(RST), .Q(PULSE_SIG) );
  NOR2BX2M U5 ( .AN(LVL_SIG), .B(PREV), .Y(N1) );
endmodule


module FIFO_wprt_wfull_00000004_test_1 ( Wrst, Winc, Wclk, Wq2_rptr, Wadder, 
        Wptr, Wfull, test_si, test_se );
  input [4:0] Wq2_rptr;
  output [2:0] Wadder;
  output [4:0] Wptr;
  input Wrst, Winc, Wclk, test_si, test_se;
  output Wfull;
  wire   \Wadder_binary_current[3] , N5, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25;
  wire   [3:0] Wadder_binary_next;
  wire   [2:0] Wadder_gray_next;

  SDFFRQX2M \Wadder_binary_current_reg[3]  ( .D(n25), .SI(Wadder[2]), .SE(
        test_se), .CK(Wclk), .RN(Wrst), .Q(\Wadder_binary_current[3] ) );
  SDFFRQX2M \Wadder_binary_current_reg[2]  ( .D(Wadder_binary_next[2]), .SI(
        Wadder[1]), .SE(test_se), .CK(Wclk), .RN(Wrst), .Q(Wadder[2]) );
  SDFFRQX2M \Wadder_binary_current_reg[0]  ( .D(Wadder_binary_next[0]), .SI(
        test_si), .SE(test_se), .CK(Wclk), .RN(Wrst), .Q(Wadder[0]) );
  SDFFRQX2M \Wadder_binary_current_reg[1]  ( .D(n24), .SI(Wadder[0]), .SE(
        test_se), .CK(Wclk), .RN(Wrst), .Q(Wadder[1]) );
  SDFFRQX2M Wfull_reg ( .D(N5), .SI(\Wadder_binary_current[3] ), .SE(test_se), 
        .CK(Wclk), .RN(Wrst), .Q(Wfull) );
  SDFFRQX2M \Wptr_reg[3]  ( .D(n25), .SI(Wptr[2]), .SE(test_se), .CK(Wclk), 
        .RN(Wrst), .Q(Wptr[3]) );
  SDFFRQX2M \Wptr_reg[2]  ( .D(Wadder_gray_next[2]), .SI(Wptr[1]), .SE(test_se), .CK(Wclk), .RN(Wrst), .Q(Wptr[2]) );
  SDFFRQX2M \Wptr_reg[1]  ( .D(Wadder_gray_next[1]), .SI(Wptr[0]), .SE(test_se), .CK(Wclk), .RN(Wrst), .Q(Wptr[1]) );
  SDFFRQX2M \Wptr_reg[0]  ( .D(Wadder_gray_next[0]), .SI(Wfull), .SE(test_se), 
        .CK(Wclk), .RN(Wrst), .Q(Wptr[0]) );
  XNOR2X2M U15 ( .A(n21), .B(Wadder_binary_next[0]), .Y(Wadder_gray_next[0])
         );
  INVX2M U16 ( .A(n21), .Y(n24) );
  CLKXOR2X2M U17 ( .A(n25), .B(Wadder_binary_next[2]), .Y(Wadder_gray_next[2])
         );
  CLKXOR2X2M U18 ( .A(Wadder_binary_next[2]), .B(n24), .Y(Wadder_gray_next[1])
         );
  INVX2M U19 ( .A(n16), .Y(n25) );
  XNOR2X2M U20 ( .A(n22), .B(Wadder[2]), .Y(Wadder_binary_next[2]) );
  NAND2X2M U21 ( .A(Wadder[1]), .B(n18), .Y(n22) );
  XNOR2X2M U22 ( .A(n18), .B(Wadder[1]), .Y(n21) );
  XNOR2X2M U23 ( .A(Wadder_gray_next[1]), .B(Wq2_rptr[1]), .Y(n20) );
  XNOR2X2M U24 ( .A(Wadder_gray_next[0]), .B(Wq2_rptr[0]), .Y(n19) );
  NOR4X1M U25 ( .A(n12), .B(n13), .C(n14), .D(n15), .Y(N5) );
  XNOR2X2M U26 ( .A(Wadder_gray_next[0]), .B(Wq2_rptr[4]), .Y(n14) );
  CLKXOR2X2M U27 ( .A(n16), .B(Wq2_rptr[3]), .Y(n15) );
  NAND2X2M U28 ( .A(n19), .B(n20), .Y(n12) );
  NOR2BX2M U29 ( .AN(Winc), .B(Wfull), .Y(n23) );
  AND2X2M U30 ( .A(Wadder[0]), .B(n23), .Y(n18) );
  CLKXOR2X2M U31 ( .A(n17), .B(\Wadder_binary_current[3] ), .Y(n16) );
  NAND3X2M U32 ( .A(Wadder[1]), .B(n18), .C(Wadder[2]), .Y(n17) );
  CLKXOR2X2M U33 ( .A(Wq2_rptr[2]), .B(Wadder_gray_next[2]), .Y(n13) );
  CLKXOR2X2M U34 ( .A(n23), .B(Wadder[0]), .Y(Wadder_binary_next[0]) );
  INVX2M U3 ( .A(1'b1), .Y(Wptr[4]) );
endmodule


module Comb_logic ( Winc, Wfull, Wclken );
  input Winc, Wfull;
  output Wclken;


  NOR2BX2M U1 ( .AN(Winc), .B(Wfull), .Y(Wclken) );
endmodule


module FIFO_MEMORY_00000008_00000008_00000004_test_1 ( Wrdata, Wadder, Wclken, 
        Wclk, Rdata, Radder, Rempty_flag, Rclk, test_si2, test_si1, test_so2, 
        test_so1, test_se );
  input [7:0] Wrdata;
  input [2:0] Wadder;
  output [7:0] Rdata;
  input [2:0] Radder;
  input Wclken, Wclk, Rempty_flag, Rclk, test_si2, test_si1, test_se;
  output test_so2, test_so1;
  wire   N10, N11, N12, \MEM[7][7] , \MEM[7][6] , \MEM[7][5] , \MEM[7][4] ,
         \MEM[7][3] , \MEM[7][2] , \MEM[7][1] , \MEM[7][0] , \MEM[6][7] ,
         \MEM[6][6] , \MEM[6][5] , \MEM[6][4] , \MEM[6][3] , \MEM[6][2] ,
         \MEM[6][1] , \MEM[6][0] , \MEM[5][7] , \MEM[5][6] , \MEM[5][5] ,
         \MEM[5][4] , \MEM[5][3] , \MEM[5][2] , \MEM[5][1] , \MEM[5][0] ,
         \MEM[4][7] , \MEM[4][6] , \MEM[4][5] , \MEM[4][4] , \MEM[4][3] ,
         \MEM[4][2] , \MEM[4][1] , \MEM[4][0] , \MEM[3][7] , \MEM[3][6] ,
         \MEM[3][5] , \MEM[3][4] , \MEM[3][3] , \MEM[3][2] , \MEM[3][1] ,
         \MEM[3][0] , \MEM[2][7] , \MEM[2][6] , \MEM[2][5] , \MEM[2][4] ,
         \MEM[2][3] , \MEM[2][2] , \MEM[2][1] , \MEM[2][0] , \MEM[1][7] ,
         \MEM[1][6] , \MEM[1][5] , \MEM[1][4] , \MEM[1][3] , \MEM[1][2] ,
         \MEM[1][1] , \MEM[1][0] , \MEM[0][7] , \MEM[0][6] , \MEM[0][5] ,
         \MEM[0][4] , \MEM[0][3] , \MEM[0][2] , \MEM[0][1] , \MEM[0][0] , N31,
         N32, N33, N34, N35, N36, N37, N38, n84, n85, n86, n87, n88, n89, n90,
         n91, n92, n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103,
         n104, n105, n106, n107, n108, n109, n110, n111, n112, n113, n114,
         n115, n116, n117, n118, n119, n120, n121, n122, n123, n124, n125,
         n126, n127, n128, n129, n130, n131, n132, n133, n134, n135, n136,
         n137, n138, n139, n140, n141, n142, n143, n144, n145, n146, n147,
         n148, n149, n150, n151, n152, n153, n154, n155, n156, n157, n75, n76,
         n77, n78, n79, n80, n81, n82, n83, n158, n159, n160, n161, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n174,
         n175, n176, n177, n178, n179, n181, n182, n183, n184, n185, n186,
         n187, n191, n192, n193;
  assign N10 = Radder[0];
  assign N11 = Radder[1];
  assign N12 = Radder[2];
  assign test_so1 = \MEM[2][0] ;

  SEDFFX2M \Rdata_reg[6]  ( .D(N32), .SI(n182), .E(n169), .SE(n191), .CK(Rclk), 
        .Q(Rdata[6]), .QN(n181) );
  SEDFFX2M \Rdata_reg[5]  ( .D(N33), .SI(n183), .E(n169), .SE(n193), .CK(Rclk), 
        .Q(Rdata[5]), .QN(n182) );
  SEDFFX2M \Rdata_reg[4]  ( .D(N34), .SI(n184), .E(n169), .SE(n192), .CK(Rclk), 
        .Q(Rdata[4]), .QN(n183) );
  SEDFFX2M \Rdata_reg[3]  ( .D(N35), .SI(n185), .E(n169), .SE(n191), .CK(Rclk), 
        .Q(Rdata[3]), .QN(n184) );
  SEDFFX2M \Rdata_reg[2]  ( .D(N36), .SI(n186), .E(n169), .SE(n193), .CK(Rclk), 
        .Q(Rdata[2]), .QN(n185) );
  SEDFFX2M \Rdata_reg[1]  ( .D(N37), .SI(n187), .E(n169), .SE(n192), .CK(Rclk), 
        .Q(Rdata[1]), .QN(n186) );
  SEDFFX2M \Rdata_reg[0]  ( .D(N38), .SI(\MEM[7][7] ), .E(n169), .SE(n191), 
        .CK(Rclk), .Q(Rdata[0]), .QN(n187) );
  SDFFQX2M \MEM_reg[5][6]  ( .D(n140), .SI(\MEM[5][5] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[5][6] ) );
  SDFFQX2M \MEM_reg[5][5]  ( .D(n139), .SI(\MEM[5][4] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[5][5] ) );
  SDFFQX2M \MEM_reg[5][4]  ( .D(n138), .SI(\MEM[5][3] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[5][4] ) );
  SDFFQX2M \MEM_reg[5][3]  ( .D(n137), .SI(\MEM[5][2] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[5][3] ) );
  SDFFQX2M \MEM_reg[5][2]  ( .D(n136), .SI(\MEM[5][1] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[5][2] ) );
  SDFFQX2M \MEM_reg[5][1]  ( .D(n135), .SI(\MEM[5][0] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[5][1] ) );
  SDFFQX2M \MEM_reg[5][0]  ( .D(n134), .SI(\MEM[4][7] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[5][0] ) );
  SDFFQX2M \MEM_reg[1][7]  ( .D(n109), .SI(\MEM[1][6] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[1][7] ) );
  SDFFQX2M \MEM_reg[1][6]  ( .D(n108), .SI(\MEM[1][5] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[1][6] ) );
  SDFFQX2M \MEM_reg[1][5]  ( .D(n107), .SI(\MEM[1][4] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[1][5] ) );
  SDFFQX2M \MEM_reg[1][4]  ( .D(n106), .SI(\MEM[1][3] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[1][4] ) );
  SDFFQX2M \MEM_reg[1][3]  ( .D(n105), .SI(\MEM[1][2] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[1][3] ) );
  SDFFQX2M \MEM_reg[1][2]  ( .D(n104), .SI(\MEM[1][1] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[1][2] ) );
  SDFFQX2M \MEM_reg[1][1]  ( .D(n103), .SI(\MEM[1][0] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[1][1] ) );
  SDFFQX2M \MEM_reg[1][0]  ( .D(n102), .SI(\MEM[0][7] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[1][0] ) );
  SDFFQX2M \MEM_reg[7][7]  ( .D(n157), .SI(\MEM[7][6] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[7][7] ) );
  SDFFQX2M \MEM_reg[7][6]  ( .D(n156), .SI(\MEM[7][5] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[7][6] ) );
  SDFFQX2M \MEM_reg[7][5]  ( .D(n155), .SI(\MEM[7][4] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[7][5] ) );
  SDFFQX2M \MEM_reg[7][4]  ( .D(n154), .SI(\MEM[7][3] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[7][4] ) );
  SDFFQX2M \MEM_reg[7][3]  ( .D(n153), .SI(\MEM[7][2] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[7][3] ) );
  SDFFQX2M \MEM_reg[7][2]  ( .D(n152), .SI(\MEM[7][1] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[7][2] ) );
  SDFFQX2M \MEM_reg[7][1]  ( .D(n151), .SI(\MEM[7][0] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[7][1] ) );
  SDFFQX2M \MEM_reg[7][0]  ( .D(n150), .SI(\MEM[6][7] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[7][0] ) );
  SDFFQX2M \MEM_reg[3][7]  ( .D(n125), .SI(\MEM[3][6] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[3][7] ) );
  SDFFQX2M \MEM_reg[3][6]  ( .D(n124), .SI(\MEM[3][5] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[3][6] ) );
  SDFFQX2M \MEM_reg[3][5]  ( .D(n123), .SI(\MEM[3][4] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[3][5] ) );
  SDFFQX2M \MEM_reg[3][4]  ( .D(n122), .SI(\MEM[3][3] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[3][4] ) );
  SDFFQX2M \MEM_reg[3][3]  ( .D(n121), .SI(\MEM[3][2] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[3][3] ) );
  SDFFQX2M \MEM_reg[3][2]  ( .D(n120), .SI(\MEM[3][1] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[3][2] ) );
  SDFFQX2M \MEM_reg[3][1]  ( .D(n119), .SI(\MEM[3][0] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[3][1] ) );
  SDFFQX2M \MEM_reg[3][0]  ( .D(n118), .SI(\MEM[2][7] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[3][0] ) );
  SDFFQX2M \MEM_reg[6][7]  ( .D(n149), .SI(\MEM[6][6] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[6][7] ) );
  SDFFQX2M \MEM_reg[6][6]  ( .D(n148), .SI(\MEM[6][5] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[6][6] ) );
  SDFFQX2M \MEM_reg[6][5]  ( .D(n147), .SI(\MEM[6][4] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[6][5] ) );
  SDFFQX2M \MEM_reg[6][4]  ( .D(n146), .SI(\MEM[6][3] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[6][4] ) );
  SDFFQX2M \MEM_reg[6][3]  ( .D(n145), .SI(\MEM[6][2] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[6][3] ) );
  SDFFQX2M \MEM_reg[6][2]  ( .D(n144), .SI(\MEM[6][1] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[6][2] ) );
  SDFFQX2M \MEM_reg[6][1]  ( .D(n143), .SI(\MEM[6][0] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[6][1] ) );
  SDFFQX2M \MEM_reg[6][0]  ( .D(n142), .SI(\MEM[5][7] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[6][0] ) );
  SDFFQX2M \MEM_reg[2][7]  ( .D(n117), .SI(\MEM[2][6] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[2][7] ) );
  SDFFQX2M \MEM_reg[2][6]  ( .D(n116), .SI(\MEM[2][5] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[2][6] ) );
  SDFFQX2M \MEM_reg[2][5]  ( .D(n115), .SI(\MEM[2][4] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[2][5] ) );
  SDFFQX2M \MEM_reg[2][4]  ( .D(n114), .SI(\MEM[2][3] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[2][4] ) );
  SDFFQX2M \MEM_reg[2][3]  ( .D(n113), .SI(\MEM[2][2] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[2][3] ) );
  SDFFQX2M \MEM_reg[2][2]  ( .D(n112), .SI(\MEM[2][1] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[2][2] ) );
  SDFFQX2M \MEM_reg[2][1]  ( .D(n111), .SI(test_si2), .SE(n191), .CK(Wclk), 
        .Q(\MEM[2][1] ) );
  SDFFQX2M \MEM_reg[2][0]  ( .D(n110), .SI(\MEM[1][7] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[2][0] ) );
  SDFFQX2M \MEM_reg[4][7]  ( .D(n133), .SI(\MEM[4][6] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[4][7] ) );
  SDFFQX2M \MEM_reg[4][6]  ( .D(n132), .SI(\MEM[4][5] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[4][6] ) );
  SDFFQX2M \MEM_reg[4][5]  ( .D(n131), .SI(\MEM[4][4] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[4][5] ) );
  SDFFQX2M \MEM_reg[4][4]  ( .D(n130), .SI(\MEM[4][3] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[4][4] ) );
  SDFFQX2M \MEM_reg[4][3]  ( .D(n129), .SI(\MEM[4][2] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[4][3] ) );
  SDFFQX2M \MEM_reg[4][2]  ( .D(n128), .SI(\MEM[4][1] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[4][2] ) );
  SDFFQX2M \MEM_reg[4][1]  ( .D(n127), .SI(\MEM[4][0] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[4][1] ) );
  SDFFQX2M \MEM_reg[4][0]  ( .D(n126), .SI(\MEM[3][7] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[4][0] ) );
  SDFFQX2M \MEM_reg[0][7]  ( .D(n101), .SI(\MEM[0][6] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[0][7] ) );
  SDFFQX2M \MEM_reg[0][6]  ( .D(n100), .SI(\MEM[0][5] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[0][6] ) );
  SDFFQX2M \MEM_reg[0][5]  ( .D(n99), .SI(\MEM[0][4] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[0][5] ) );
  SDFFQX2M \MEM_reg[0][4]  ( .D(n98), .SI(\MEM[0][3] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[0][4] ) );
  SDFFQX2M \MEM_reg[0][3]  ( .D(n97), .SI(\MEM[0][2] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[0][3] ) );
  SDFFQX2M \MEM_reg[0][2]  ( .D(n96), .SI(\MEM[0][1] ), .SE(n191), .CK(Wclk), 
        .Q(\MEM[0][2] ) );
  SDFFQX2M \MEM_reg[0][1]  ( .D(n95), .SI(\MEM[0][0] ), .SE(n192), .CK(Wclk), 
        .Q(\MEM[0][1] ) );
  SDFFQX2M \MEM_reg[0][0]  ( .D(n94), .SI(test_si1), .SE(n193), .CK(Wclk), .Q(
        \MEM[0][0] ) );
  SEDFFX1M \Rdata_reg[7]  ( .D(N31), .SI(n181), .E(n169), .SE(n192), .CK(Rclk), 
        .Q(Rdata[7]), .QN(test_so2) );
  SDFFQX1M \MEM_reg[5][7]  ( .D(n141), .SI(\MEM[5][6] ), .SE(n193), .CK(Wclk), 
        .Q(\MEM[5][7] ) );
  NOR2BX2M U76 ( .AN(Wclken), .B(Wadder[2]), .Y(n85) );
  BUFX2M U77 ( .A(n91), .Y(n168) );
  BUFX2M U78 ( .A(n92), .Y(n167) );
  BUFX2M U79 ( .A(n93), .Y(n166) );
  NAND3X2M U80 ( .A(n178), .B(n179), .C(n90), .Y(n89) );
  NAND3X2M U81 ( .A(n178), .B(n179), .C(n85), .Y(n84) );
  NAND3X2M U82 ( .A(n85), .B(n178), .C(Wadder[1]), .Y(n87) );
  NAND3X2M U83 ( .A(Wadder[0]), .B(n85), .C(Wadder[1]), .Y(n88) );
  NAND3X2M U84 ( .A(n85), .B(n179), .C(Wadder[0]), .Y(n86) );
  OAI2BB2X1M U85 ( .B0(n84), .B1(n170), .A0N(\MEM[0][0] ), .A1N(n84), .Y(n94)
         );
  OAI2BB2X1M U86 ( .B0(n84), .B1(n171), .A0N(\MEM[0][1] ), .A1N(n84), .Y(n95)
         );
  OAI2BB2X1M U87 ( .B0(n84), .B1(n172), .A0N(\MEM[0][2] ), .A1N(n84), .Y(n96)
         );
  OAI2BB2X1M U88 ( .B0(n84), .B1(n173), .A0N(\MEM[0][3] ), .A1N(n84), .Y(n97)
         );
  OAI2BB2X1M U89 ( .B0(n84), .B1(n174), .A0N(\MEM[0][4] ), .A1N(n84), .Y(n98)
         );
  OAI2BB2X1M U90 ( .B0(n84), .B1(n175), .A0N(\MEM[0][5] ), .A1N(n84), .Y(n99)
         );
  OAI2BB2X1M U91 ( .B0(n84), .B1(n176), .A0N(\MEM[0][6] ), .A1N(n84), .Y(n100)
         );
  OAI2BB2X1M U92 ( .B0(n84), .B1(n177), .A0N(\MEM[0][7] ), .A1N(n84), .Y(n101)
         );
  OAI2BB2X1M U93 ( .B0(n170), .B1(n87), .A0N(\MEM[2][0] ), .A1N(n87), .Y(n110)
         );
  OAI2BB2X1M U94 ( .B0(n171), .B1(n87), .A0N(\MEM[2][1] ), .A1N(n87), .Y(n111)
         );
  OAI2BB2X1M U95 ( .B0(n172), .B1(n87), .A0N(\MEM[2][2] ), .A1N(n87), .Y(n112)
         );
  OAI2BB2X1M U96 ( .B0(n173), .B1(n87), .A0N(\MEM[2][3] ), .A1N(n87), .Y(n113)
         );
  OAI2BB2X1M U97 ( .B0(n174), .B1(n87), .A0N(\MEM[2][4] ), .A1N(n87), .Y(n114)
         );
  OAI2BB2X1M U98 ( .B0(n175), .B1(n87), .A0N(\MEM[2][5] ), .A1N(n87), .Y(n115)
         );
  OAI2BB2X1M U99 ( .B0(n176), .B1(n87), .A0N(\MEM[2][6] ), .A1N(n87), .Y(n116)
         );
  OAI2BB2X1M U100 ( .B0(n177), .B1(n87), .A0N(\MEM[2][7] ), .A1N(n87), .Y(n117) );
  OAI2BB2X1M U101 ( .B0(n170), .B1(n88), .A0N(\MEM[3][0] ), .A1N(n88), .Y(n118) );
  OAI2BB2X1M U102 ( .B0(n171), .B1(n88), .A0N(\MEM[3][1] ), .A1N(n88), .Y(n119) );
  OAI2BB2X1M U103 ( .B0(n172), .B1(n88), .A0N(\MEM[3][2] ), .A1N(n88), .Y(n120) );
  OAI2BB2X1M U104 ( .B0(n173), .B1(n88), .A0N(\MEM[3][3] ), .A1N(n88), .Y(n121) );
  OAI2BB2X1M U105 ( .B0(n174), .B1(n88), .A0N(\MEM[3][4] ), .A1N(n88), .Y(n122) );
  OAI2BB2X1M U106 ( .B0(n175), .B1(n88), .A0N(\MEM[3][5] ), .A1N(n88), .Y(n123) );
  OAI2BB2X1M U107 ( .B0(n176), .B1(n88), .A0N(\MEM[3][6] ), .A1N(n88), .Y(n124) );
  OAI2BB2X1M U108 ( .B0(n177), .B1(n88), .A0N(\MEM[3][7] ), .A1N(n88), .Y(n125) );
  OAI2BB2X1M U109 ( .B0(n170), .B1(n86), .A0N(\MEM[1][0] ), .A1N(n86), .Y(n102) );
  OAI2BB2X1M U110 ( .B0(n171), .B1(n86), .A0N(\MEM[1][1] ), .A1N(n86), .Y(n103) );
  OAI2BB2X1M U111 ( .B0(n172), .B1(n86), .A0N(\MEM[1][2] ), .A1N(n86), .Y(n104) );
  OAI2BB2X1M U112 ( .B0(n173), .B1(n86), .A0N(\MEM[1][3] ), .A1N(n86), .Y(n105) );
  OAI2BB2X1M U113 ( .B0(n174), .B1(n86), .A0N(\MEM[1][4] ), .A1N(n86), .Y(n106) );
  OAI2BB2X1M U114 ( .B0(n175), .B1(n86), .A0N(\MEM[1][5] ), .A1N(n86), .Y(n107) );
  OAI2BB2X1M U115 ( .B0(n176), .B1(n86), .A0N(\MEM[1][6] ), .A1N(n86), .Y(n108) );
  OAI2BB2X1M U116 ( .B0(n177), .B1(n86), .A0N(\MEM[1][7] ), .A1N(n86), .Y(n109) );
  OAI2BB2X1M U117 ( .B0(n170), .B1(n89), .A0N(\MEM[4][0] ), .A1N(n89), .Y(n126) );
  OAI2BB2X1M U118 ( .B0(n171), .B1(n89), .A0N(\MEM[4][1] ), .A1N(n89), .Y(n127) );
  OAI2BB2X1M U119 ( .B0(n172), .B1(n89), .A0N(\MEM[4][2] ), .A1N(n89), .Y(n128) );
  OAI2BB2X1M U120 ( .B0(n173), .B1(n89), .A0N(\MEM[4][3] ), .A1N(n89), .Y(n129) );
  OAI2BB2X1M U121 ( .B0(n174), .B1(n89), .A0N(\MEM[4][4] ), .A1N(n89), .Y(n130) );
  OAI2BB2X1M U122 ( .B0(n175), .B1(n89), .A0N(\MEM[4][5] ), .A1N(n89), .Y(n131) );
  OAI2BB2X1M U123 ( .B0(n176), .B1(n89), .A0N(\MEM[4][6] ), .A1N(n89), .Y(n132) );
  OAI2BB2X1M U124 ( .B0(n177), .B1(n89), .A0N(\MEM[4][7] ), .A1N(n89), .Y(n133) );
  OAI2BB2X1M U125 ( .B0(n170), .B1(n168), .A0N(\MEM[5][0] ), .A1N(n168), .Y(
        n134) );
  OAI2BB2X1M U126 ( .B0(n171), .B1(n168), .A0N(\MEM[5][1] ), .A1N(n168), .Y(
        n135) );
  OAI2BB2X1M U127 ( .B0(n172), .B1(n168), .A0N(\MEM[5][2] ), .A1N(n168), .Y(
        n136) );
  OAI2BB2X1M U128 ( .B0(n173), .B1(n168), .A0N(\MEM[5][3] ), .A1N(n168), .Y(
        n137) );
  OAI2BB2X1M U129 ( .B0(n174), .B1(n168), .A0N(\MEM[5][4] ), .A1N(n168), .Y(
        n138) );
  OAI2BB2X1M U130 ( .B0(n175), .B1(n168), .A0N(\MEM[5][5] ), .A1N(n168), .Y(
        n139) );
  OAI2BB2X1M U131 ( .B0(n176), .B1(n168), .A0N(\MEM[5][6] ), .A1N(n168), .Y(
        n140) );
  OAI2BB2X1M U132 ( .B0(n177), .B1(n168), .A0N(\MEM[5][7] ), .A1N(n168), .Y(
        n141) );
  OAI2BB2X1M U133 ( .B0(n170), .B1(n167), .A0N(\MEM[6][0] ), .A1N(n167), .Y(
        n142) );
  OAI2BB2X1M U134 ( .B0(n171), .B1(n167), .A0N(\MEM[6][1] ), .A1N(n167), .Y(
        n143) );
  OAI2BB2X1M U135 ( .B0(n172), .B1(n167), .A0N(\MEM[6][2] ), .A1N(n167), .Y(
        n144) );
  OAI2BB2X1M U136 ( .B0(n173), .B1(n167), .A0N(\MEM[6][3] ), .A1N(n167), .Y(
        n145) );
  OAI2BB2X1M U137 ( .B0(n174), .B1(n167), .A0N(\MEM[6][4] ), .A1N(n167), .Y(
        n146) );
  OAI2BB2X1M U138 ( .B0(n175), .B1(n167), .A0N(\MEM[6][5] ), .A1N(n167), .Y(
        n147) );
  OAI2BB2X1M U139 ( .B0(n176), .B1(n167), .A0N(\MEM[6][6] ), .A1N(n167), .Y(
        n148) );
  OAI2BB2X1M U140 ( .B0(n177), .B1(n167), .A0N(\MEM[6][7] ), .A1N(n167), .Y(
        n149) );
  OAI2BB2X1M U141 ( .B0(n170), .B1(n166), .A0N(\MEM[7][0] ), .A1N(n166), .Y(
        n150) );
  OAI2BB2X1M U142 ( .B0(n171), .B1(n166), .A0N(\MEM[7][1] ), .A1N(n166), .Y(
        n151) );
  OAI2BB2X1M U143 ( .B0(n172), .B1(n166), .A0N(\MEM[7][2] ), .A1N(n166), .Y(
        n152) );
  OAI2BB2X1M U144 ( .B0(n173), .B1(n166), .A0N(\MEM[7][3] ), .A1N(n166), .Y(
        n153) );
  OAI2BB2X1M U145 ( .B0(n174), .B1(n166), .A0N(\MEM[7][4] ), .A1N(n166), .Y(
        n154) );
  OAI2BB2X1M U146 ( .B0(n175), .B1(n166), .A0N(\MEM[7][5] ), .A1N(n166), .Y(
        n155) );
  OAI2BB2X1M U147 ( .B0(n176), .B1(n166), .A0N(\MEM[7][6] ), .A1N(n166), .Y(
        n156) );
  OAI2BB2X1M U148 ( .B0(n177), .B1(n166), .A0N(\MEM[7][7] ), .A1N(n166), .Y(
        n157) );
  AND2X2M U149 ( .A(Wadder[2]), .B(Wclken), .Y(n90) );
  NAND3X2M U150 ( .A(Wadder[0]), .B(n179), .C(n90), .Y(n91) );
  NAND3X2M U151 ( .A(Wadder[1]), .B(n178), .C(n90), .Y(n92) );
  NAND3X2M U152 ( .A(Wadder[1]), .B(Wadder[0]), .C(n90), .Y(n93) );
  INVX2M U153 ( .A(Wadder[1]), .Y(n179) );
  INVX2M U154 ( .A(Wadder[0]), .Y(n178) );
  BUFX4M U155 ( .A(N10), .Y(n165) );
  INVX2M U156 ( .A(Wrdata[0]), .Y(n170) );
  INVX2M U157 ( .A(Wrdata[1]), .Y(n171) );
  INVX2M U158 ( .A(Wrdata[2]), .Y(n172) );
  INVX2M U159 ( .A(Wrdata[3]), .Y(n173) );
  INVX2M U160 ( .A(Wrdata[4]), .Y(n174) );
  INVX2M U161 ( .A(Wrdata[5]), .Y(n175) );
  INVX2M U162 ( .A(Wrdata[6]), .Y(n176) );
  INVX2M U163 ( .A(Wrdata[7]), .Y(n177) );
  MX2X2M U164 ( .A(n76), .B(n75), .S0(N12), .Y(N38) );
  MX4X1M U165 ( .A(\MEM[0][0] ), .B(\MEM[1][0] ), .C(\MEM[2][0] ), .D(
        \MEM[3][0] ), .S0(n165), .S1(N11), .Y(n76) );
  MX4X1M U166 ( .A(\MEM[4][0] ), .B(\MEM[5][0] ), .C(\MEM[6][0] ), .D(
        \MEM[7][0] ), .S0(n165), .S1(N11), .Y(n75) );
  MX2X2M U167 ( .A(n78), .B(n77), .S0(N12), .Y(N37) );
  MX4X1M U168 ( .A(\MEM[0][1] ), .B(\MEM[1][1] ), .C(\MEM[2][1] ), .D(
        \MEM[3][1] ), .S0(n165), .S1(N11), .Y(n78) );
  MX4X1M U169 ( .A(\MEM[4][1] ), .B(\MEM[5][1] ), .C(\MEM[6][1] ), .D(
        \MEM[7][1] ), .S0(n165), .S1(N11), .Y(n77) );
  MX2X2M U170 ( .A(n80), .B(n79), .S0(N12), .Y(N36) );
  MX4X1M U171 ( .A(\MEM[0][2] ), .B(\MEM[1][2] ), .C(\MEM[2][2] ), .D(
        \MEM[3][2] ), .S0(n165), .S1(N11), .Y(n80) );
  MX4X1M U172 ( .A(\MEM[4][2] ), .B(\MEM[5][2] ), .C(\MEM[6][2] ), .D(
        \MEM[7][2] ), .S0(n165), .S1(N11), .Y(n79) );
  MX2X2M U173 ( .A(n82), .B(n81), .S0(N12), .Y(N35) );
  MX4X1M U174 ( .A(\MEM[0][3] ), .B(\MEM[1][3] ), .C(\MEM[2][3] ), .D(
        \MEM[3][3] ), .S0(n165), .S1(N11), .Y(n82) );
  MX4X1M U175 ( .A(\MEM[4][3] ), .B(\MEM[5][3] ), .C(\MEM[6][3] ), .D(
        \MEM[7][3] ), .S0(n165), .S1(N11), .Y(n81) );
  MX2X2M U176 ( .A(n158), .B(n83), .S0(N12), .Y(N34) );
  MX4X1M U177 ( .A(\MEM[0][4] ), .B(\MEM[1][4] ), .C(\MEM[2][4] ), .D(
        \MEM[3][4] ), .S0(n165), .S1(N11), .Y(n158) );
  MX4X1M U178 ( .A(\MEM[4][4] ), .B(\MEM[5][4] ), .C(\MEM[6][4] ), .D(
        \MEM[7][4] ), .S0(n165), .S1(N11), .Y(n83) );
  MX2X2M U179 ( .A(n160), .B(n159), .S0(N12), .Y(N33) );
  MX4X1M U180 ( .A(\MEM[0][5] ), .B(\MEM[1][5] ), .C(\MEM[2][5] ), .D(
        \MEM[3][5] ), .S0(n165), .S1(N11), .Y(n160) );
  MX4X1M U181 ( .A(\MEM[4][5] ), .B(\MEM[5][5] ), .C(\MEM[6][5] ), .D(
        \MEM[7][5] ), .S0(n165), .S1(N11), .Y(n159) );
  MX2X2M U182 ( .A(n162), .B(n161), .S0(N12), .Y(N32) );
  MX4X1M U183 ( .A(\MEM[0][6] ), .B(\MEM[1][6] ), .C(\MEM[2][6] ), .D(
        \MEM[3][6] ), .S0(n165), .S1(N11), .Y(n162) );
  MX4X1M U184 ( .A(\MEM[4][6] ), .B(\MEM[5][6] ), .C(\MEM[6][6] ), .D(
        \MEM[7][6] ), .S0(n165), .S1(N11), .Y(n161) );
  MX2X2M U185 ( .A(n164), .B(n163), .S0(N12), .Y(N31) );
  MX4X1M U186 ( .A(\MEM[0][7] ), .B(\MEM[1][7] ), .C(\MEM[2][7] ), .D(
        \MEM[3][7] ), .S0(n165), .S1(N11), .Y(n164) );
  MX4X1M U187 ( .A(\MEM[4][7] ), .B(\MEM[5][7] ), .C(\MEM[6][7] ), .D(
        \MEM[7][7] ), .S0(n165), .S1(N11), .Y(n163) );
  INVX2M U188 ( .A(Rempty_flag), .Y(n169) );
  DLY1X1M U189 ( .A(test_se), .Y(n191) );
  DLY1X1M U190 ( .A(test_se), .Y(n192) );
  DLY1X1M U191 ( .A(test_se), .Y(n193) );
endmodule


module FIFO_rptr_rempty_00000004_test_1 ( Rinc, Rclk, Rrst, R2q_wptr, Radder, 
        Rempty, Rempty_flag, Rptr, test_si, test_se );
  input [4:0] R2q_wptr;
  output [2:0] Radder;
  output [4:0] Rptr;
  input Rinc, Rclk, Rrst, test_si, test_se;
  output Rempty, Rempty_flag;
  wire   N0, N2, \add_22/carry[4] , \add_22/carry[3] , \add_22/carry[2] ,
         \add_22/carry[1] , n13, n14, n15, n16, n17, n18, n19, n20;
  wire   [4:3] Radder_binary_current;
  wire   [4:0] Radder_binary_next;
  wire   [3:0] Radder_gray_next;

  SDFFSQX2M Rempty_flag_reg ( .D(N2), .SI(Radder_binary_current[4]), .SE(
        test_se), .CK(Rclk), .SN(Rrst), .Q(Rempty_flag) );
  SDFFRQX2M \Radder_binary_current_reg[4]  ( .D(Radder_binary_next[4]), .SI(
        Radder_binary_current[3]), .SE(test_se), .CK(Rclk), .RN(Rrst), .Q(
        Radder_binary_current[4]) );
  SDFFRQX2M \Radder_binary_current_reg[3]  ( .D(Radder_binary_next[3]), .SI(
        Radder[2]), .SE(test_se), .CK(Rclk), .RN(Rrst), .Q(
        Radder_binary_current[3]) );
  SDFFRQX2M \Radder_binary_current_reg[0]  ( .D(Radder_binary_next[0]), .SI(
        test_si), .SE(test_se), .CK(Rclk), .RN(Rrst), .Q(Radder[0]) );
  SDFFSQX2M Rempty_reg ( .D(N2), .SI(Rempty_flag), .SE(test_se), .CK(Rclk), 
        .SN(Rrst), .Q(Rempty) );
  SDFFRQX2M \Radder_binary_current_reg[2]  ( .D(Radder_binary_next[2]), .SI(
        Radder[1]), .SE(test_se), .CK(Rclk), .RN(Rrst), .Q(Radder[2]) );
  SDFFRQX2M \Radder_binary_current_reg[1]  ( .D(Radder_binary_next[1]), .SI(
        Radder[0]), .SE(test_se), .CK(Rclk), .RN(Rrst), .Q(Radder[1]) );
  SDFFRQX2M \Rptr_reg[0]  ( .D(Radder_gray_next[0]), .SI(Rempty), .SE(test_se), 
        .CK(Rclk), .RN(Rrst), .Q(Rptr[0]) );
  SDFFRQX2M \Rptr_reg[1]  ( .D(Radder_gray_next[1]), .SI(Rptr[0]), .SE(test_se), .CK(Rclk), .RN(Rrst), .Q(Rptr[1]) );
  SDFFRQX2M \Rptr_reg[2]  ( .D(Radder_gray_next[2]), .SI(Rptr[1]), .SE(test_se), .CK(Rclk), .RN(Rrst), .Q(Rptr[2]) );
  SDFFRQX2M \Rptr_reg[4]  ( .D(Radder_binary_next[4]), .SI(Rptr[3]), .SE(
        test_se), .CK(Rclk), .RN(Rrst), .Q(Rptr[4]) );
  SDFFRQX2M \Rptr_reg[3]  ( .D(Radder_gray_next[3]), .SI(Rptr[2]), .SE(test_se), .CK(Rclk), .RN(Rrst), .Q(Rptr[3]) );
  CLKXOR2X2M U15 ( .A(Radder_binary_next[2]), .B(Radder_binary_next[1]), .Y(
        Radder_gray_next[1]) );
  CLKXOR2X2M U16 ( .A(Radder_binary_next[4]), .B(Radder_binary_next[3]), .Y(
        Radder_gray_next[3]) );
  CLKXOR2X2M U17 ( .A(Radder_binary_next[3]), .B(Radder_binary_next[2]), .Y(
        Radder_gray_next[2]) );
  CLKXOR2X2M U18 ( .A(Radder_binary_next[1]), .B(Radder_binary_next[0]), .Y(
        Radder_gray_next[0]) );
  NOR2BX2M U19 ( .AN(Rinc), .B(Rempty), .Y(N0) );
  CLKXOR2X2M U20 ( .A(Radder_binary_current[4]), .B(\add_22/carry[4] ), .Y(
        Radder_binary_next[4]) );
  AND2X1M U21 ( .A(\add_22/carry[3] ), .B(Radder_binary_current[3]), .Y(
        \add_22/carry[4] ) );
  CLKXOR2X2M U22 ( .A(Radder_binary_current[3]), .B(\add_22/carry[3] ), .Y(
        Radder_binary_next[3]) );
  AND2X1M U23 ( .A(\add_22/carry[2] ), .B(Radder[2]), .Y(\add_22/carry[3] ) );
  CLKXOR2X2M U24 ( .A(Radder[2]), .B(\add_22/carry[2] ), .Y(
        Radder_binary_next[2]) );
  AND2X1M U25 ( .A(\add_22/carry[1] ), .B(Radder[1]), .Y(\add_22/carry[2] ) );
  CLKXOR2X2M U26 ( .A(Radder[1]), .B(\add_22/carry[1] ), .Y(
        Radder_binary_next[1]) );
  AND2X1M U27 ( .A(Radder[0]), .B(N0), .Y(\add_22/carry[1] ) );
  CLKXOR2X2M U28 ( .A(N0), .B(Radder[0]), .Y(Radder_binary_next[0]) );
  CLKXOR2X2M U29 ( .A(R2q_wptr[2]), .B(Radder_gray_next[2]), .Y(n20) );
  NOR2BX1M U30 ( .AN(R2q_wptr[0]), .B(Radder_gray_next[0]), .Y(n13) );
  OAI2B2X1M U31 ( .A1N(Radder_gray_next[1]), .A0(n13), .B0(R2q_wptr[1]), .B1(
        n13), .Y(n16) );
  NOR2BX1M U32 ( .AN(Radder_gray_next[0]), .B(R2q_wptr[0]), .Y(n14) );
  OAI2B2X1M U33 ( .A1N(R2q_wptr[1]), .A0(n14), .B0(Radder_gray_next[1]), .B1(
        n14), .Y(n15) );
  CLKNAND2X2M U34 ( .A(n16), .B(n15), .Y(n19) );
  CLKXOR2X2M U35 ( .A(R2q_wptr[3]), .B(Radder_gray_next[3]), .Y(n18) );
  CLKXOR2X2M U36 ( .A(R2q_wptr[4]), .B(Radder_binary_next[4]), .Y(n17) );
  NOR4X1M U37 ( .A(n20), .B(n19), .C(n18), .D(n17), .Y(N2) );
endmodule


module BIT_SYNC_00000002_00000005_test_0 ( ASYNC, CLK, RST, SYNC, test_si, 
        test_se );
  input [4:0] ASYNC;
  output [4:0] SYNC;
  input CLK, RST, test_si, test_se;
  wire   \sync_reg[4][0] , \sync_reg[3][0] , \sync_reg[2][0] ,
         \sync_reg[1][0] , \sync_reg[0][0] ;

  SDFFRQX2M \sync_reg_reg[4][1]  ( .D(\sync_reg[4][0] ), .SI(\sync_reg[4][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[4]) );
  SDFFRQX2M \sync_reg_reg[1][1]  ( .D(\sync_reg[1][0] ), .SI(\sync_reg[1][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[1]) );
  SDFFRQX2M \sync_reg_reg[0][1]  ( .D(\sync_reg[0][0] ), .SI(\sync_reg[0][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[0]) );
  SDFFRQX2M \sync_reg_reg[2][1]  ( .D(\sync_reg[2][0] ), .SI(\sync_reg[2][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[2]) );
  SDFFRQX2M \sync_reg_reg[3][1]  ( .D(\sync_reg[3][0] ), .SI(\sync_reg[3][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[3]) );
  SDFFRQX2M \sync_reg_reg[4][0]  ( .D(ASYNC[4]), .SI(SYNC[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[4][0] ) );
  SDFFRQX2M \sync_reg_reg[3][0]  ( .D(ASYNC[3]), .SI(SYNC[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[3][0] ) );
  SDFFRQX2M \sync_reg_reg[2][0]  ( .D(ASYNC[2]), .SI(SYNC[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[2][0] ) );
  SDFFRQX2M \sync_reg_reg[1][0]  ( .D(ASYNC[1]), .SI(SYNC[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[1][0] ) );
  SDFFRQX2M \sync_reg_reg[0][0]  ( .D(ASYNC[0]), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[0][0] ) );
endmodule


module BIT_SYNC_00000002_00000005_test_1 ( ASYNC, CLK, RST, SYNC, test_si, 
        test_se );
  input [4:0] ASYNC;
  output [4:0] SYNC;
  input CLK, RST, test_si, test_se;
  wire   \sync_reg[4][0] , \sync_reg[3][0] , \sync_reg[2][0] ,
         \sync_reg[1][0] , \sync_reg[0][0] ;

  SDFFRQX2M \sync_reg_reg[0][1]  ( .D(\sync_reg[0][0] ), .SI(\sync_reg[0][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[0]) );
  SDFFRQX2M \sync_reg_reg[1][1]  ( .D(\sync_reg[1][0] ), .SI(\sync_reg[1][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[1]) );
  SDFFRQX2M \sync_reg_reg[4][1]  ( .D(\sync_reg[4][0] ), .SI(\sync_reg[4][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[4]) );
  SDFFRQX2M \sync_reg_reg[3][1]  ( .D(\sync_reg[3][0] ), .SI(\sync_reg[3][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[3]) );
  SDFFRQX2M \sync_reg_reg[2][1]  ( .D(\sync_reg[2][0] ), .SI(\sync_reg[2][0] ), 
        .SE(test_se), .CK(CLK), .RN(RST), .Q(SYNC[2]) );
  SDFFRQX2M \sync_reg_reg[4][0]  ( .D(ASYNC[4]), .SI(SYNC[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[4][0] ) );
  SDFFRQX2M \sync_reg_reg[3][0]  ( .D(ASYNC[3]), .SI(SYNC[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[3][0] ) );
  SDFFRQX2M \sync_reg_reg[2][0]  ( .D(ASYNC[2]), .SI(SYNC[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[2][0] ) );
  SDFFRQX2M \sync_reg_reg[1][0]  ( .D(ASYNC[1]), .SI(SYNC[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[1][0] ) );
  SDFFRQX2M \sync_reg_reg[0][0]  ( .D(ASYNC[0]), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(\sync_reg[0][0] ) );
endmodule


module ASYNC_FIFO_00000008_00000008_00000004_00000002_test_1 ( Winc, Wrst, 
        Wclk, Rinc, Rrst, Rclk, Wrdata, Wfull, Rempty, Rdata, test_si2, 
        test_si1, test_so2, test_so1, test_se );
  input [7:0] Wrdata;
  output [7:0] Rdata;
  input Winc, Wrst, Wclk, Rinc, Rrst, Rclk, test_si2, test_si1, test_se;
  output Wfull, Rempty, test_so2, test_so1;
  wire   Wclken_internal, Rempty_flag_internal, n1, n2, n3, n4, n5;
  wire   [4:0] Wq2_rptr_internal;
  wire   [2:0] Wadder_internal;
  wire   [4:0] Wptr_internal;
  wire   [2:0] Radder_internal;
  wire   [4:0] R2q_wptr_internal;
  wire   [4:0] Rptr_internal;
  wire   SYNOPSYS_UNCONNECTED__0;
  assign test_so2 = Wptr_internal[3];

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(Rrst), .Y(n2) );
  INVX2M U3 ( .A(n4), .Y(n3) );
  INVX2M U4 ( .A(Wrst), .Y(n4) );
  FIFO_wprt_wfull_00000004_test_1 FIFO_WPTRFULL ( .Wrst(n3), .Winc(Winc), 
        .Wclk(Wclk), .Wq2_rptr(Wq2_rptr_internal), .Wadder(Wadder_internal), 
        .Wptr({SYNOPSYS_UNCONNECTED__0, Wptr_internal[3:0]}), .Wfull(Wfull), 
        .test_si(Rptr_internal[4]), .test_se(test_se) );
  Comb_logic Clogic ( .Winc(Winc), .Wfull(Wfull), .Wclken(Wclken_internal) );
  FIFO_MEMORY_00000008_00000008_00000004_test_1 FIFO_MEM ( .Wrdata(Wrdata), 
        .Wadder(Wadder_internal), .Wclken(Wclken_internal), .Wclk(Wclk), 
        .Rdata(Rdata), .Radder(Radder_internal), .Rempty_flag(
        Rempty_flag_internal), .Rclk(Rclk), .test_si2(test_si2), .test_si1(
        R2q_wptr_internal[4]), .test_so2(n5), .test_so1(test_so1), .test_se(
        test_se) );
  FIFO_rptr_rempty_00000004_test_1 FIFO_RPTRREMPTY ( .Rinc(Rinc), .Rclk(Rclk), 
        .Rrst(n1), .R2q_wptr(R2q_wptr_internal), .Radder(Radder_internal), 
        .Rempty(Rempty), .Rempty_flag(Rempty_flag_internal), .Rptr(
        Rptr_internal), .test_si(n5), .test_se(test_se) );
  BIT_SYNC_00000002_00000005_test_0 BIT_W2q_rptr ( .ASYNC(Rptr_internal), 
        .CLK(Wclk), .RST(n3), .SYNC(Wq2_rptr_internal), .test_si(test_si1), 
        .test_se(test_se) );
  BIT_SYNC_00000002_00000005_test_1 BIT_r2q_wptr ( .ASYNC({1'b0, 
        Wptr_internal[3:0]}), .CLK(Rclk), .RST(n1), .SYNC(R2q_wptr_internal), 
        .test_si(Wq2_rptr_internal[4]), .test_se(test_se) );
endmodule


module MUX_prescale ( prescale, OUT );
  input [5:0] prescale;
  output [2:0] OUT;
  wire   n1, n2, n3;

  AND2X2M U3 ( .A(n2), .B(n3), .Y(OUT[1]) );
  AND2X2M U4 ( .A(n1), .B(n2), .Y(OUT[2]) );
  OAI21X2M U5 ( .A0(n1), .A1(n3), .B0(n2), .Y(OUT[0]) );
  NOR3BX2M U6 ( .AN(prescale[4]), .B(prescale[3]), .C(prescale[5]), .Y(n3) );
  NOR3BX2M U7 ( .AN(prescale[3]), .B(prescale[4]), .C(prescale[5]), .Y(n1) );
  NOR3X2M U8 ( .A(prescale[2]), .B(prescale[1]), .C(prescale[0]), .Y(n2) );
endmodule


module CLK_gate ( CLK_EN, CLK, GATED_CLK );
  input CLK_EN, CLK;
  output GATED_CLK;


  TLATNCAX12M ICG ( .E(CLK_EN), .CK(CLK), .ECK(GATED_CLK) );
endmodule


module Decoder ( ALU_FUN, ALU_EN, Arith_Enable, Logic_Enable, CMP_Enable, 
        Shift_Enable );
  input [1:0] ALU_FUN;
  input ALU_EN;
  output Arith_Enable, Logic_Enable, CMP_Enable, Shift_Enable;
  wire   n4, n1, n2, n3;

  INVX2M U3 ( .A(ALU_EN), .Y(n1) );
  NOR3X2M U4 ( .A(n2), .B(n1), .C(n3), .Y(Shift_Enable) );
  NOR2X2M U5 ( .A(n2), .B(n4), .Y(CMP_Enable) );
  NAND2X2M U6 ( .A(ALU_EN), .B(n3), .Y(n4) );
  NOR3X2M U7 ( .A(n3), .B(ALU_FUN[1]), .C(n1), .Y(Logic_Enable) );
  NOR2X2M U8 ( .A(ALU_FUN[1]), .B(n4), .Y(Arith_Enable) );
  INVX2M U9 ( .A(ALU_FUN[0]), .Y(n3) );
  INVX2M U10 ( .A(ALU_FUN[1]), .Y(n2) );
endmodule


module ARITHMATIC_UNIT_00000008_00000008_DW_div_uns_0 ( a, b, quotient, 
        remainder, divide_by_0 );
  input [7:0] a;
  input [7:0] b;
  output [7:0] quotient;
  output [7:0] remainder;
  output divide_by_0;
  wire   \u_div/SumTmp[1][0] , \u_div/SumTmp[1][1] , \u_div/SumTmp[1][2] ,
         \u_div/SumTmp[1][3] , \u_div/SumTmp[1][4] , \u_div/SumTmp[1][5] ,
         \u_div/SumTmp[1][6] , \u_div/SumTmp[2][0] , \u_div/SumTmp[2][1] ,
         \u_div/SumTmp[2][2] , \u_div/SumTmp[2][3] , \u_div/SumTmp[2][4] ,
         \u_div/SumTmp[2][5] , \u_div/SumTmp[3][0] , \u_div/SumTmp[3][1] ,
         \u_div/SumTmp[3][2] , \u_div/SumTmp[3][3] , \u_div/SumTmp[3][4] ,
         \u_div/SumTmp[4][0] , \u_div/SumTmp[4][1] , \u_div/SumTmp[4][2] ,
         \u_div/SumTmp[4][3] , \u_div/SumTmp[5][0] , \u_div/SumTmp[5][1] ,
         \u_div/SumTmp[5][2] , \u_div/SumTmp[6][0] , \u_div/SumTmp[6][1] ,
         \u_div/SumTmp[7][0] , \u_div/CryTmp[0][1] , \u_div/CryTmp[0][2] ,
         \u_div/CryTmp[0][3] , \u_div/CryTmp[0][4] , \u_div/CryTmp[0][5] ,
         \u_div/CryTmp[0][6] , \u_div/CryTmp[0][7] , \u_div/CryTmp[1][1] ,
         \u_div/CryTmp[1][2] , \u_div/CryTmp[1][3] , \u_div/CryTmp[1][4] ,
         \u_div/CryTmp[1][5] , \u_div/CryTmp[1][6] , \u_div/CryTmp[1][7] ,
         \u_div/CryTmp[2][1] , \u_div/CryTmp[2][2] , \u_div/CryTmp[2][3] ,
         \u_div/CryTmp[2][4] , \u_div/CryTmp[2][5] , \u_div/CryTmp[2][6] ,
         \u_div/CryTmp[3][1] , \u_div/CryTmp[3][2] , \u_div/CryTmp[3][3] ,
         \u_div/CryTmp[3][4] , \u_div/CryTmp[3][5] , \u_div/CryTmp[4][1] ,
         \u_div/CryTmp[4][2] , \u_div/CryTmp[4][3] , \u_div/CryTmp[4][4] ,
         \u_div/CryTmp[5][1] , \u_div/CryTmp[5][2] , \u_div/CryTmp[5][3] ,
         \u_div/CryTmp[6][1] , \u_div/CryTmp[6][2] , \u_div/CryTmp[7][1] ,
         \u_div/PartRem[1][1] , \u_div/PartRem[1][2] , \u_div/PartRem[1][3] ,
         \u_div/PartRem[1][4] , \u_div/PartRem[1][5] , \u_div/PartRem[1][6] ,
         \u_div/PartRem[1][7] , \u_div/PartRem[2][1] , \u_div/PartRem[2][2] ,
         \u_div/PartRem[2][3] , \u_div/PartRem[2][4] , \u_div/PartRem[2][5] ,
         \u_div/PartRem[2][6] , \u_div/PartRem[3][1] , \u_div/PartRem[3][2] ,
         \u_div/PartRem[3][3] , \u_div/PartRem[3][4] , \u_div/PartRem[3][5] ,
         \u_div/PartRem[4][1] , \u_div/PartRem[4][2] , \u_div/PartRem[4][3] ,
         \u_div/PartRem[4][4] , \u_div/PartRem[5][1] , \u_div/PartRem[5][2] ,
         \u_div/PartRem[5][3] , \u_div/PartRem[6][1] , \u_div/PartRem[6][2] ,
         \u_div/PartRem[7][1] , n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n16, n17, n18, n19;

  ADDFX2M \u_div/u_fa_PartRem_0_6_1  ( .A(\u_div/PartRem[7][1] ), .B(n15), 
        .CI(\u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_1  ( .A(\u_div/PartRem[2][1] ), .B(n15), 
        .CI(\u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), .S(
        \u_div/SumTmp[1][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_1  ( .A(\u_div/PartRem[3][1] ), .B(n15), 
        .CI(\u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), .S(
        \u_div/SumTmp[2][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_1  ( .A(\u_div/PartRem[4][1] ), .B(n15), 
        .CI(\u_div/CryTmp[3][1] ), .CO(\u_div/CryTmp[3][2] ), .S(
        \u_div/SumTmp[3][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(n15), 
        .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), .S(
        \u_div/SumTmp[4][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/PartRem[6][1] ), .B(n15), 
        .CI(\u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), .S(
        \u_div/SumTmp[5][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_6  ( .A(\u_div/PartRem[2][6] ), .B(n10), 
        .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), .S(
        \u_div/SumTmp[1][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_5  ( .A(\u_div/PartRem[3][5] ), .B(n11), 
        .CI(\u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_3  ( .A(\u_div/PartRem[5][3] ), .B(n13), 
        .CI(\u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_2  ( .A(\u_div/PartRem[6][2] ), .B(n14), 
        .CI(\u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_4  ( .A(\u_div/PartRem[4][4] ), .B(n12), 
        .CI(\u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), .S(
        \u_div/SumTmp[3][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(n12), 
        .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(n11), 
        .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(n10), 
        .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_5  ( .A(\u_div/PartRem[2][5] ), .B(n11), 
        .CI(\u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), .S(
        \u_div/SumTmp[1][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/PartRem[1][1] ), .B(n15), 
        .CI(\u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(n14), 
        .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(n13), 
        .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(n12), 
        .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), .S(
        \u_div/SumTmp[1][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_3  ( .A(\u_div/PartRem[2][3] ), .B(n13), 
        .CI(\u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), .S(
        \u_div/SumTmp[1][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_2  ( .A(\u_div/PartRem[2][2] ), .B(n14), 
        .CI(\u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), .S(
        \u_div/SumTmp[1][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_4  ( .A(\u_div/PartRem[3][4] ), .B(n12), 
        .CI(\u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_3  ( .A(\u_div/PartRem[3][3] ), .B(n13), 
        .CI(\u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_2  ( .A(\u_div/PartRem[3][2] ), .B(n14), 
        .CI(\u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), .S(
        \u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_3  ( .A(\u_div/PartRem[4][3] ), .B(n13), 
        .CI(\u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_2  ( .A(\u_div/PartRem[4][2] ), .B(n14), 
        .CI(\u_div/CryTmp[3][2] ), .CO(\u_div/CryTmp[3][3] ), .S(
        \u_div/SumTmp[3][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_2  ( .A(\u_div/PartRem[5][2] ), .B(n14), 
        .CI(\u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(n9), .CI(
        \u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  INVX2M U1 ( .A(b[0]), .Y(n16) );
  XNOR2X2M U2 ( .A(n16), .B(a[6]), .Y(\u_div/SumTmp[6][0] ) );
  XNOR2X2M U3 ( .A(n16), .B(a[7]), .Y(\u_div/SumTmp[7][0] ) );
  XNOR2X2M U4 ( .A(n16), .B(a[5]), .Y(\u_div/SumTmp[5][0] ) );
  XNOR2X2M U5 ( .A(n16), .B(a[4]), .Y(\u_div/SumTmp[4][0] ) );
  XNOR2X2M U6 ( .A(n16), .B(a[3]), .Y(\u_div/SumTmp[3][0] ) );
  XNOR2X2M U7 ( .A(n16), .B(a[2]), .Y(\u_div/SumTmp[2][0] ) );
  XNOR2X2M U8 ( .A(n16), .B(a[1]), .Y(\u_div/SumTmp[1][0] ) );
  OR2X2M U9 ( .A(n16), .B(a[7]), .Y(\u_div/CryTmp[7][1] ) );
  INVX2M U10 ( .A(b[1]), .Y(n15) );
  INVX2M U11 ( .A(b[2]), .Y(n14) );
  INVX2M U12 ( .A(b[3]), .Y(n13) );
  INVX2M U13 ( .A(b[4]), .Y(n12) );
  INVX2M U14 ( .A(b[5]), .Y(n11) );
  INVX2M U15 ( .A(b[6]), .Y(n10) );
  NAND2X2M U16 ( .A(n2), .B(n3), .Y(\u_div/CryTmp[5][1] ) );
  INVX2M U17 ( .A(n16), .Y(n2) );
  INVX2M U18 ( .A(a[5]), .Y(n3) );
  NAND2X2M U19 ( .A(n4), .B(n5), .Y(\u_div/CryTmp[4][1] ) );
  INVX2M U20 ( .A(n16), .Y(n4) );
  INVX2M U21 ( .A(a[4]), .Y(n5) );
  NAND2X2M U22 ( .A(n4), .B(n6), .Y(\u_div/CryTmp[3][1] ) );
  INVX2M U23 ( .A(a[3]), .Y(n6) );
  NAND2X2M U24 ( .A(n2), .B(n7), .Y(\u_div/CryTmp[2][1] ) );
  INVX2M U25 ( .A(a[2]), .Y(n7) );
  NAND2X2M U26 ( .A(n4), .B(n8), .Y(\u_div/CryTmp[1][1] ) );
  INVX2M U27 ( .A(a[1]), .Y(n8) );
  INVX2M U28 ( .A(b[7]), .Y(n9) );
  NAND2X2M U29 ( .A(n2), .B(n1), .Y(\u_div/CryTmp[6][1] ) );
  INVX2M U30 ( .A(a[6]), .Y(n1) );
  OR2X2M U31 ( .A(n16), .B(a[0]), .Y(\u_div/CryTmp[0][1] ) );
  CLKMX2X2M U32 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/SumTmp[1][6] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][7] ) );
  CLKMX2X2M U33 ( .A(\u_div/PartRem[3][5] ), .B(\u_div/SumTmp[2][5] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][6] ) );
  CLKMX2X2M U34 ( .A(\u_div/PartRem[4][4] ), .B(\u_div/SumTmp[3][4] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][5] ) );
  CLKMX2X2M U35 ( .A(\u_div/PartRem[5][3] ), .B(\u_div/SumTmp[4][3] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][4] ) );
  CLKMX2X2M U36 ( .A(\u_div/PartRem[6][2] ), .B(\u_div/SumTmp[5][2] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][3] ) );
  CLKMX2X2M U37 ( .A(\u_div/PartRem[7][1] ), .B(\u_div/SumTmp[6][1] ), .S0(
        quotient[6]), .Y(\u_div/PartRem[6][2] ) );
  CLKMX2X2M U38 ( .A(a[7]), .B(\u_div/SumTmp[7][0] ), .S0(quotient[7]), .Y(
        \u_div/PartRem[7][1] ) );
  CLKMX2X2M U39 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/SumTmp[1][5] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][6] ) );
  CLKMX2X2M U40 ( .A(\u_div/PartRem[3][4] ), .B(\u_div/SumTmp[2][4] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][5] ) );
  CLKMX2X2M U41 ( .A(\u_div/PartRem[4][3] ), .B(\u_div/SumTmp[3][3] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][4] ) );
  CLKMX2X2M U42 ( .A(\u_div/PartRem[5][2] ), .B(\u_div/SumTmp[4][2] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][3] ) );
  CLKMX2X2M U43 ( .A(\u_div/PartRem[6][1] ), .B(\u_div/SumTmp[5][1] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][2] ) );
  CLKMX2X2M U44 ( .A(a[6]), .B(\u_div/SumTmp[6][0] ), .S0(quotient[6]), .Y(
        \u_div/PartRem[6][1] ) );
  CLKMX2X2M U45 ( .A(\u_div/PartRem[2][4] ), .B(\u_div/SumTmp[1][4] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][5] ) );
  CLKMX2X2M U46 ( .A(\u_div/PartRem[3][3] ), .B(\u_div/SumTmp[2][3] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][4] ) );
  CLKMX2X2M U47 ( .A(\u_div/PartRem[4][2] ), .B(\u_div/SumTmp[3][2] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][3] ) );
  CLKMX2X2M U48 ( .A(\u_div/PartRem[5][1] ), .B(\u_div/SumTmp[4][1] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][2] ) );
  CLKMX2X2M U49 ( .A(a[5]), .B(\u_div/SumTmp[5][0] ), .S0(quotient[5]), .Y(
        \u_div/PartRem[5][1] ) );
  CLKMX2X2M U50 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/SumTmp[1][3] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][4] ) );
  CLKMX2X2M U51 ( .A(\u_div/PartRem[3][2] ), .B(\u_div/SumTmp[2][2] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][3] ) );
  CLKMX2X2M U52 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][2] ) );
  CLKMX2X2M U53 ( .A(a[4]), .B(\u_div/SumTmp[4][0] ), .S0(quotient[4]), .Y(
        \u_div/PartRem[4][1] ) );
  CLKMX2X2M U54 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/SumTmp[1][2] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][3] ) );
  CLKMX2X2M U55 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][2] ) );
  CLKMX2X2M U56 ( .A(a[3]), .B(\u_div/SumTmp[3][0] ), .S0(quotient[3]), .Y(
        \u_div/PartRem[3][1] ) );
  CLKMX2X2M U57 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/SumTmp[1][1] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][2] ) );
  CLKMX2X2M U58 ( .A(a[2]), .B(\u_div/SumTmp[2][0] ), .S0(quotient[2]), .Y(
        \u_div/PartRem[2][1] ) );
  CLKMX2X2M U59 ( .A(a[1]), .B(\u_div/SumTmp[1][0] ), .S0(quotient[1]), .Y(
        \u_div/PartRem[1][1] ) );
  AND4X1M U60 ( .A(\u_div/CryTmp[7][1] ), .B(n17), .C(n15), .D(n14), .Y(
        quotient[7]) );
  AND3X1M U61 ( .A(n17), .B(n14), .C(\u_div/CryTmp[6][2] ), .Y(quotient[6]) );
  AND2X1M U62 ( .A(\u_div/CryTmp[5][3] ), .B(n17), .Y(quotient[5]) );
  AND2X1M U63 ( .A(n18), .B(n13), .Y(n17) );
  AND2X1M U64 ( .A(\u_div/CryTmp[4][4] ), .B(n18), .Y(quotient[4]) );
  AND3X1M U65 ( .A(n19), .B(n12), .C(n11), .Y(n18) );
  AND3X1M U66 ( .A(n19), .B(n11), .C(\u_div/CryTmp[3][5] ), .Y(quotient[3]) );
  AND2X1M U67 ( .A(\u_div/CryTmp[2][6] ), .B(n19), .Y(quotient[2]) );
  NOR2X1M U68 ( .A(b[6]), .B(b[7]), .Y(n19) );
  AND2X1M U69 ( .A(\u_div/CryTmp[1][7] ), .B(n9), .Y(quotient[1]) );
endmodule


module ARITHMATIC_UNIT_00000008_00000008_DW01_sub_0 ( A, B, CI, DIFF, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] DIFF;
  input CI;
  output CO;
  wire   n1, n2, n3, n4, n5, n6, n7, n8, n9;
  wire   [8:0] carry;

  XOR3XLM U2_7 ( .A(A[7]), .B(n2), .C(carry[7]), .Y(DIFF[7]) );
  ADDFX2M U2_1 ( .A(A[1]), .B(n8), .CI(carry[1]), .CO(carry[2]), .S(DIFF[1])
         );
  ADDFX2M U2_6 ( .A(A[6]), .B(n3), .CI(carry[6]), .CO(carry[7]), .S(DIFF[6])
         );
  ADDFX2M U2_5 ( .A(A[5]), .B(n4), .CI(carry[5]), .CO(carry[6]), .S(DIFF[5])
         );
  ADDFX2M U2_4 ( .A(A[4]), .B(n5), .CI(carry[4]), .CO(carry[5]), .S(DIFF[4])
         );
  ADDFX2M U2_3 ( .A(A[3]), .B(n6), .CI(carry[3]), .CO(carry[4]), .S(DIFF[3])
         );
  ADDFX2M U2_2 ( .A(A[2]), .B(n7), .CI(carry[2]), .CO(carry[3]), .S(DIFF[2])
         );
  XNOR2X2M U1 ( .A(n9), .B(A[0]), .Y(DIFF[0]) );
  INVX2M U2 ( .A(B[0]), .Y(n9) );
  INVX2M U3 ( .A(A[0]), .Y(n1) );
  INVX2M U4 ( .A(B[2]), .Y(n7) );
  INVX2M U5 ( .A(B[3]), .Y(n6) );
  INVX2M U6 ( .A(B[4]), .Y(n5) );
  INVX2M U7 ( .A(B[5]), .Y(n4) );
  INVX2M U8 ( .A(B[6]), .Y(n3) );
  NAND2X2M U9 ( .A(B[0]), .B(n1), .Y(carry[1]) );
  INVX2M U10 ( .A(B[1]), .Y(n8) );
  INVX2M U11 ( .A(B[7]), .Y(n2) );
endmodule


module ARITHMATIC_UNIT_00000008_00000008_DW01_add_0 ( A, B, CI, SUM, CO );
  input [7:0] A;
  input [7:0] B;
  output [7:0] SUM;
  input CI;
  output CO;
  wire   n1;
  wire   [7:1] carry;

  XOR3XLM U1_7 ( .A(A[7]), .B(B[7]), .C(carry[7]), .Y(SUM[7]) );
  ADDFX2M U1_1 ( .A(A[1]), .B(B[1]), .CI(n1), .CO(carry[2]), .S(SUM[1]) );
  ADDFX2M U1_6 ( .A(A[6]), .B(B[6]), .CI(carry[6]), .CO(carry[7]), .S(SUM[6])
         );
  ADDFX2M U1_5 ( .A(A[5]), .B(B[5]), .CI(carry[5]), .CO(carry[6]), .S(SUM[5])
         );
  ADDFX2M U1_4 ( .A(A[4]), .B(B[4]), .CI(carry[4]), .CO(carry[5]), .S(SUM[4])
         );
  ADDFX2M U1_3 ( .A(A[3]), .B(B[3]), .CI(carry[3]), .CO(carry[4]), .S(SUM[3])
         );
  ADDFX2M U1_2 ( .A(A[2]), .B(B[2]), .CI(carry[2]), .CO(carry[3]), .S(SUM[2])
         );
  AND2X2M U1 ( .A(B[0]), .B(A[0]), .Y(n1) );
  CLKXOR2X2M U2 ( .A(B[0]), .B(A[0]), .Y(SUM[0]) );
endmodule


module ARITHMATIC_UNIT_00000008_00000008_DW02_mult_0 ( A, B, TC, PRODUCT );
  input [7:0] A;
  input [7:0] B;
  output [15:0] PRODUCT;
  input TC;
  wire   \ab[7][0] , \ab[6][1] , \ab[6][0] , \ab[5][2] , \ab[5][1] ,
         \ab[5][0] , \ab[4][3] , \ab[4][2] , \ab[4][1] , \ab[4][0] ,
         \ab[3][4] , \ab[3][3] , \ab[3][2] , \ab[3][1] , \ab[3][0] ,
         \ab[2][5] , \ab[2][4] , \ab[2][3] , \ab[2][2] , \ab[2][1] ,
         \ab[2][0] , \ab[1][6] , \ab[1][5] , \ab[1][4] , \ab[1][3] ,
         \ab[1][2] , \ab[1][1] , \ab[1][0] , \ab[0][7] , \ab[0][6] ,
         \ab[0][5] , \ab[0][4] , \ab[0][3] , \ab[0][2] , \ab[0][1] ,
         \CARRYB[6][0] , \CARRYB[5][1] , \CARRYB[5][0] , \CARRYB[4][2] ,
         \CARRYB[4][1] , \CARRYB[4][0] , \CARRYB[3][3] , \CARRYB[3][2] ,
         \CARRYB[3][1] , \CARRYB[3][0] , \CARRYB[2][4] , \CARRYB[2][3] ,
         \CARRYB[2][2] , \CARRYB[2][1] , \CARRYB[2][0] , \SUMB[6][1] ,
         \SUMB[5][2] , \SUMB[5][1] , \SUMB[4][3] , \SUMB[4][2] , \SUMB[4][1] ,
         \SUMB[3][4] , \SUMB[3][3] , \SUMB[3][2] , \SUMB[3][1] , \SUMB[2][5] ,
         \SUMB[2][4] , \SUMB[2][3] , \SUMB[2][2] , \SUMB[2][1] , \SUMB[1][6] ,
         \SUMB[1][5] , \SUMB[1][4] , \SUMB[1][3] , \SUMB[1][2] , \SUMB[1][1] ,
         n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n17,
         n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29;

  XOR3XLM S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .C(\SUMB[3][4] ), .Y(
        \SUMB[4][3] ) );
  XOR3XLM S2_5_2 ( .A(\ab[5][2] ), .B(\CARRYB[4][2] ), .C(\SUMB[4][3] ), .Y(
        \SUMB[5][2] ) );
  XOR3XLM S2_6_1 ( .A(\ab[6][1] ), .B(\CARRYB[5][1] ), .C(\SUMB[5][2] ), .Y(
        \SUMB[6][1] ) );
  XOR3XLM S2_2_5 ( .A(\ab[2][5] ), .B(n8), .C(\SUMB[1][6] ), .Y(\SUMB[2][5] )
         );
  XOR3XLM S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .C(\SUMB[2][5] ), .Y(
        \SUMB[3][4] ) );
  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(PRODUCT[6]) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(PRODUCT[5]) );
  ADDFX2M S2_5_1 ( .A(\ab[5][1] ), .B(\CARRYB[4][1] ), .CI(\SUMB[4][2] ), .CO(
        \CARRYB[5][1] ), .S(\SUMB[5][1] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(PRODUCT[4]) );
  ADDFX2M S2_4_1 ( .A(\ab[4][1] ), .B(\CARRYB[3][1] ), .CI(\SUMB[3][2] ), .CO(
        \CARRYB[4][1] ), .S(\SUMB[4][1] ) );
  ADDFX2M S2_4_2 ( .A(\ab[4][2] ), .B(\CARRYB[3][2] ), .CI(\SUMB[3][3] ), .CO(
        \CARRYB[4][2] ), .S(\SUMB[4][2] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(PRODUCT[3]) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n7), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(PRODUCT[2]) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n6), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n5), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n4), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n3), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  XOR3XLM S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .C(\SUMB[6][1] ), .Y(
        PRODUCT[7]) );
  AND2X2M U2 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n7) );
  AND2X2M U7 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n8) );
  INVX2M U8 ( .A(\ab[0][6] ), .Y(n14) );
  INVX2M U9 ( .A(\ab[0][5] ), .Y(n13) );
  INVX2M U10 ( .A(\ab[0][4] ), .Y(n12) );
  INVX2M U11 ( .A(\ab[0][3] ), .Y(n11) );
  INVX2M U12 ( .A(\ab[0][2] ), .Y(n10) );
  INVX2M U13 ( .A(\ab[0][1] ), .Y(n9) );
  CLKXOR2X2M U14 ( .A(\ab[1][6] ), .B(\ab[0][7] ), .Y(\SUMB[1][6] ) );
  XNOR2X2M U15 ( .A(\ab[1][0] ), .B(n9), .Y(PRODUCT[1]) );
  XNOR2X2M U16 ( .A(\ab[1][5] ), .B(n14), .Y(\SUMB[1][5] ) );
  XNOR2X2M U17 ( .A(\ab[1][4] ), .B(n13), .Y(\SUMB[1][4] ) );
  XNOR2X2M U18 ( .A(\ab[1][3] ), .B(n12), .Y(\SUMB[1][3] ) );
  XNOR2X2M U19 ( .A(\ab[1][2] ), .B(n11), .Y(\SUMB[1][2] ) );
  XNOR2X2M U20 ( .A(\ab[1][1] ), .B(n10), .Y(\SUMB[1][1] ) );
  NOR2BX2M U21 ( .AN(A[7]), .B(n22), .Y(\ab[7][0] ) );
  INVX2M U22 ( .A(A[1]), .Y(n28) );
  INVX2M U23 ( .A(A[0]), .Y(n29) );
  INVX2M U24 ( .A(B[0]), .Y(n22) );
  INVX2M U25 ( .A(A[2]), .Y(n27) );
  INVX2M U26 ( .A(A[3]), .Y(n26) );
  INVX2M U27 ( .A(B[2]), .Y(n20) );
  INVX2M U28 ( .A(A[4]), .Y(n25) );
  INVX2M U29 ( .A(B[1]), .Y(n21) );
  INVX2M U30 ( .A(A[6]), .Y(n23) );
  INVX2M U31 ( .A(B[3]), .Y(n19) );
  INVX2M U32 ( .A(A[5]), .Y(n24) );
  INVX2M U33 ( .A(B[4]), .Y(n18) );
  INVX2M U34 ( .A(B[6]), .Y(n16) );
  INVX2M U35 ( .A(B[5]), .Y(n17) );
  INVX2M U36 ( .A(B[7]), .Y(n15) );
  NOR2X1M U37 ( .A(n21), .B(n23), .Y(\ab[6][1] ) );
  NOR2X1M U38 ( .A(n22), .B(n23), .Y(\ab[6][0] ) );
  NOR2X1M U39 ( .A(n20), .B(n24), .Y(\ab[5][2] ) );
  NOR2X1M U40 ( .A(n21), .B(n24), .Y(\ab[5][1] ) );
  NOR2X1M U41 ( .A(n22), .B(n24), .Y(\ab[5][0] ) );
  NOR2X1M U42 ( .A(n19), .B(n25), .Y(\ab[4][3] ) );
  NOR2X1M U43 ( .A(n20), .B(n25), .Y(\ab[4][2] ) );
  NOR2X1M U44 ( .A(n21), .B(n25), .Y(\ab[4][1] ) );
  NOR2X1M U45 ( .A(n22), .B(n25), .Y(\ab[4][0] ) );
  NOR2X1M U46 ( .A(n18), .B(n26), .Y(\ab[3][4] ) );
  NOR2X1M U47 ( .A(n19), .B(n26), .Y(\ab[3][3] ) );
  NOR2X1M U48 ( .A(n20), .B(n26), .Y(\ab[3][2] ) );
  NOR2X1M U49 ( .A(n21), .B(n26), .Y(\ab[3][1] ) );
  NOR2X1M U50 ( .A(n22), .B(n26), .Y(\ab[3][0] ) );
  NOR2X1M U51 ( .A(n17), .B(n27), .Y(\ab[2][5] ) );
  NOR2X1M U52 ( .A(n18), .B(n27), .Y(\ab[2][4] ) );
  NOR2X1M U53 ( .A(n19), .B(n27), .Y(\ab[2][3] ) );
  NOR2X1M U54 ( .A(n20), .B(n27), .Y(\ab[2][2] ) );
  NOR2X1M U55 ( .A(n21), .B(n27), .Y(\ab[2][1] ) );
  NOR2X1M U56 ( .A(n22), .B(n27), .Y(\ab[2][0] ) );
  NOR2X1M U57 ( .A(n16), .B(n28), .Y(\ab[1][6] ) );
  NOR2X1M U58 ( .A(n17), .B(n28), .Y(\ab[1][5] ) );
  NOR2X1M U59 ( .A(n18), .B(n28), .Y(\ab[1][4] ) );
  NOR2X1M U60 ( .A(n19), .B(n28), .Y(\ab[1][3] ) );
  NOR2X1M U61 ( .A(n20), .B(n28), .Y(\ab[1][2] ) );
  NOR2X1M U62 ( .A(n21), .B(n28), .Y(\ab[1][1] ) );
  NOR2X1M U63 ( .A(n22), .B(n28), .Y(\ab[1][0] ) );
  NOR2X1M U64 ( .A(n15), .B(n29), .Y(\ab[0][7] ) );
  NOR2X1M U65 ( .A(n16), .B(n29), .Y(\ab[0][6] ) );
  NOR2X1M U66 ( .A(n17), .B(n29), .Y(\ab[0][5] ) );
  NOR2X1M U67 ( .A(n18), .B(n29), .Y(\ab[0][4] ) );
  NOR2X1M U68 ( .A(n19), .B(n29), .Y(\ab[0][3] ) );
  NOR2X1M U69 ( .A(n20), .B(n29), .Y(\ab[0][2] ) );
  NOR2X1M U70 ( .A(n21), .B(n29), .Y(\ab[0][1] ) );
  NOR2X1M U71 ( .A(n22), .B(n29), .Y(PRODUCT[0]) );
endmodule


module ARITHMATIC_UNIT_00000008_00000008_test_1 ( A, B, ALU_FUN, CLK, RST, 
        Arith_Enable, Arith_OUT, Arith_Flag, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Arith_OUT;
  input CLK, RST, Arith_Enable, test_si, test_se;
  output Arith_Flag;
  wire   N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29, N30, N31,
         N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43, N44, N45,
         N46, N47, N48, N49, N58, N59, N60, N61, N62, N63, N64, N65, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n3, n4;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7;

  SDFFRQX2M \Arith_OUT_reg[7]  ( .D(N65), .SI(Arith_OUT[6]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[7]) );
  SDFFRQX2M \Arith_OUT_reg[6]  ( .D(N64), .SI(Arith_OUT[5]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[6]) );
  SDFFRQX2M \Arith_OUT_reg[5]  ( .D(N63), .SI(Arith_OUT[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[5]) );
  SDFFRQX2M \Arith_OUT_reg[4]  ( .D(N62), .SI(Arith_OUT[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[4]) );
  SDFFRQX2M \Arith_OUT_reg[3]  ( .D(N61), .SI(Arith_OUT[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[3]) );
  SDFFRQX2M \Arith_OUT_reg[2]  ( .D(N60), .SI(Arith_OUT[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[2]) );
  SDFFRQX2M \Arith_OUT_reg[1]  ( .D(N59), .SI(Arith_OUT[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_OUT[1]) );
  SDFFRQX2M \Arith_OUT_reg[0]  ( .D(N58), .SI(Arith_Flag), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(Arith_OUT[0]) );
  SDFFRQX2M Arith_Flag_reg ( .D(Arith_Enable), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Arith_Flag) );
  INVX2M U14 ( .A(Arith_Enable), .Y(n3) );
  AOI21X2M U15 ( .A0(n33), .A1(n34), .B0(n3), .Y(N59) );
  AOI22X1M U16 ( .A0(N43), .A1(n19), .B0(N35), .B1(n20), .Y(n34) );
  AOI22X1M U17 ( .A0(N27), .A1(n21), .B0(N19), .B1(n22), .Y(n33) );
  AOI21X2M U18 ( .A0(n31), .A1(n32), .B0(n3), .Y(N60) );
  AOI22X1M U19 ( .A0(N44), .A1(n19), .B0(N36), .B1(n20), .Y(n32) );
  AOI22X1M U20 ( .A0(N28), .A1(n21), .B0(N20), .B1(n22), .Y(n31) );
  AOI21X2M U21 ( .A0(n29), .A1(n30), .B0(n3), .Y(N61) );
  AOI22X1M U22 ( .A0(N45), .A1(n19), .B0(N37), .B1(n20), .Y(n30) );
  AOI22X1M U23 ( .A0(N29), .A1(n21), .B0(N21), .B1(n22), .Y(n29) );
  AOI21X2M U24 ( .A0(n27), .A1(n28), .B0(n3), .Y(N62) );
  AOI22X1M U25 ( .A0(N46), .A1(n19), .B0(N38), .B1(n20), .Y(n28) );
  AOI22X1M U26 ( .A0(N30), .A1(n21), .B0(N22), .B1(n22), .Y(n27) );
  AOI21X2M U27 ( .A0(n35), .A1(n36), .B0(n3), .Y(N58) );
  AOI22X1M U28 ( .A0(N42), .A1(n19), .B0(N34), .B1(n20), .Y(n36) );
  AOI22X1M U29 ( .A0(N26), .A1(n21), .B0(N18), .B1(n22), .Y(n35) );
  AOI21X2M U30 ( .A0(n25), .A1(n26), .B0(n3), .Y(N63) );
  AOI22X1M U31 ( .A0(N47), .A1(n19), .B0(N39), .B1(n20), .Y(n26) );
  AOI22X1M U32 ( .A0(N31), .A1(n21), .B0(N23), .B1(n22), .Y(n25) );
  AOI21X2M U33 ( .A0(n23), .A1(n24), .B0(n3), .Y(N64) );
  AOI22X1M U34 ( .A0(N48), .A1(n19), .B0(N40), .B1(n20), .Y(n24) );
  AOI22X1M U35 ( .A0(N32), .A1(n21), .B0(N24), .B1(n22), .Y(n23) );
  AOI21X2M U36 ( .A0(n17), .A1(n18), .B0(n3), .Y(N65) );
  AOI22X1M U37 ( .A0(N49), .A1(n19), .B0(N41), .B1(n20), .Y(n18) );
  AOI22X1M U38 ( .A0(N33), .A1(n21), .B0(N25), .B1(n22), .Y(n17) );
  NOR2X2M U39 ( .A(n4), .B(ALU_FUN[1]), .Y(n21) );
  NOR2X2M U40 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n22) );
  INVX2M U41 ( .A(ALU_FUN[0]), .Y(n4) );
  AND2X2M U42 ( .A(ALU_FUN[1]), .B(ALU_FUN[0]), .Y(n19) );
  AND2X2M U43 ( .A(ALU_FUN[1]), .B(n4), .Y(n20) );
  ARITHMATIC_UNIT_00000008_00000008_DW_div_uns_0 div_42 ( .a(A), .b(B), 
        .quotient({N49, N48, N47, N46, N45, N44, N43, N42}) );
  ARITHMATIC_UNIT_00000008_00000008_DW01_sub_0 sub_40 ( .A(A), .B(B), .CI(1'b0), .DIFF({N33, N32, N31, N30, N29, N28, N27, N26}) );
  ARITHMATIC_UNIT_00000008_00000008_DW01_add_0 add_39 ( .A(A), .B(B), .CI(1'b0), .SUM({N25, N24, N23, N22, N21, N20, N19, N18}) );
  ARITHMATIC_UNIT_00000008_00000008_DW02_mult_0 mult_41 ( .A(A), .B(B), .TC(
        1'b0), .PRODUCT({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7, N41, N40, N39, N38, 
        N37, N36, N35, N34}) );
endmodule


module LOGIC_UNIT_00000008_00000008_test_1 ( A, B, ALU_FUN, CLK, RST, 
        Logic_Enable, Logic_OUT, Logic_Flag, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Logic_OUT;
  input CLK, RST, Logic_Enable, test_si, test_se;
  output Logic_Flag;
  wire   N56, N57, N58, N59, N60, N61, N62, N63, n25, n26, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52, n10, n11, n12, n13, n14, n15,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n53;

  SDFFRQX2M Logic_Flag_reg ( .D(Logic_Enable), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_Flag) );
  SDFFRQX2M \Logic_OUT_reg[7]  ( .D(N63), .SI(Logic_OUT[6]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[7]) );
  SDFFRQX2M \Logic_OUT_reg[6]  ( .D(N62), .SI(Logic_OUT[5]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[6]) );
  SDFFRQX2M \Logic_OUT_reg[5]  ( .D(N61), .SI(Logic_OUT[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[5]) );
  SDFFRQX2M \Logic_OUT_reg[4]  ( .D(N60), .SI(Logic_OUT[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[4]) );
  SDFFRQX2M \Logic_OUT_reg[3]  ( .D(N59), .SI(Logic_OUT[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[3]) );
  SDFFRQX2M \Logic_OUT_reg[2]  ( .D(N58), .SI(Logic_OUT[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[2]) );
  SDFFRQX2M \Logic_OUT_reg[1]  ( .D(N57), .SI(Logic_OUT[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Logic_OUT[1]) );
  SDFFRQX2M \Logic_OUT_reg[0]  ( .D(N56), .SI(Logic_Flag), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(Logic_OUT[0]) );
  NAND2X2M U12 ( .A(Logic_Enable), .B(n53), .Y(n33) );
  NAND3X2M U13 ( .A(ALU_FUN[0]), .B(n53), .C(Logic_Enable), .Y(n29) );
  OAI221X1M U14 ( .A0(A[6]), .A1(n10), .B0(n18), .B1(n29), .C0(n30), .Y(N62)
         );
  AOI22X1M U15 ( .A0(n31), .A1(n11), .B0(B[6]), .B1(n32), .Y(n30) );
  INVX2M U16 ( .A(B[6]), .Y(n11) );
  OAI21X2M U17 ( .A0(n33), .A1(n18), .B0(n29), .Y(n32) );
  OAI221X1M U18 ( .A0(A[0]), .A1(n10), .B0(n29), .B1(n24), .C0(n50), .Y(N56)
         );
  AOI22X1M U19 ( .A0(n51), .A1(n17), .B0(B[0]), .B1(n52), .Y(n50) );
  INVX2M U20 ( .A(B[0]), .Y(n17) );
  OAI21X2M U21 ( .A0(n33), .A1(n24), .B0(n29), .Y(n52) );
  OAI221X1M U22 ( .A0(A[1]), .A1(n10), .B0(n29), .B1(n23), .C0(n47), .Y(N57)
         );
  AOI22X1M U23 ( .A0(n48), .A1(n16), .B0(B[1]), .B1(n49), .Y(n47) );
  INVX2M U24 ( .A(B[1]), .Y(n16) );
  OAI21X2M U25 ( .A0(n33), .A1(n23), .B0(n29), .Y(n49) );
  OAI221X1M U26 ( .A0(A[2]), .A1(n10), .B0(n29), .B1(n22), .C0(n44), .Y(N58)
         );
  AOI22X1M U27 ( .A0(n45), .A1(n15), .B0(B[2]), .B1(n46), .Y(n44) );
  INVX2M U28 ( .A(B[2]), .Y(n15) );
  OAI21X2M U29 ( .A0(n33), .A1(n22), .B0(n29), .Y(n46) );
  OAI221X1M U30 ( .A0(A[3]), .A1(n10), .B0(n29), .B1(n21), .C0(n41), .Y(N59)
         );
  AOI22X1M U31 ( .A0(n42), .A1(n14), .B0(B[3]), .B1(n43), .Y(n41) );
  INVX2M U32 ( .A(B[3]), .Y(n14) );
  OAI21X2M U33 ( .A0(n33), .A1(n21), .B0(n29), .Y(n43) );
  OAI221X1M U34 ( .A0(A[4]), .A1(n10), .B0(n29), .B1(n20), .C0(n38), .Y(N60)
         );
  AOI22X1M U35 ( .A0(n39), .A1(n13), .B0(B[4]), .B1(n40), .Y(n38) );
  INVX2M U36 ( .A(B[4]), .Y(n13) );
  OAI21X2M U37 ( .A0(n33), .A1(n20), .B0(n29), .Y(n40) );
  OAI221X1M U38 ( .A0(A[5]), .A1(n10), .B0(n29), .B1(n19), .C0(n35), .Y(N61)
         );
  AOI22X1M U39 ( .A0(n36), .A1(n12), .B0(B[5]), .B1(n37), .Y(n35) );
  INVX2M U40 ( .A(B[5]), .Y(n12) );
  OAI21X2M U41 ( .A0(n33), .A1(n19), .B0(n29), .Y(n37) );
  NAND2X2M U42 ( .A(Logic_Enable), .B(ALU_FUN[1]), .Y(n34) );
  OAI21X2M U43 ( .A0(A[6]), .A1(n34), .B0(n10), .Y(n31) );
  OAI21X2M U44 ( .A0(A[1]), .A1(n34), .B0(n10), .Y(n48) );
  OAI21X2M U45 ( .A0(A[0]), .A1(n34), .B0(n10), .Y(n51) );
  OAI21X2M U46 ( .A0(A[2]), .A1(n34), .B0(n10), .Y(n45) );
  OAI21X2M U47 ( .A0(A[3]), .A1(n34), .B0(n10), .Y(n42) );
  OAI21X2M U48 ( .A0(A[4]), .A1(n34), .B0(n10), .Y(n39) );
  OAI21X2M U49 ( .A0(A[5]), .A1(n34), .B0(n10), .Y(n36) );
  INVX2M U50 ( .A(ALU_FUN[1]), .Y(n53) );
  INVX2M U51 ( .A(A[6]), .Y(n18) );
  INVX2M U52 ( .A(A[1]), .Y(n23) );
  INVX2M U53 ( .A(A[0]), .Y(n24) );
  INVX2M U54 ( .A(A[2]), .Y(n22) );
  INVX2M U55 ( .A(A[3]), .Y(n21) );
  INVX2M U56 ( .A(A[4]), .Y(n20) );
  INVX2M U57 ( .A(A[5]), .Y(n19) );
  BUFX2M U58 ( .A(n28), .Y(n10) );
  NAND3BX2M U59 ( .AN(ALU_FUN[0]), .B(ALU_FUN[1]), .C(Logic_Enable), .Y(n28)
         );
  NOR2BX2M U60 ( .AN(Logic_Enable), .B(n25), .Y(N63) );
  XNOR2X2M U61 ( .A(ALU_FUN[1]), .B(n26), .Y(n25) );
  OAI2BB1X2M U62 ( .A0N(ALU_FUN[0]), .A1N(A[7]), .B0(n27), .Y(n26) );
  OAI21X2M U63 ( .A0(ALU_FUN[0]), .A1(A[7]), .B0(B[7]), .Y(n27) );
endmodule


module CMP_UNIT_00000008_00000008_test_1 ( A, B, ALU_FUN, CLK, RST, CMP_Enable, 
        CMP_OUT, CMP_Flag, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] CMP_OUT;
  input CLK, RST, CMP_Enable, test_si, test_se;
  output CMP_Flag;
  wire   N18, N19, N20, N23, N24, n11, n12, n18, n19, n20, n21, n22, n23, n24,
         n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38,
         n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52,
         n53, n54, n55;

  SDFFRQX2M \CMP_OUT_reg[1]  ( .D(N24), .SI(CMP_OUT[0]), .SE(test_se), .CK(CLK), .RN(RST), .Q(CMP_OUT[1]) );
  SDFFRQX2M \CMP_OUT_reg[0]  ( .D(N23), .SI(CMP_Flag), .SE(test_se), .CK(CLK), 
        .RN(RST), .Q(CMP_OUT[0]) );
  SDFFRQX2M CMP_Flag_reg ( .D(CMP_Enable), .SI(test_si), .SE(test_se), .CK(CLK), .RN(RST), .Q(CMP_Flag) );
  INVX2M U24 ( .A(CMP_Enable), .Y(n53) );
  INVX2M U25 ( .A(B[6]), .Y(n52) );
  INVX2M U26 ( .A(A[6]), .Y(n45) );
  INVX2M U27 ( .A(n18), .Y(n48) );
  NOR3X2M U28 ( .A(n53), .B(n12), .C(n55), .Y(N23) );
  AOI22X1M U29 ( .A0(N18), .A1(n54), .B0(ALU_FUN[1]), .B1(N20), .Y(n12) );
  NOR3X2M U30 ( .A(n53), .B(n11), .C(n54), .Y(N24) );
  AOI22X1M U31 ( .A0(N19), .A1(n55), .B0(N20), .B1(ALU_FUN[0]), .Y(n11) );
  INVX2M U32 ( .A(n29), .Y(n50) );
  INVX2M U33 ( .A(ALU_FUN[1]), .Y(n54) );
  INVX2M U34 ( .A(ALU_FUN[0]), .Y(n55) );
  INVX2M U35 ( .A(A[1]), .Y(n44) );
  INVX2M U36 ( .A(A[7]), .Y(n46) );
  INVX2M U37 ( .A(B[0]), .Y(n47) );
  INVX2M U38 ( .A(B[2]), .Y(n49) );
  INVX2M U39 ( .A(B[3]), .Y(n51) );
  NOR2X1M U40 ( .A(n46), .B(B[7]), .Y(n40) );
  NAND2BX1M U41 ( .AN(B[4]), .B(A[4]), .Y(n33) );
  NAND2BX1M U42 ( .AN(A[4]), .B(B[4]), .Y(n22) );
  CLKNAND2X2M U43 ( .A(n33), .B(n22), .Y(n35) );
  NOR2X1M U44 ( .A(n51), .B(A[3]), .Y(n30) );
  NOR2X1M U45 ( .A(n49), .B(A[2]), .Y(n21) );
  NOR2X1M U46 ( .A(n47), .B(A[0]), .Y(n18) );
  CLKNAND2X2M U47 ( .A(A[2]), .B(n49), .Y(n32) );
  NAND2BX1M U48 ( .AN(n21), .B(n32), .Y(n27) );
  AOI21X1M U49 ( .A0(n18), .A1(n44), .B0(B[1]), .Y(n19) );
  AOI211X1M U50 ( .A0(A[1]), .A1(n48), .B0(n27), .C0(n19), .Y(n20) );
  CLKNAND2X2M U51 ( .A(A[3]), .B(n51), .Y(n31) );
  OAI31X1M U52 ( .A0(n30), .A1(n21), .A2(n20), .B0(n31), .Y(n23) );
  NAND2BX1M U53 ( .AN(A[5]), .B(B[5]), .Y(n38) );
  OAI211X1M U54 ( .A0(n35), .A1(n23), .B0(n22), .C0(n38), .Y(n24) );
  NAND2BX1M U55 ( .AN(B[5]), .B(A[5]), .Y(n34) );
  XNOR2X1M U56 ( .A(A[6]), .B(B[6]), .Y(n37) );
  AOI32X1M U57 ( .A0(n24), .A1(n34), .A2(n37), .B0(B[6]), .B1(n45), .Y(n25) );
  CLKNAND2X2M U58 ( .A(B[7]), .B(n46), .Y(n41) );
  OAI21X1M U59 ( .A0(n40), .A1(n25), .B0(n41), .Y(N20) );
  CLKNAND2X2M U60 ( .A(A[0]), .B(n47), .Y(n28) );
  OA21X1M U61 ( .A0(n28), .A1(n44), .B0(B[1]), .Y(n26) );
  AOI211X1M U62 ( .A0(n28), .A1(n44), .B0(n27), .C0(n26), .Y(n29) );
  AOI31X1M U63 ( .A0(n50), .A1(n32), .A2(n31), .B0(n30), .Y(n36) );
  OAI2B11X1M U64 ( .A1N(n36), .A0(n35), .B0(n34), .C0(n33), .Y(n39) );
  AOI32X1M U65 ( .A0(n39), .A1(n38), .A2(n37), .B0(A[6]), .B1(n52), .Y(n42) );
  AOI2B1X1M U66 ( .A1N(n42), .A0(n41), .B0(n40), .Y(n43) );
  CLKINVX1M U67 ( .A(n43), .Y(N19) );
  NOR2X1M U68 ( .A(N20), .B(N19), .Y(N18) );
  INVX2M U3 ( .A(1'b1), .Y(CMP_OUT[2]) );
  INVX2M U5 ( .A(1'b1), .Y(CMP_OUT[3]) );
  INVX2M U7 ( .A(1'b1), .Y(CMP_OUT[4]) );
  INVX2M U9 ( .A(1'b1), .Y(CMP_OUT[5]) );
  INVX2M U11 ( .A(1'b1), .Y(CMP_OUT[6]) );
  INVX2M U13 ( .A(1'b1), .Y(CMP_OUT[7]) );
endmodule


module SHIFT_UNIT_00000008_00000008_test_1 ( A, B, ALU_FUN, CLK, RST, 
        Shift_Enable, Shift_OUT, Shift_Flag, test_si, test_se );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Shift_OUT;
  input CLK, RST, Shift_Enable, test_si, test_se;
  output Shift_Flag;
  wire   N24, N25, N26, N27, N28, N29, N30, N31, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n10, n11,
         n12;

  SDFFRQX2M Shift_Flag_reg ( .D(Shift_Enable), .SI(test_si), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_Flag) );
  SDFFRQX2M \Shift_OUT_reg[7]  ( .D(N31), .SI(Shift_OUT[6]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[7]) );
  SDFFRQX2M \Shift_OUT_reg[6]  ( .D(N30), .SI(Shift_OUT[5]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[6]) );
  SDFFRQX2M \Shift_OUT_reg[5]  ( .D(N29), .SI(Shift_OUT[4]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[5]) );
  SDFFRQX2M \Shift_OUT_reg[4]  ( .D(N28), .SI(Shift_OUT[3]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[4]) );
  SDFFRQX2M \Shift_OUT_reg[3]  ( .D(N27), .SI(Shift_OUT[2]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[3]) );
  SDFFRQX2M \Shift_OUT_reg[2]  ( .D(N26), .SI(Shift_OUT[1]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[2]) );
  SDFFRQX2M \Shift_OUT_reg[1]  ( .D(N25), .SI(Shift_OUT[0]), .SE(test_se), 
        .CK(CLK), .RN(RST), .Q(Shift_OUT[1]) );
  SDFFRQX2M \Shift_OUT_reg[0]  ( .D(N24), .SI(Shift_Flag), .SE(test_se), .CK(
        CLK), .RN(RST), .Q(Shift_OUT[0]) );
  INVX2M U12 ( .A(Shift_Enable), .Y(n10) );
  NOR2X2M U13 ( .A(n11), .B(n12), .Y(n14) );
  NOR2X2M U14 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n19) );
  NOR2X2M U15 ( .A(n11), .B(ALU_FUN[0]), .Y(n18) );
  NOR2X2M U16 ( .A(n12), .B(ALU_FUN[1]), .Y(n15) );
  INVX2M U17 ( .A(ALU_FUN[1]), .Y(n11) );
  INVX2M U18 ( .A(ALU_FUN[0]), .Y(n12) );
  AOI21X2M U19 ( .A0(n28), .A1(n29), .B0(n10), .Y(N25) );
  AOI22X1M U20 ( .A0(B[0]), .A1(n14), .B0(B[2]), .B1(n18), .Y(n29) );
  AOI22X1M U21 ( .A0(A[0]), .A1(n15), .B0(A[2]), .B1(n19), .Y(n28) );
  AOI21X2M U22 ( .A0(n26), .A1(n27), .B0(n10), .Y(N26) );
  AOI22X1M U23 ( .A0(B[1]), .A1(n14), .B0(B[3]), .B1(n18), .Y(n27) );
  AOI22X1M U24 ( .A0(A[1]), .A1(n15), .B0(A[3]), .B1(n19), .Y(n26) );
  AOI21X2M U25 ( .A0(n24), .A1(n25), .B0(n10), .Y(N27) );
  AOI22X1M U26 ( .A0(B[2]), .A1(n14), .B0(B[4]), .B1(n18), .Y(n25) );
  AOI22X1M U27 ( .A0(A[2]), .A1(n15), .B0(A[4]), .B1(n19), .Y(n24) );
  AOI21X2M U28 ( .A0(n22), .A1(n23), .B0(n10), .Y(N28) );
  AOI22X1M U29 ( .A0(B[3]), .A1(n14), .B0(n18), .B1(B[5]), .Y(n23) );
  AOI22X1M U30 ( .A0(A[3]), .A1(n15), .B0(n19), .B1(A[5]), .Y(n22) );
  AOI21X2M U31 ( .A0(n20), .A1(n21), .B0(n10), .Y(N29) );
  AOI22X1M U32 ( .A0(B[4]), .A1(n14), .B0(n18), .B1(B[6]), .Y(n21) );
  AOI22X1M U33 ( .A0(A[4]), .A1(n15), .B0(n19), .B1(A[6]), .Y(n20) );
  AOI21X2M U34 ( .A0(n16), .A1(n17), .B0(n10), .Y(N30) );
  AOI22X1M U35 ( .A0(B[5]), .A1(n14), .B0(B[7]), .B1(n18), .Y(n17) );
  AOI22X1M U36 ( .A0(A[5]), .A1(n15), .B0(A[7]), .B1(n19), .Y(n16) );
  NOR2X2M U37 ( .A(n13), .B(n10), .Y(N31) );
  AOI22X1M U38 ( .A0(B[6]), .A1(n14), .B0(A[6]), .B1(n15), .Y(n13) );
  NOR2X2M U39 ( .A(n30), .B(n10), .Y(N24) );
  AOI22X1M U40 ( .A0(B[1]), .A1(n18), .B0(A[1]), .B1(n19), .Y(n30) );
endmodule


module ALU_MUX_00000008 ( In0, In1, In2, In3, Sel, Out );
  input [7:0] In0;
  input [7:0] In1;
  input [7:0] In2;
  input [7:0] In3;
  input [1:0] Sel;
  output [7:0] Out;
  wire   n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n17, n18, n19, n20, n21, n1;

  NAND2X2M U1 ( .A(n20), .B(n21), .Y(Out[0]) );
  AOI22X1M U2 ( .A0(In1[0]), .A1(n6), .B0(In0[0]), .B1(n7), .Y(n20) );
  NAND2X2M U3 ( .A(n18), .B(n19), .Y(Out[1]) );
  AOI22X1M U4 ( .A0(In1[1]), .A1(n6), .B0(In0[1]), .B1(n7), .Y(n18) );
  NAND2X2M U5 ( .A(n16), .B(n17), .Y(Out[2]) );
  AOI22X1M U6 ( .A0(In3[2]), .A1(n4), .B0(In2[2]), .B1(n5), .Y(n17) );
  NAND2X2M U7 ( .A(n14), .B(n15), .Y(Out[3]) );
  AOI22X1M U8 ( .A0(In3[3]), .A1(n4), .B0(In2[3]), .B1(n5), .Y(n15) );
  NAND2X2M U9 ( .A(n12), .B(n13), .Y(Out[4]) );
  AOI22X1M U10 ( .A0(In3[4]), .A1(n4), .B0(In2[4]), .B1(n5), .Y(n13) );
  NAND2X2M U11 ( .A(n10), .B(n11), .Y(Out[5]) );
  AOI22X1M U12 ( .A0(In3[5]), .A1(n4), .B0(In2[5]), .B1(n5), .Y(n11) );
  NAND2X2M U13 ( .A(n8), .B(n9), .Y(Out[6]) );
  AOI22X1M U14 ( .A0(In3[6]), .A1(n4), .B0(In2[6]), .B1(n5), .Y(n9) );
  NAND2X2M U15 ( .A(n2), .B(n3), .Y(Out[7]) );
  AOI22X1M U16 ( .A0(In3[7]), .A1(n4), .B0(In2[7]), .B1(n5), .Y(n3) );
  AOI22X1M U17 ( .A0(In3[0]), .A1(n4), .B0(In2[0]), .B1(n5), .Y(n21) );
  AOI22X1M U18 ( .A0(In3[1]), .A1(n4), .B0(In2[1]), .B1(n5), .Y(n19) );
  AOI22X1M U19 ( .A0(In1[2]), .A1(n6), .B0(In0[2]), .B1(n7), .Y(n16) );
  AOI22X1M U20 ( .A0(In1[3]), .A1(n6), .B0(In0[3]), .B1(n7), .Y(n14) );
  AOI22X1M U21 ( .A0(In1[4]), .A1(n6), .B0(In0[4]), .B1(n7), .Y(n12) );
  AOI22X1M U22 ( .A0(In1[5]), .A1(n6), .B0(In0[5]), .B1(n7), .Y(n10) );
  AOI22X1M U23 ( .A0(In1[6]), .A1(n6), .B0(In0[6]), .B1(n7), .Y(n8) );
  AOI22X1M U24 ( .A0(In1[7]), .A1(n6), .B0(In0[7]), .B1(n7), .Y(n2) );
  NOR2X2M U25 ( .A(n1), .B(Sel[1]), .Y(n6) );
  NOR2X2M U26 ( .A(Sel[0]), .B(Sel[1]), .Y(n7) );
  AND2X2M U27 ( .A(Sel[1]), .B(Sel[0]), .Y(n4) );
  AND2X2M U28 ( .A(Sel[1]), .B(n1), .Y(n5) );
  INVX2M U29 ( .A(Sel[0]), .Y(n1) );
endmodule


module ALU_MUX_Output_data_width1 ( In0, In1, In2, In3, Sel, Out );
  input [0:0] In0;
  input [0:0] In1;
  input [0:0] In2;
  input [0:0] In3;
  input [1:0] Sel;
  output [0:0] Out;
  wire   n2, n3, n1;

  OAI2B2X1M U1 ( .A1N(Sel[1]), .A0(n2), .B0(Sel[1]), .B1(n3), .Y(Out[0]) );
  AOI22X1M U2 ( .A0(In2[0]), .A1(n1), .B0(In3[0]), .B1(Sel[0]), .Y(n2) );
  AOI22X1M U3 ( .A0(In0[0]), .A1(n1), .B0(Sel[0]), .B1(In1[0]), .Y(n3) );
  INVX2M U4 ( .A(Sel[0]), .Y(n1) );
endmodule


module ALU_00000008_00000008_test_1 ( A, B, ALU_FUN, CLK, RST, ALU_EN, ALU_OUT, 
        OUT_VALID, test_si, test_so, test_se );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [7:0] ALU_OUT;
  input CLK, RST, ALU_EN, test_si, test_se;
  output OUT_VALID, test_so;
  wire   Arith_Enable_internal, Logic_Enable_internal, CMP_Enable_internal,
         Shift_Enable_internal, Arith_Flag_internal, Logic_Flag_internal,
         CMP_Flag_internal, Shift_Flag_internal, n1, n2;
  wire   [7:0] Arith_out_internal;
  wire   [7:0] Logic_out_internal;
  wire   [7:0] CMP_out_internal;
  wire   [7:0] Shift_out_internal;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5;
  assign test_so = Shift_out_internal[7];

  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
  Decoder D1 ( .ALU_FUN(ALU_FUN[3:2]), .ALU_EN(ALU_EN), .Arith_Enable(
        Arith_Enable_internal), .Logic_Enable(Logic_Enable_internal), 
        .CMP_Enable(CMP_Enable_internal), .Shift_Enable(Shift_Enable_internal)
         );
  ARITHMATIC_UNIT_00000008_00000008_test_1 ARU1 ( .A(A), .B(B), .ALU_FUN(
        ALU_FUN[1:0]), .CLK(CLK), .RST(n1), .Arith_Enable(
        Arith_Enable_internal), .Arith_OUT(Arith_out_internal), .Arith_Flag(
        Arith_Flag_internal), .test_si(test_si), .test_se(test_se) );
  LOGIC_UNIT_00000008_00000008_test_1 LU1 ( .A(A), .B(B), .ALU_FUN(
        ALU_FUN[1:0]), .CLK(CLK), .RST(n1), .Logic_Enable(
        Logic_Enable_internal), .Logic_OUT(Logic_out_internal), .Logic_Flag(
        Logic_Flag_internal), .test_si(CMP_out_internal[1]), .test_se(test_se)
         );
  CMP_UNIT_00000008_00000008_test_1 CMPU1 ( .A(A), .B(B), .ALU_FUN(
        ALU_FUN[1:0]), .CLK(CLK), .RST(n1), .CMP_Enable(CMP_Enable_internal), 
        .CMP_OUT({SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        CMP_out_internal[1:0]}), .CMP_Flag(CMP_Flag_internal), .test_si(
        Arith_out_internal[7]), .test_se(test_se) );
  SHIFT_UNIT_00000008_00000008_test_1 SHU1 ( .A(A), .B(B), .ALU_FUN(
        ALU_FUN[1:0]), .CLK(CLK), .RST(n1), .Shift_Enable(
        Shift_Enable_internal), .Shift_OUT(Shift_out_internal), .Shift_Flag(
        Shift_Flag_internal), .test_si(Logic_out_internal[7]), .test_se(
        test_se) );
  ALU_MUX_00000008 ALU_OUT_MUX ( .In0(Arith_out_internal), .In1(
        Logic_out_internal), .In2({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        CMP_out_internal[1:0]}), .In3(Shift_out_internal), .Sel(ALU_FUN[3:2]), 
        .Out(ALU_OUT) );
  ALU_MUX_Output_data_width1 OUT_VALID_MUX ( .In0(Arith_Flag_internal), .In1(
        Logic_Flag_internal), .In2(CMP_Flag_internal), .In3(
        Shift_Flag_internal), .Sel(ALU_FUN[3:2]), .Out(OUT_VALID) );
endmodule


module Register_file_00000008_00000004_test_1 ( WrData, Address, WrEn, RdEn, 
        CLK, RST, RdData, RdData_valid, REG0, REG1, REG2, REG3, test_si3, 
        test_si2, test_si1, test_so2, test_so1, test_se );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input WrEn, RdEn, CLK, RST, test_si3, test_si2, test_si1, test_se;
  output RdData_valid, test_so2, test_so1;
  wire   N11, N12, N13, N14, \Regfile[15][7] , \Regfile[15][6] ,
         \Regfile[15][5] , \Regfile[15][4] , \Regfile[15][3] ,
         \Regfile[15][2] , \Regfile[15][1] , \Regfile[15][0] ,
         \Regfile[14][7] , \Regfile[14][6] , \Regfile[14][5] ,
         \Regfile[14][4] , \Regfile[14][3] , \Regfile[14][2] ,
         \Regfile[14][1] , \Regfile[14][0] , \Regfile[13][7] ,
         \Regfile[13][6] , \Regfile[13][5] , \Regfile[13][4] ,
         \Regfile[13][3] , \Regfile[13][2] , \Regfile[13][1] ,
         \Regfile[13][0] , \Regfile[12][7] , \Regfile[12][6] ,
         \Regfile[12][5] , \Regfile[12][4] , \Regfile[12][3] ,
         \Regfile[12][2] , \Regfile[12][1] , \Regfile[12][0] ,
         \Regfile[11][7] , \Regfile[11][6] , \Regfile[11][5] ,
         \Regfile[11][4] , \Regfile[11][3] , \Regfile[11][2] ,
         \Regfile[11][1] , \Regfile[11][0] , \Regfile[10][7] ,
         \Regfile[10][6] , \Regfile[10][5] , \Regfile[10][4] ,
         \Regfile[10][3] , \Regfile[10][2] , \Regfile[10][1] ,
         \Regfile[10][0] , \Regfile[9][7] , \Regfile[9][6] , \Regfile[9][5] ,
         \Regfile[9][4] , \Regfile[9][3] , \Regfile[9][2] , \Regfile[9][1] ,
         \Regfile[9][0] , \Regfile[8][7] , \Regfile[8][6] , \Regfile[8][5] ,
         \Regfile[8][4] , \Regfile[8][3] , \Regfile[8][2] , \Regfile[8][1] ,
         \Regfile[8][0] , \Regfile[7][7] , \Regfile[7][6] , \Regfile[7][5] ,
         \Regfile[7][4] , \Regfile[7][3] , \Regfile[7][2] , \Regfile[7][1] ,
         \Regfile[7][0] , \Regfile[6][7] , \Regfile[6][6] , \Regfile[6][5] ,
         \Regfile[6][4] , \Regfile[6][3] , \Regfile[6][2] , \Regfile[6][1] ,
         \Regfile[6][0] , \Regfile[5][7] , \Regfile[5][6] , \Regfile[5][5] ,
         \Regfile[5][4] , \Regfile[5][3] , \Regfile[5][2] , \Regfile[5][1] ,
         \Regfile[5][0] , \Regfile[4][7] , \Regfile[4][6] , \Regfile[4][5] ,
         \Regfile[4][4] , \Regfile[4][3] , \Regfile[4][2] , \Regfile[4][1] ,
         \Regfile[4][0] , N35, N36, N37, N38, N39, N40, N41, N42, n151, n152,
         n153, n154, n155, n156, n157, n158, n159, n160, n161, n162, n163,
         n164, n165, n166, n167, n168, n169, n170, n171, n172, n173, n174,
         n175, n176, n177, n178, n179, n180, n181, n182, n183, n184, n185,
         n186, n187, n188, n189, n190, n191, n192, n193, n194, n195, n196,
         n197, n198, n199, n200, n201, n202, n203, n204, n205, n206, n207,
         n208, n209, n210, n211, n212, n213, n214, n215, n216, n217, n218,
         n219, n220, n221, n222, n223, n224, n225, n226, n227, n228, n229,
         n230, n231, n232, n233, n234, n235, n236, n237, n238, n239, n240,
         n241, n242, n243, n244, n245, n246, n247, n248, n249, n250, n251,
         n252, n253, n254, n255, n256, n257, n258, n259, n260, n261, n262,
         n263, n264, n265, n266, n267, n268, n269, n270, n271, n272, n273,
         n274, n275, n276, n277, n278, n279, n280, n281, n282, n283, n284,
         n285, n286, n287, n288, n289, n290, n291, n292, n293, n294, n295,
         n296, n297, n298, n299, n300, n301, n302, n303, n304, n305, n306,
         n307, n308, n309, n310, n311, n312, n313, n314, n138, n139, n140,
         n141, n142, n143, n144, n145, n146, n147, n148, n149, n150, n315,
         n316, n317, n318, n319, n320, n321, n322, n323, n324, n325, n326,
         n327, n328, n329, n330, n331, n332, n333, n334, n335, n336, n337,
         n338, n339, n340, n341, n342, n343, n344, n345, n346, n347, n348,
         n349, n350, n351, n352, n353, n354, n355, n356, n357, n358, n359,
         n360, n361, n362, n363, n364, n365, n366, n371, n372, n373, n374;
  assign N11 = Address[0];
  assign N12 = Address[1];
  assign N13 = Address[2];
  assign N14 = Address[3];
  assign test_so2 = \Regfile[15][7] ;
  assign test_so1 = \Regfile[10][4] ;

  SDFFRQX2M \RdData_reg[7]  ( .D(n314), .SI(RdData[6]), .SE(n373), .CK(CLK), 
        .RN(n341), .Q(RdData[7]) );
  SDFFRQX2M \RdData_reg[6]  ( .D(n313), .SI(RdData[5]), .SE(n372), .CK(CLK), 
        .RN(n350), .Q(RdData[6]) );
  SDFFRQX2M \RdData_reg[5]  ( .D(n312), .SI(RdData[4]), .SE(n371), .CK(CLK), 
        .RN(n350), .Q(RdData[5]) );
  SDFFRQX2M \RdData_reg[4]  ( .D(n311), .SI(RdData[3]), .SE(n374), .CK(CLK), 
        .RN(n350), .Q(RdData[4]) );
  SDFFRQX2M \RdData_reg[3]  ( .D(n310), .SI(RdData[2]), .SE(n373), .CK(CLK), 
        .RN(n350), .Q(RdData[3]) );
  SDFFRQX2M \RdData_reg[2]  ( .D(n309), .SI(RdData[1]), .SE(n372), .CK(CLK), 
        .RN(n350), .Q(RdData[2]) );
  SDFFRQX2M \RdData_reg[1]  ( .D(n308), .SI(RdData[0]), .SE(n371), .CK(CLK), 
        .RN(n350), .Q(RdData[1]) );
  SDFFRQX2M \RdData_reg[0]  ( .D(n307), .SI(test_si1), .SE(n374), .CK(CLK), 
        .RN(n350), .Q(RdData[0]) );
  SDFFRQX2M \Regfile_reg[13][7]  ( .D(n289), .SI(\Regfile[13][6] ), .SE(n373), 
        .CK(CLK), .RN(n349), .Q(\Regfile[13][7] ) );
  SDFFRQX2M \Regfile_reg[13][6]  ( .D(n288), .SI(\Regfile[13][5] ), .SE(n372), 
        .CK(CLK), .RN(n349), .Q(\Regfile[13][6] ) );
  SDFFRQX2M \Regfile_reg[13][5]  ( .D(n287), .SI(\Regfile[13][4] ), .SE(n371), 
        .CK(CLK), .RN(n348), .Q(\Regfile[13][5] ) );
  SDFFRQX2M \Regfile_reg[13][4]  ( .D(n286), .SI(\Regfile[13][3] ), .SE(n374), 
        .CK(CLK), .RN(n348), .Q(\Regfile[13][4] ) );
  SDFFRQX2M \Regfile_reg[13][3]  ( .D(n285), .SI(\Regfile[13][2] ), .SE(n373), 
        .CK(CLK), .RN(n348), .Q(\Regfile[13][3] ) );
  SDFFRQX2M \Regfile_reg[13][2]  ( .D(n284), .SI(\Regfile[13][1] ), .SE(n372), 
        .CK(CLK), .RN(n348), .Q(\Regfile[13][2] ) );
  SDFFRQX2M \Regfile_reg[13][1]  ( .D(n283), .SI(\Regfile[13][0] ), .SE(n371), 
        .CK(CLK), .RN(n348), .Q(\Regfile[13][1] ) );
  SDFFRQX2M \Regfile_reg[13][0]  ( .D(n282), .SI(\Regfile[12][7] ), .SE(n374), 
        .CK(CLK), .RN(n348), .Q(\Regfile[13][0] ) );
  SDFFRQX2M \Regfile_reg[9][7]  ( .D(n257), .SI(\Regfile[9][6] ), .SE(n373), 
        .CK(CLK), .RN(n346), .Q(\Regfile[9][7] ) );
  SDFFRQX2M \Regfile_reg[9][6]  ( .D(n256), .SI(\Regfile[9][5] ), .SE(n372), 
        .CK(CLK), .RN(n346), .Q(\Regfile[9][6] ) );
  SDFFRQX2M \Regfile_reg[9][5]  ( .D(n255), .SI(\Regfile[9][4] ), .SE(n371), 
        .CK(CLK), .RN(n346), .Q(\Regfile[9][5] ) );
  SDFFRQX2M \Regfile_reg[9][4]  ( .D(n254), .SI(\Regfile[9][3] ), .SE(n374), 
        .CK(CLK), .RN(n346), .Q(\Regfile[9][4] ) );
  SDFFRQX2M \Regfile_reg[9][3]  ( .D(n253), .SI(\Regfile[9][2] ), .SE(n373), 
        .CK(CLK), .RN(n346), .Q(\Regfile[9][3] ) );
  SDFFRQX2M \Regfile_reg[9][2]  ( .D(n252), .SI(\Regfile[9][1] ), .SE(n372), 
        .CK(CLK), .RN(n346), .Q(\Regfile[9][2] ) );
  SDFFRQX2M \Regfile_reg[9][1]  ( .D(n251), .SI(\Regfile[9][0] ), .SE(n371), 
        .CK(CLK), .RN(n346), .Q(\Regfile[9][1] ) );
  SDFFRQX2M \Regfile_reg[9][0]  ( .D(n250), .SI(\Regfile[8][7] ), .SE(n374), 
        .CK(CLK), .RN(n346), .Q(\Regfile[9][0] ) );
  SDFFRQX2M \Regfile_reg[5][7]  ( .D(n225), .SI(\Regfile[5][6] ), .SE(n373), 
        .CK(CLK), .RN(n344), .Q(\Regfile[5][7] ) );
  SDFFRQX2M \Regfile_reg[5][6]  ( .D(n224), .SI(\Regfile[5][5] ), .SE(n372), 
        .CK(CLK), .RN(n344), .Q(\Regfile[5][6] ) );
  SDFFRQX2M \Regfile_reg[5][5]  ( .D(n223), .SI(\Regfile[5][4] ), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(\Regfile[5][5] ) );
  SDFFRQX2M \Regfile_reg[5][4]  ( .D(n222), .SI(\Regfile[5][3] ), .SE(n374), 
        .CK(CLK), .RN(n344), .Q(\Regfile[5][4] ) );
  SDFFRQX2M \Regfile_reg[5][3]  ( .D(n221), .SI(\Regfile[5][2] ), .SE(n373), 
        .CK(CLK), .RN(n344), .Q(\Regfile[5][3] ) );
  SDFFRQX2M \Regfile_reg[5][2]  ( .D(n220), .SI(\Regfile[5][1] ), .SE(n372), 
        .CK(CLK), .RN(n344), .Q(\Regfile[5][2] ) );
  SDFFRQX2M \Regfile_reg[5][1]  ( .D(n219), .SI(\Regfile[5][0] ), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(\Regfile[5][1] ) );
  SDFFRQX2M \Regfile_reg[5][0]  ( .D(n218), .SI(\Regfile[4][7] ), .SE(n374), 
        .CK(CLK), .RN(n343), .Q(\Regfile[5][0] ) );
  SDFFRQX2M \Regfile_reg[15][7]  ( .D(n305), .SI(\Regfile[15][6] ), .SE(n373), 
        .CK(CLK), .RN(n350), .Q(\Regfile[15][7] ) );
  SDFFRQX2M \Regfile_reg[15][6]  ( .D(n304), .SI(\Regfile[15][5] ), .SE(n372), 
        .CK(CLK), .RN(n350), .Q(\Regfile[15][6] ) );
  SDFFRQX2M \Regfile_reg[15][5]  ( .D(n303), .SI(\Regfile[15][4] ), .SE(n371), 
        .CK(CLK), .RN(n350), .Q(\Regfile[15][5] ) );
  SDFFRQX2M \Regfile_reg[15][4]  ( .D(n302), .SI(\Regfile[15][3] ), .SE(n374), 
        .CK(CLK), .RN(n350), .Q(\Regfile[15][4] ) );
  SDFFRQX2M \Regfile_reg[15][3]  ( .D(n301), .SI(\Regfile[15][2] ), .SE(n373), 
        .CK(CLK), .RN(n349), .Q(\Regfile[15][3] ) );
  SDFFRQX2M \Regfile_reg[15][2]  ( .D(n300), .SI(\Regfile[15][1] ), .SE(n372), 
        .CK(CLK), .RN(n349), .Q(\Regfile[15][2] ) );
  SDFFRQX2M \Regfile_reg[15][1]  ( .D(n299), .SI(\Regfile[15][0] ), .SE(n371), 
        .CK(CLK), .RN(n349), .Q(\Regfile[15][1] ) );
  SDFFRQX2M \Regfile_reg[15][0]  ( .D(n298), .SI(\Regfile[14][7] ), .SE(n374), 
        .CK(CLK), .RN(n349), .Q(\Regfile[15][0] ) );
  SDFFRQX2M \Regfile_reg[11][7]  ( .D(n273), .SI(\Regfile[11][6] ), .SE(n373), 
        .CK(CLK), .RN(n347), .Q(\Regfile[11][7] ) );
  SDFFRQX2M \Regfile_reg[11][6]  ( .D(n272), .SI(\Regfile[11][5] ), .SE(n372), 
        .CK(CLK), .RN(n347), .Q(\Regfile[11][6] ) );
  SDFFRQX2M \Regfile_reg[11][5]  ( .D(n271), .SI(\Regfile[11][4] ), .SE(n371), 
        .CK(CLK), .RN(n347), .Q(\Regfile[11][5] ) );
  SDFFRQX2M \Regfile_reg[11][4]  ( .D(n270), .SI(\Regfile[11][3] ), .SE(n374), 
        .CK(CLK), .RN(n347), .Q(\Regfile[11][4] ) );
  SDFFRQX2M \Regfile_reg[11][3]  ( .D(n269), .SI(\Regfile[11][2] ), .SE(n373), 
        .CK(CLK), .RN(n347), .Q(\Regfile[11][3] ) );
  SDFFRQX2M \Regfile_reg[11][2]  ( .D(n268), .SI(\Regfile[11][1] ), .SE(n372), 
        .CK(CLK), .RN(n347), .Q(\Regfile[11][2] ) );
  SDFFRQX2M \Regfile_reg[11][1]  ( .D(n267), .SI(\Regfile[11][0] ), .SE(n371), 
        .CK(CLK), .RN(n347), .Q(\Regfile[11][1] ) );
  SDFFRQX2M \Regfile_reg[11][0]  ( .D(n266), .SI(\Regfile[10][7] ), .SE(n374), 
        .CK(CLK), .RN(n347), .Q(\Regfile[11][0] ) );
  SDFFRQX2M \Regfile_reg[7][7]  ( .D(n241), .SI(\Regfile[7][6] ), .SE(n373), 
        .CK(CLK), .RN(n345), .Q(\Regfile[7][7] ) );
  SDFFRQX2M \Regfile_reg[7][6]  ( .D(n240), .SI(\Regfile[7][5] ), .SE(n372), 
        .CK(CLK), .RN(n345), .Q(\Regfile[7][6] ) );
  SDFFRQX2M \Regfile_reg[7][5]  ( .D(n239), .SI(\Regfile[7][4] ), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(\Regfile[7][5] ) );
  SDFFRQX2M \Regfile_reg[7][4]  ( .D(n238), .SI(\Regfile[7][3] ), .SE(n374), 
        .CK(CLK), .RN(n345), .Q(\Regfile[7][4] ) );
  SDFFRQX2M \Regfile_reg[7][3]  ( .D(n237), .SI(\Regfile[7][2] ), .SE(n373), 
        .CK(CLK), .RN(n345), .Q(\Regfile[7][3] ) );
  SDFFRQX2M \Regfile_reg[7][2]  ( .D(n236), .SI(\Regfile[7][1] ), .SE(n372), 
        .CK(CLK), .RN(n345), .Q(\Regfile[7][2] ) );
  SDFFRQX2M \Regfile_reg[7][1]  ( .D(n235), .SI(\Regfile[7][0] ), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(\Regfile[7][1] ) );
  SDFFRQX2M \Regfile_reg[7][0]  ( .D(n234), .SI(\Regfile[6][7] ), .SE(n374), 
        .CK(CLK), .RN(n345), .Q(\Regfile[7][0] ) );
  SDFFRQX2M \Regfile_reg[14][7]  ( .D(n297), .SI(\Regfile[14][6] ), .SE(n373), 
        .CK(CLK), .RN(n349), .Q(\Regfile[14][7] ) );
  SDFFRQX2M \Regfile_reg[14][6]  ( .D(n296), .SI(\Regfile[14][5] ), .SE(n372), 
        .CK(CLK), .RN(n349), .Q(\Regfile[14][6] ) );
  SDFFRQX2M \Regfile_reg[14][5]  ( .D(n295), .SI(\Regfile[14][4] ), .SE(n371), 
        .CK(CLK), .RN(n349), .Q(\Regfile[14][5] ) );
  SDFFRQX2M \Regfile_reg[14][4]  ( .D(n294), .SI(\Regfile[14][3] ), .SE(n374), 
        .CK(CLK), .RN(n349), .Q(\Regfile[14][4] ) );
  SDFFRQX2M \Regfile_reg[14][3]  ( .D(n293), .SI(\Regfile[14][2] ), .SE(n373), 
        .CK(CLK), .RN(n349), .Q(\Regfile[14][3] ) );
  SDFFRQX2M \Regfile_reg[14][2]  ( .D(n292), .SI(\Regfile[14][1] ), .SE(n372), 
        .CK(CLK), .RN(n349), .Q(\Regfile[14][2] ) );
  SDFFRQX2M \Regfile_reg[14][1]  ( .D(n291), .SI(\Regfile[14][0] ), .SE(n371), 
        .CK(CLK), .RN(n349), .Q(\Regfile[14][1] ) );
  SDFFRQX2M \Regfile_reg[14][0]  ( .D(n290), .SI(\Regfile[13][7] ), .SE(n374), 
        .CK(CLK), .RN(n349), .Q(\Regfile[14][0] ) );
  SDFFRQX2M \Regfile_reg[10][7]  ( .D(n265), .SI(\Regfile[10][6] ), .SE(n373), 
        .CK(CLK), .RN(n347), .Q(\Regfile[10][7] ) );
  SDFFRQX2M \Regfile_reg[10][6]  ( .D(n264), .SI(\Regfile[10][5] ), .SE(n372), 
        .CK(CLK), .RN(n347), .Q(\Regfile[10][6] ) );
  SDFFRQX2M \Regfile_reg[10][5]  ( .D(n263), .SI(test_si3), .SE(n371), .CK(CLK), .RN(n347), .Q(\Regfile[10][5] ) );
  SDFFRQX2M \Regfile_reg[10][4]  ( .D(n262), .SI(\Regfile[10][3] ), .SE(n374), 
        .CK(CLK), .RN(n347), .Q(\Regfile[10][4] ) );
  SDFFRQX2M \Regfile_reg[10][3]  ( .D(n261), .SI(\Regfile[10][2] ), .SE(n373), 
        .CK(CLK), .RN(n347), .Q(\Regfile[10][3] ) );
  SDFFRQX2M \Regfile_reg[10][2]  ( .D(n260), .SI(\Regfile[10][1] ), .SE(n372), 
        .CK(CLK), .RN(n347), .Q(\Regfile[10][2] ) );
  SDFFRQX2M \Regfile_reg[10][1]  ( .D(n259), .SI(\Regfile[10][0] ), .SE(n371), 
        .CK(CLK), .RN(n346), .Q(\Regfile[10][1] ) );
  SDFFRQX2M \Regfile_reg[10][0]  ( .D(n258), .SI(\Regfile[9][7] ), .SE(n374), 
        .CK(CLK), .RN(n346), .Q(\Regfile[10][0] ) );
  SDFFRQX2M \Regfile_reg[6][7]  ( .D(n233), .SI(\Regfile[6][6] ), .SE(n373), 
        .CK(CLK), .RN(n345), .Q(\Regfile[6][7] ) );
  SDFFRQX2M \Regfile_reg[6][6]  ( .D(n232), .SI(\Regfile[6][5] ), .SE(n372), 
        .CK(CLK), .RN(n344), .Q(\Regfile[6][6] ) );
  SDFFRQX2M \Regfile_reg[6][5]  ( .D(n231), .SI(\Regfile[6][4] ), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(\Regfile[6][5] ) );
  SDFFRQX2M \Regfile_reg[6][4]  ( .D(n230), .SI(\Regfile[6][3] ), .SE(n374), 
        .CK(CLK), .RN(n344), .Q(\Regfile[6][4] ) );
  SDFFRQX2M \Regfile_reg[6][3]  ( .D(n229), .SI(\Regfile[6][2] ), .SE(n373), 
        .CK(CLK), .RN(n344), .Q(\Regfile[6][3] ) );
  SDFFRQX2M \Regfile_reg[6][2]  ( .D(n228), .SI(\Regfile[6][1] ), .SE(n372), 
        .CK(CLK), .RN(n344), .Q(\Regfile[6][2] ) );
  SDFFRQX2M \Regfile_reg[6][1]  ( .D(n227), .SI(\Regfile[6][0] ), .SE(n371), 
        .CK(CLK), .RN(n344), .Q(\Regfile[6][1] ) );
  SDFFRQX2M \Regfile_reg[6][0]  ( .D(n226), .SI(\Regfile[5][7] ), .SE(n374), 
        .CK(CLK), .RN(n344), .Q(\Regfile[6][0] ) );
  SDFFRQX2M \Regfile_reg[12][7]  ( .D(n281), .SI(\Regfile[12][6] ), .SE(n373), 
        .CK(CLK), .RN(n348), .Q(\Regfile[12][7] ) );
  SDFFRQX2M \Regfile_reg[12][6]  ( .D(n280), .SI(\Regfile[12][5] ), .SE(n372), 
        .CK(CLK), .RN(n348), .Q(\Regfile[12][6] ) );
  SDFFRQX2M \Regfile_reg[12][5]  ( .D(n279), .SI(\Regfile[12][4] ), .SE(n371), 
        .CK(CLK), .RN(n348), .Q(\Regfile[12][5] ) );
  SDFFRQX2M \Regfile_reg[12][4]  ( .D(n278), .SI(\Regfile[12][3] ), .SE(n374), 
        .CK(CLK), .RN(n348), .Q(\Regfile[12][4] ) );
  SDFFRQX2M \Regfile_reg[12][3]  ( .D(n277), .SI(\Regfile[12][2] ), .SE(n373), 
        .CK(CLK), .RN(n348), .Q(\Regfile[12][3] ) );
  SDFFRQX2M \Regfile_reg[12][2]  ( .D(n276), .SI(\Regfile[12][1] ), .SE(n372), 
        .CK(CLK), .RN(n348), .Q(\Regfile[12][2] ) );
  SDFFRQX2M \Regfile_reg[12][1]  ( .D(n275), .SI(\Regfile[12][0] ), .SE(n371), 
        .CK(CLK), .RN(n348), .Q(\Regfile[12][1] ) );
  SDFFRQX2M \Regfile_reg[12][0]  ( .D(n274), .SI(\Regfile[11][7] ), .SE(n374), 
        .CK(CLK), .RN(n348), .Q(\Regfile[12][0] ) );
  SDFFRQX2M \Regfile_reg[8][7]  ( .D(n249), .SI(\Regfile[8][6] ), .SE(n373), 
        .CK(CLK), .RN(n346), .Q(\Regfile[8][7] ) );
  SDFFRQX2M \Regfile_reg[8][6]  ( .D(n248), .SI(\Regfile[8][5] ), .SE(n372), 
        .CK(CLK), .RN(n346), .Q(\Regfile[8][6] ) );
  SDFFRQX2M \Regfile_reg[8][5]  ( .D(n247), .SI(\Regfile[8][4] ), .SE(n371), 
        .CK(CLK), .RN(n346), .Q(\Regfile[8][5] ) );
  SDFFRQX2M \Regfile_reg[8][4]  ( .D(n246), .SI(\Regfile[8][3] ), .SE(n374), 
        .CK(CLK), .RN(n346), .Q(\Regfile[8][4] ) );
  SDFFRQX2M \Regfile_reg[8][3]  ( .D(n245), .SI(\Regfile[8][2] ), .SE(n373), 
        .CK(CLK), .RN(n345), .Q(\Regfile[8][3] ) );
  SDFFRQX2M \Regfile_reg[8][2]  ( .D(n244), .SI(\Regfile[8][1] ), .SE(n372), 
        .CK(CLK), .RN(n345), .Q(\Regfile[8][2] ) );
  SDFFRQX2M \Regfile_reg[8][1]  ( .D(n243), .SI(\Regfile[8][0] ), .SE(n371), 
        .CK(CLK), .RN(n345), .Q(\Regfile[8][1] ) );
  SDFFRQX2M \Regfile_reg[8][0]  ( .D(n242), .SI(\Regfile[7][7] ), .SE(n374), 
        .CK(CLK), .RN(n345), .Q(\Regfile[8][0] ) );
  SDFFRQX2M \Regfile_reg[4][7]  ( .D(n217), .SI(\Regfile[4][6] ), .SE(n373), 
        .CK(CLK), .RN(n343), .Q(\Regfile[4][7] ) );
  SDFFRQX2M \Regfile_reg[4][6]  ( .D(n216), .SI(\Regfile[4][5] ), .SE(n372), 
        .CK(CLK), .RN(n343), .Q(\Regfile[4][6] ) );
  SDFFRQX2M \Regfile_reg[4][5]  ( .D(n215), .SI(\Regfile[4][4] ), .SE(n371), 
        .CK(CLK), .RN(n343), .Q(\Regfile[4][5] ) );
  SDFFRQX2M \Regfile_reg[4][4]  ( .D(n214), .SI(\Regfile[4][3] ), .SE(n374), 
        .CK(CLK), .RN(n343), .Q(\Regfile[4][4] ) );
  SDFFRQX2M \Regfile_reg[4][3]  ( .D(n213), .SI(\Regfile[4][2] ), .SE(n373), 
        .CK(CLK), .RN(n343), .Q(\Regfile[4][3] ) );
  SDFFRQX2M \Regfile_reg[4][2]  ( .D(n212), .SI(\Regfile[4][1] ), .SE(n372), 
        .CK(CLK), .RN(n343), .Q(\Regfile[4][2] ) );
  SDFFRQX2M \Regfile_reg[4][1]  ( .D(n211), .SI(\Regfile[4][0] ), .SE(n371), 
        .CK(CLK), .RN(n343), .Q(\Regfile[4][1] ) );
  SDFFRQX2M \Regfile_reg[4][0]  ( .D(n210), .SI(REG3[7]), .SE(n374), .CK(CLK), 
        .RN(n343), .Q(\Regfile[4][0] ) );
  SDFFRQX2M RdData_valid_reg ( .D(n306), .SI(test_si2), .SE(n373), .CK(CLK), 
        .RN(n350), .Q(RdData_valid) );
  SDFFRQX2M \Regfile_reg[3][0]  ( .D(n202), .SI(REG2[7]), .SE(n372), .CK(CLK), 
        .RN(n342), .Q(REG3[0]) );
  SDFFRQX2M \Regfile_reg[2][1]  ( .D(n195), .SI(REG2[0]), .SE(n371), .CK(CLK), 
        .RN(n342), .Q(REG2[1]) );
  SDFFSQX2M \Regfile_reg[2][0]  ( .D(n194), .SI(REG1[7]), .SE(test_se), .CK(
        CLK), .SN(n341), .Q(REG2[0]) );
  SDFFRQX2M \Regfile_reg[1][7]  ( .D(n193), .SI(REG1[6]), .SE(n374), .CK(CLK), 
        .RN(n342), .Q(REG1[7]) );
  SDFFRQX2M \Regfile_reg[1][5]  ( .D(n191), .SI(REG1[4]), .SE(n373), .CK(CLK), 
        .RN(n342), .Q(REG1[5]) );
  SDFFRQX2M \Regfile_reg[1][4]  ( .D(n190), .SI(REG1[3]), .SE(n372), .CK(CLK), 
        .RN(n342), .Q(REG1[4]) );
  SDFFRQX2M \Regfile_reg[1][1]  ( .D(n187), .SI(REG1[0]), .SE(n371), .CK(CLK), 
        .RN(n342), .Q(REG1[1]) );
  SDFFRQX2M \Regfile_reg[1][3]  ( .D(n189), .SI(REG1[2]), .SE(n374), .CK(CLK), 
        .RN(n342), .Q(REG1[3]) );
  SDFFRQX2M \Regfile_reg[1][2]  ( .D(n188), .SI(REG1[1]), .SE(n373), .CK(CLK), 
        .RN(n341), .Q(REG1[2]) );
  SDFFRQX2M \Regfile_reg[1][6]  ( .D(n192), .SI(REG1[5]), .SE(n372), .CK(CLK), 
        .RN(n342), .Q(REG1[6]) );
  SDFFRQX2M \Regfile_reg[1][0]  ( .D(n186), .SI(REG0[7]), .SE(n371), .CK(CLK), 
        .RN(n341), .Q(REG1[0]) );
  SDFFRQX2M \Regfile_reg[3][4]  ( .D(n206), .SI(REG3[3]), .SE(n374), .CK(CLK), 
        .RN(n343), .Q(REG3[4]) );
  SDFFRQX2M \Regfile_reg[3][7]  ( .D(n209), .SI(REG3[6]), .SE(n373), .CK(CLK), 
        .RN(n343), .Q(REG3[7]) );
  SDFFRQX2M \Regfile_reg[3][6]  ( .D(n208), .SI(REG3[5]), .SE(n372), .CK(CLK), 
        .RN(n343), .Q(REG3[6]) );
  SDFFSQX2M \Regfile_reg[3][5]  ( .D(n207), .SI(REG3[4]), .SE(n371), .CK(CLK), 
        .SN(n341), .Q(REG3[5]) );
  SDFFRQX2M \Regfile_reg[3][2]  ( .D(n204), .SI(REG3[1]), .SE(n371), .CK(CLK), 
        .RN(n342), .Q(REG3[2]) );
  SDFFRQX2M \Regfile_reg[3][3]  ( .D(n205), .SI(REG3[2]), .SE(n374), .CK(CLK), 
        .RN(n343), .Q(REG3[3]) );
  SDFFRQX2M \Regfile_reg[3][1]  ( .D(n203), .SI(REG3[0]), .SE(n373), .CK(CLK), 
        .RN(n343), .Q(REG3[1]) );
  SDFFSQX2M \Regfile_reg[2][7]  ( .D(n201), .SI(REG2[6]), .SE(n374), .CK(CLK), 
        .SN(n341), .Q(REG2[7]) );
  SDFFRQX2M \Regfile_reg[2][5]  ( .D(n199), .SI(REG2[4]), .SE(n372), .CK(CLK), 
        .RN(n342), .Q(REG2[5]) );
  SDFFRQX2M \Regfile_reg[2][6]  ( .D(n200), .SI(REG2[5]), .SE(n371), .CK(CLK), 
        .RN(n342), .Q(REG2[6]) );
  SDFFRQX2M \Regfile_reg[2][4]  ( .D(n198), .SI(REG2[3]), .SE(n374), .CK(CLK), 
        .RN(n342), .Q(REG2[4]) );
  SDFFRQX2M \Regfile_reg[2][2]  ( .D(n196), .SI(REG2[1]), .SE(n373), .CK(CLK), 
        .RN(n342), .Q(REG2[2]) );
  SDFFRQX2M \Regfile_reg[2][3]  ( .D(n197), .SI(REG2[2]), .SE(n372), .CK(CLK), 
        .RN(n342), .Q(REG2[3]) );
  SDFFRQX2M \Regfile_reg[0][7]  ( .D(n185), .SI(REG0[6]), .SE(n371), .CK(CLK), 
        .RN(n341), .Q(REG0[7]) );
  SDFFRQX2M \Regfile_reg[0][5]  ( .D(n183), .SI(REG0[4]), .SE(n374), .CK(CLK), 
        .RN(n341), .Q(REG0[5]) );
  SDFFRQX2M \Regfile_reg[0][4]  ( .D(n182), .SI(REG0[3]), .SE(n373), .CK(CLK), 
        .RN(n341), .Q(REG0[4]) );
  SDFFRQX2M \Regfile_reg[0][3]  ( .D(n181), .SI(REG0[2]), .SE(n372), .CK(CLK), 
        .RN(n341), .Q(REG0[3]) );
  SDFFRQX2M \Regfile_reg[0][2]  ( .D(n180), .SI(REG0[1]), .SE(n371), .CK(CLK), 
        .RN(n341), .Q(REG0[2]) );
  SDFFRQX2M \Regfile_reg[0][0]  ( .D(n178), .SI(RdData_valid), .SE(n374), .CK(
        CLK), .RN(n345), .Q(REG0[0]) );
  SDFFRQX2M \Regfile_reg[0][1]  ( .D(n179), .SI(REG0[0]), .SE(n373), .CK(CLK), 
        .RN(n341), .Q(REG0[1]) );
  SDFFRQX2M \Regfile_reg[0][6]  ( .D(n184), .SI(REG0[5]), .SE(n372), .CK(CLK), 
        .RN(n341), .Q(REG0[6]) );
  NOR2X2M U140 ( .A(n364), .B(N12), .Y(n153) );
  NOR2X2M U141 ( .A(n364), .B(n340), .Y(n158) );
  NOR2X2M U142 ( .A(N12), .B(N13), .Y(n162) );
  NOR2X2M U143 ( .A(n340), .B(N13), .Y(n167) );
  INVX2M U144 ( .A(n336), .Y(n337) );
  INVX2M U145 ( .A(n334), .Y(n335) );
  INVX2M U146 ( .A(n336), .Y(n338) );
  BUFX2M U147 ( .A(n339), .Y(n336) );
  BUFX2M U148 ( .A(n340), .Y(n334) );
  NAND2X2M U149 ( .A(n153), .B(n156), .Y(n155) );
  NAND2X2M U150 ( .A(n158), .B(n154), .Y(n157) );
  NAND2X2M U151 ( .A(n158), .B(n156), .Y(n159) );
  NAND2X2M U152 ( .A(n163), .B(n153), .Y(n169) );
  NAND2X2M U153 ( .A(n165), .B(n153), .Y(n170) );
  NAND2X2M U154 ( .A(n163), .B(n158), .Y(n171) );
  NAND2X2M U155 ( .A(n165), .B(n158), .Y(n173) );
  NAND2X2M U156 ( .A(n153), .B(n154), .Y(n152) );
  BUFX2M U157 ( .A(n355), .Y(n342) );
  BUFX2M U158 ( .A(n354), .Y(n343) );
  BUFX2M U159 ( .A(n354), .Y(n344) );
  BUFX2M U160 ( .A(n353), .Y(n345) );
  BUFX2M U161 ( .A(n353), .Y(n346) );
  BUFX2M U162 ( .A(n352), .Y(n347) );
  BUFX2M U163 ( .A(n352), .Y(n348) );
  BUFX2M U164 ( .A(n351), .Y(n349) );
  BUFX2M U165 ( .A(n355), .Y(n341) );
  BUFX2M U166 ( .A(n351), .Y(n350) );
  NOR2BX2M U167 ( .AN(n177), .B(n339), .Y(n156) );
  NOR2BX2M U168 ( .AN(n177), .B(N11), .Y(n154) );
  NOR2BX2M U169 ( .AN(n172), .B(N11), .Y(n163) );
  NOR2BX2M U170 ( .AN(n172), .B(n339), .Y(n165) );
  NAND2X2M U171 ( .A(n165), .B(n162), .Y(n164) );
  NAND2X2M U172 ( .A(n163), .B(n167), .Y(n166) );
  NAND2X2M U173 ( .A(n165), .B(n167), .Y(n168) );
  NAND2X2M U174 ( .A(n154), .B(n167), .Y(n176) );
  NAND2X2M U175 ( .A(n162), .B(n163), .Y(n161) );
  NAND2X2M U176 ( .A(n162), .B(n154), .Y(n174) );
  NAND2X2M U177 ( .A(n162), .B(n156), .Y(n175) );
  NAND2X2M U178 ( .A(n167), .B(n156), .Y(n151) );
  INVX2M U179 ( .A(n160), .Y(n365) );
  BUFX2M U180 ( .A(RST), .Y(n354) );
  BUFX2M U181 ( .A(RST), .Y(n353) );
  BUFX2M U182 ( .A(RST), .Y(n352) );
  BUFX2M U183 ( .A(RST), .Y(n351) );
  BUFX2M U184 ( .A(RST), .Y(n355) );
  INVX2M U185 ( .A(WrData[0]), .Y(n363) );
  INVX2M U186 ( .A(WrData[1]), .Y(n362) );
  INVX2M U187 ( .A(WrData[2]), .Y(n361) );
  INVX2M U188 ( .A(WrData[3]), .Y(n360) );
  INVX2M U189 ( .A(WrData[4]), .Y(n359) );
  INVX2M U190 ( .A(WrData[5]), .Y(n358) );
  INVX2M U191 ( .A(WrData[6]), .Y(n357) );
  INVX2M U192 ( .A(WrData[7]), .Y(n356) );
  OAI2BB2X1M U193 ( .B0(n152), .B1(n363), .A0N(\Regfile[12][0] ), .A1N(n152), 
        .Y(n274) );
  OAI2BB2X1M U194 ( .B0(n152), .B1(n362), .A0N(\Regfile[12][1] ), .A1N(n152), 
        .Y(n275) );
  OAI2BB2X1M U195 ( .B0(n152), .B1(n361), .A0N(\Regfile[12][2] ), .A1N(n152), 
        .Y(n276) );
  OAI2BB2X1M U196 ( .B0(n152), .B1(n360), .A0N(\Regfile[12][3] ), .A1N(n152), 
        .Y(n277) );
  OAI2BB2X1M U197 ( .B0(n152), .B1(n359), .A0N(\Regfile[12][4] ), .A1N(n152), 
        .Y(n278) );
  OAI2BB2X1M U198 ( .B0(n152), .B1(n358), .A0N(\Regfile[12][5] ), .A1N(n152), 
        .Y(n279) );
  OAI2BB2X1M U199 ( .B0(n152), .B1(n357), .A0N(\Regfile[12][6] ), .A1N(n152), 
        .Y(n280) );
  OAI2BB2X1M U200 ( .B0(n151), .B1(n363), .A0N(\Regfile[11][0] ), .A1N(n151), 
        .Y(n266) );
  OAI2BB2X1M U201 ( .B0(n151), .B1(n362), .A0N(\Regfile[11][1] ), .A1N(n151), 
        .Y(n267) );
  OAI2BB2X1M U202 ( .B0(n151), .B1(n361), .A0N(\Regfile[11][2] ), .A1N(n151), 
        .Y(n268) );
  OAI2BB2X1M U203 ( .B0(n151), .B1(n360), .A0N(\Regfile[11][3] ), .A1N(n151), 
        .Y(n269) );
  OAI2BB2X1M U204 ( .B0(n151), .B1(n359), .A0N(\Regfile[11][4] ), .A1N(n151), 
        .Y(n270) );
  OAI2BB2X1M U205 ( .B0(n151), .B1(n358), .A0N(\Regfile[11][5] ), .A1N(n151), 
        .Y(n271) );
  OAI2BB2X1M U206 ( .B0(n151), .B1(n357), .A0N(\Regfile[11][6] ), .A1N(n151), 
        .Y(n272) );
  OAI2BB2X1M U207 ( .B0(n151), .B1(n356), .A0N(\Regfile[11][7] ), .A1N(n151), 
        .Y(n273) );
  OAI2BB2X1M U208 ( .B0(n363), .B1(n176), .A0N(\Regfile[10][0] ), .A1N(n176), 
        .Y(n258) );
  OAI2BB2X1M U209 ( .B0(n362), .B1(n176), .A0N(\Regfile[10][1] ), .A1N(n176), 
        .Y(n259) );
  OAI2BB2X1M U210 ( .B0(n361), .B1(n176), .A0N(\Regfile[10][2] ), .A1N(n176), 
        .Y(n260) );
  OAI2BB2X1M U211 ( .B0(n360), .B1(n176), .A0N(\Regfile[10][3] ), .A1N(n176), 
        .Y(n261) );
  OAI2BB2X1M U212 ( .B0(n359), .B1(n176), .A0N(\Regfile[10][4] ), .A1N(n176), 
        .Y(n262) );
  OAI2BB2X1M U213 ( .B0(n358), .B1(n176), .A0N(\Regfile[10][5] ), .A1N(n176), 
        .Y(n263) );
  OAI2BB2X1M U214 ( .B0(n357), .B1(n176), .A0N(\Regfile[10][6] ), .A1N(n176), 
        .Y(n264) );
  OAI2BB2X1M U215 ( .B0(n356), .B1(n176), .A0N(\Regfile[10][7] ), .A1N(n176), 
        .Y(n265) );
  OAI2BB2X1M U216 ( .B0(n362), .B1(n166), .A0N(REG2[1]), .A1N(n166), .Y(n195)
         );
  OAI2BB2X1M U217 ( .B0(n361), .B1(n166), .A0N(REG2[2]), .A1N(n166), .Y(n196)
         );
  OAI2BB2X1M U218 ( .B0(n360), .B1(n166), .A0N(REG2[3]), .A1N(n166), .Y(n197)
         );
  OAI2BB2X1M U219 ( .B0(n359), .B1(n166), .A0N(REG2[4]), .A1N(n166), .Y(n198)
         );
  OAI2BB2X1M U220 ( .B0(n358), .B1(n166), .A0N(REG2[5]), .A1N(n166), .Y(n199)
         );
  OAI2BB2X1M U221 ( .B0(n357), .B1(n166), .A0N(REG2[6]), .A1N(n166), .Y(n200)
         );
  OAI2BB2X1M U222 ( .B0(n363), .B1(n169), .A0N(\Regfile[4][0] ), .A1N(n169), 
        .Y(n210) );
  OAI2BB2X1M U223 ( .B0(n362), .B1(n169), .A0N(\Regfile[4][1] ), .A1N(n169), 
        .Y(n211) );
  OAI2BB2X1M U224 ( .B0(n361), .B1(n169), .A0N(\Regfile[4][2] ), .A1N(n169), 
        .Y(n212) );
  OAI2BB2X1M U225 ( .B0(n360), .B1(n169), .A0N(\Regfile[4][3] ), .A1N(n169), 
        .Y(n213) );
  OAI2BB2X1M U226 ( .B0(n359), .B1(n169), .A0N(\Regfile[4][4] ), .A1N(n169), 
        .Y(n214) );
  OAI2BB2X1M U227 ( .B0(n358), .B1(n169), .A0N(\Regfile[4][5] ), .A1N(n169), 
        .Y(n215) );
  OAI2BB2X1M U228 ( .B0(n357), .B1(n169), .A0N(\Regfile[4][6] ), .A1N(n169), 
        .Y(n216) );
  OAI2BB2X1M U229 ( .B0(n356), .B1(n169), .A0N(\Regfile[4][7] ), .A1N(n169), 
        .Y(n217) );
  OAI2BB2X1M U230 ( .B0(n363), .B1(n171), .A0N(\Regfile[6][0] ), .A1N(n171), 
        .Y(n226) );
  OAI2BB2X1M U231 ( .B0(n362), .B1(n171), .A0N(\Regfile[6][1] ), .A1N(n171), 
        .Y(n227) );
  OAI2BB2X1M U232 ( .B0(n361), .B1(n171), .A0N(\Regfile[6][2] ), .A1N(n171), 
        .Y(n228) );
  OAI2BB2X1M U233 ( .B0(n360), .B1(n171), .A0N(\Regfile[6][3] ), .A1N(n171), 
        .Y(n229) );
  OAI2BB2X1M U234 ( .B0(n359), .B1(n171), .A0N(\Regfile[6][4] ), .A1N(n171), 
        .Y(n230) );
  OAI2BB2X1M U235 ( .B0(n358), .B1(n171), .A0N(\Regfile[6][5] ), .A1N(n171), 
        .Y(n231) );
  OAI2BB2X1M U236 ( .B0(n357), .B1(n171), .A0N(\Regfile[6][6] ), .A1N(n171), 
        .Y(n232) );
  OAI2BB2X1M U237 ( .B0(n356), .B1(n171), .A0N(\Regfile[6][7] ), .A1N(n171), 
        .Y(n233) );
  OAI2BB2X1M U238 ( .B0(n363), .B1(n164), .A0N(REG1[0]), .A1N(n164), .Y(n186)
         );
  OAI2BB2X1M U239 ( .B0(n362), .B1(n164), .A0N(REG1[1]), .A1N(n164), .Y(n187)
         );
  OAI2BB2X1M U240 ( .B0(n361), .B1(n164), .A0N(REG1[2]), .A1N(n164), .Y(n188)
         );
  OAI2BB2X1M U241 ( .B0(n360), .B1(n164), .A0N(REG1[3]), .A1N(n164), .Y(n189)
         );
  OAI2BB2X1M U242 ( .B0(n359), .B1(n164), .A0N(REG1[4]), .A1N(n164), .Y(n190)
         );
  OAI2BB2X1M U243 ( .B0(n358), .B1(n164), .A0N(REG1[5]), .A1N(n164), .Y(n191)
         );
  OAI2BB2X1M U244 ( .B0(n357), .B1(n164), .A0N(REG1[6]), .A1N(n164), .Y(n192)
         );
  OAI2BB2X1M U245 ( .B0(n356), .B1(n164), .A0N(REG1[7]), .A1N(n164), .Y(n193)
         );
  OAI2BB2X1M U246 ( .B0(n363), .B1(n168), .A0N(REG3[0]), .A1N(n168), .Y(n202)
         );
  OAI2BB2X1M U247 ( .B0(n362), .B1(n168), .A0N(REG3[1]), .A1N(n168), .Y(n203)
         );
  OAI2BB2X1M U248 ( .B0(n361), .B1(n168), .A0N(REG3[2]), .A1N(n168), .Y(n204)
         );
  OAI2BB2X1M U249 ( .B0(n360), .B1(n168), .A0N(REG3[3]), .A1N(n168), .Y(n205)
         );
  OAI2BB2X1M U250 ( .B0(n359), .B1(n168), .A0N(REG3[4]), .A1N(n168), .Y(n206)
         );
  OAI2BB2X1M U251 ( .B0(n357), .B1(n168), .A0N(REG3[6]), .A1N(n168), .Y(n208)
         );
  OAI2BB2X1M U252 ( .B0(n356), .B1(n168), .A0N(REG3[7]), .A1N(n168), .Y(n209)
         );
  OAI2BB2X1M U253 ( .B0(n363), .B1(n170), .A0N(\Regfile[5][0] ), .A1N(n170), 
        .Y(n218) );
  OAI2BB2X1M U254 ( .B0(n362), .B1(n170), .A0N(\Regfile[5][1] ), .A1N(n170), 
        .Y(n219) );
  OAI2BB2X1M U255 ( .B0(n361), .B1(n170), .A0N(\Regfile[5][2] ), .A1N(n170), 
        .Y(n220) );
  OAI2BB2X1M U256 ( .B0(n360), .B1(n170), .A0N(\Regfile[5][3] ), .A1N(n170), 
        .Y(n221) );
  OAI2BB2X1M U257 ( .B0(n359), .B1(n170), .A0N(\Regfile[5][4] ), .A1N(n170), 
        .Y(n222) );
  OAI2BB2X1M U258 ( .B0(n358), .B1(n170), .A0N(\Regfile[5][5] ), .A1N(n170), 
        .Y(n223) );
  OAI2BB2X1M U259 ( .B0(n357), .B1(n170), .A0N(\Regfile[5][6] ), .A1N(n170), 
        .Y(n224) );
  OAI2BB2X1M U260 ( .B0(n356), .B1(n170), .A0N(\Regfile[5][7] ), .A1N(n170), 
        .Y(n225) );
  OAI2BB2X1M U261 ( .B0(n363), .B1(n173), .A0N(\Regfile[7][0] ), .A1N(n173), 
        .Y(n234) );
  OAI2BB2X1M U262 ( .B0(n362), .B1(n173), .A0N(\Regfile[7][1] ), .A1N(n173), 
        .Y(n235) );
  OAI2BB2X1M U263 ( .B0(n361), .B1(n173), .A0N(\Regfile[7][2] ), .A1N(n173), 
        .Y(n236) );
  OAI2BB2X1M U264 ( .B0(n360), .B1(n173), .A0N(\Regfile[7][3] ), .A1N(n173), 
        .Y(n237) );
  OAI2BB2X1M U265 ( .B0(n359), .B1(n173), .A0N(\Regfile[7][4] ), .A1N(n173), 
        .Y(n238) );
  OAI2BB2X1M U266 ( .B0(n358), .B1(n173), .A0N(\Regfile[7][5] ), .A1N(n173), 
        .Y(n239) );
  OAI2BB2X1M U267 ( .B0(n357), .B1(n173), .A0N(\Regfile[7][6] ), .A1N(n173), 
        .Y(n240) );
  OAI2BB2X1M U268 ( .B0(n356), .B1(n173), .A0N(\Regfile[7][7] ), .A1N(n173), 
        .Y(n241) );
  OAI2BB2X1M U269 ( .B0(n363), .B1(n155), .A0N(\Regfile[13][0] ), .A1N(n155), 
        .Y(n282) );
  OAI2BB2X1M U270 ( .B0(n362), .B1(n155), .A0N(\Regfile[13][1] ), .A1N(n155), 
        .Y(n283) );
  OAI2BB2X1M U271 ( .B0(n361), .B1(n155), .A0N(\Regfile[13][2] ), .A1N(n155), 
        .Y(n284) );
  OAI2BB2X1M U272 ( .B0(n360), .B1(n155), .A0N(\Regfile[13][3] ), .A1N(n155), 
        .Y(n285) );
  OAI2BB2X1M U273 ( .B0(n359), .B1(n155), .A0N(\Regfile[13][4] ), .A1N(n155), 
        .Y(n286) );
  OAI2BB2X1M U274 ( .B0(n358), .B1(n155), .A0N(\Regfile[13][5] ), .A1N(n155), 
        .Y(n287) );
  OAI2BB2X1M U275 ( .B0(n357), .B1(n155), .A0N(\Regfile[13][6] ), .A1N(n155), 
        .Y(n288) );
  OAI2BB2X1M U276 ( .B0(n356), .B1(n155), .A0N(\Regfile[13][7] ), .A1N(n155), 
        .Y(n289) );
  OAI2BB2X1M U277 ( .B0(n363), .B1(n157), .A0N(\Regfile[14][0] ), .A1N(n157), 
        .Y(n290) );
  OAI2BB2X1M U278 ( .B0(n362), .B1(n157), .A0N(\Regfile[14][1] ), .A1N(n157), 
        .Y(n291) );
  OAI2BB2X1M U279 ( .B0(n361), .B1(n157), .A0N(\Regfile[14][2] ), .A1N(n157), 
        .Y(n292) );
  OAI2BB2X1M U280 ( .B0(n360), .B1(n157), .A0N(\Regfile[14][3] ), .A1N(n157), 
        .Y(n293) );
  OAI2BB2X1M U281 ( .B0(n359), .B1(n157), .A0N(\Regfile[14][4] ), .A1N(n157), 
        .Y(n294) );
  OAI2BB2X1M U282 ( .B0(n358), .B1(n157), .A0N(\Regfile[14][5] ), .A1N(n157), 
        .Y(n295) );
  OAI2BB2X1M U283 ( .B0(n357), .B1(n157), .A0N(\Regfile[14][6] ), .A1N(n157), 
        .Y(n296) );
  OAI2BB2X1M U284 ( .B0(n356), .B1(n157), .A0N(\Regfile[14][7] ), .A1N(n157), 
        .Y(n297) );
  OAI2BB2X1M U285 ( .B0(n363), .B1(n159), .A0N(\Regfile[15][0] ), .A1N(n159), 
        .Y(n298) );
  OAI2BB2X1M U286 ( .B0(n362), .B1(n159), .A0N(\Regfile[15][1] ), .A1N(n159), 
        .Y(n299) );
  OAI2BB2X1M U287 ( .B0(n361), .B1(n159), .A0N(\Regfile[15][2] ), .A1N(n159), 
        .Y(n300) );
  OAI2BB2X1M U288 ( .B0(n360), .B1(n159), .A0N(\Regfile[15][3] ), .A1N(n159), 
        .Y(n301) );
  OAI2BB2X1M U289 ( .B0(n359), .B1(n159), .A0N(\Regfile[15][4] ), .A1N(n159), 
        .Y(n302) );
  OAI2BB2X1M U290 ( .B0(n358), .B1(n159), .A0N(\Regfile[15][5] ), .A1N(n159), 
        .Y(n303) );
  OAI2BB2X1M U291 ( .B0(n357), .B1(n159), .A0N(\Regfile[15][6] ), .A1N(n159), 
        .Y(n304) );
  OAI2BB2X1M U292 ( .B0(n356), .B1(n159), .A0N(\Regfile[15][7] ), .A1N(n159), 
        .Y(n305) );
  OAI2BB2X1M U293 ( .B0(n363), .B1(n161), .A0N(REG0[0]), .A1N(n161), .Y(n178)
         );
  OAI2BB2X1M U294 ( .B0(n362), .B1(n161), .A0N(REG0[1]), .A1N(n161), .Y(n179)
         );
  OAI2BB2X1M U295 ( .B0(n361), .B1(n161), .A0N(REG0[2]), .A1N(n161), .Y(n180)
         );
  OAI2BB2X1M U296 ( .B0(n360), .B1(n161), .A0N(REG0[3]), .A1N(n161), .Y(n181)
         );
  OAI2BB2X1M U297 ( .B0(n359), .B1(n161), .A0N(REG0[4]), .A1N(n161), .Y(n182)
         );
  OAI2BB2X1M U298 ( .B0(n358), .B1(n161), .A0N(REG0[5]), .A1N(n161), .Y(n183)
         );
  OAI2BB2X1M U299 ( .B0(n357), .B1(n161), .A0N(REG0[6]), .A1N(n161), .Y(n184)
         );
  OAI2BB2X1M U300 ( .B0(n356), .B1(n161), .A0N(REG0[7]), .A1N(n161), .Y(n185)
         );
  OAI2BB2X1M U301 ( .B0(n363), .B1(n174), .A0N(\Regfile[8][0] ), .A1N(n174), 
        .Y(n242) );
  OAI2BB2X1M U302 ( .B0(n362), .B1(n174), .A0N(\Regfile[8][1] ), .A1N(n174), 
        .Y(n243) );
  OAI2BB2X1M U303 ( .B0(n361), .B1(n174), .A0N(\Regfile[8][2] ), .A1N(n174), 
        .Y(n244) );
  OAI2BB2X1M U304 ( .B0(n360), .B1(n174), .A0N(\Regfile[8][3] ), .A1N(n174), 
        .Y(n245) );
  OAI2BB2X1M U305 ( .B0(n359), .B1(n174), .A0N(\Regfile[8][4] ), .A1N(n174), 
        .Y(n246) );
  OAI2BB2X1M U306 ( .B0(n358), .B1(n174), .A0N(\Regfile[8][5] ), .A1N(n174), 
        .Y(n247) );
  OAI2BB2X1M U307 ( .B0(n357), .B1(n174), .A0N(\Regfile[8][6] ), .A1N(n174), 
        .Y(n248) );
  OAI2BB2X1M U308 ( .B0(n356), .B1(n174), .A0N(\Regfile[8][7] ), .A1N(n174), 
        .Y(n249) );
  OAI2BB2X1M U309 ( .B0(n363), .B1(n175), .A0N(\Regfile[9][0] ), .A1N(n175), 
        .Y(n250) );
  OAI2BB2X1M U310 ( .B0(n362), .B1(n175), .A0N(\Regfile[9][1] ), .A1N(n175), 
        .Y(n251) );
  OAI2BB2X1M U311 ( .B0(n361), .B1(n175), .A0N(\Regfile[9][2] ), .A1N(n175), 
        .Y(n252) );
  OAI2BB2X1M U312 ( .B0(n360), .B1(n175), .A0N(\Regfile[9][3] ), .A1N(n175), 
        .Y(n253) );
  OAI2BB2X1M U313 ( .B0(n359), .B1(n175), .A0N(\Regfile[9][4] ), .A1N(n175), 
        .Y(n254) );
  OAI2BB2X1M U314 ( .B0(n358), .B1(n175), .A0N(\Regfile[9][5] ), .A1N(n175), 
        .Y(n255) );
  OAI2BB2X1M U315 ( .B0(n357), .B1(n175), .A0N(\Regfile[9][6] ), .A1N(n175), 
        .Y(n256) );
  OAI2BB2X1M U316 ( .B0(n356), .B1(n175), .A0N(\Regfile[9][7] ), .A1N(n175), 
        .Y(n257) );
  OAI2BB2X1M U317 ( .B0(n356), .B1(n152), .A0N(\Regfile[12][7] ), .A1N(n152), 
        .Y(n281) );
  OAI2BB2X1M U318 ( .B0(n363), .B1(n166), .A0N(REG2[0]), .A1N(n166), .Y(n194)
         );
  OAI2BB2X1M U319 ( .B0(n356), .B1(n166), .A0N(REG2[7]), .A1N(n166), .Y(n201)
         );
  OAI2BB2X1M U320 ( .B0(n358), .B1(n168), .A0N(REG3[5]), .A1N(n168), .Y(n207)
         );
  MX4X1M U321 ( .A(\Regfile[4][1] ), .B(\Regfile[5][1] ), .C(\Regfile[6][1] ), 
        .D(\Regfile[7][1] ), .S0(n337), .S1(N12), .Y(n144) );
  MX4X1M U322 ( .A(\Regfile[4][2] ), .B(\Regfile[5][2] ), .C(\Regfile[6][2] ), 
        .D(\Regfile[7][2] ), .S0(n337), .S1(n335), .Y(n148) );
  MX4X1M U323 ( .A(\Regfile[4][3] ), .B(\Regfile[5][3] ), .C(\Regfile[6][3] ), 
        .D(\Regfile[7][3] ), .S0(n337), .S1(n335), .Y(n316) );
  MX4X1M U324 ( .A(\Regfile[4][4] ), .B(\Regfile[5][4] ), .C(\Regfile[6][4] ), 
        .D(\Regfile[7][4] ), .S0(n337), .S1(n335), .Y(n320) );
  MX4X1M U325 ( .A(\Regfile[12][2] ), .B(\Regfile[13][2] ), .C(
        \Regfile[14][2] ), .D(\Regfile[15][2] ), .S0(n337), .S1(n335), .Y(n146) );
  MX4X1M U326 ( .A(\Regfile[12][3] ), .B(\Regfile[13][3] ), .C(
        \Regfile[14][3] ), .D(\Regfile[15][3] ), .S0(n337), .S1(n335), .Y(n150) );
  MX4X1M U327 ( .A(\Regfile[12][4] ), .B(\Regfile[13][4] ), .C(
        \Regfile[14][4] ), .D(\Regfile[15][4] ), .S0(n337), .S1(n335), .Y(n318) );
  AO22X1M U328 ( .A0(N41), .A1(n365), .B0(RdData[1]), .B1(n160), .Y(n308) );
  MX4X1M U329 ( .A(n145), .B(n143), .C(n144), .D(n142), .S0(N14), .S1(N13), 
        .Y(N41) );
  MX4X1M U330 ( .A(\Regfile[8][1] ), .B(\Regfile[9][1] ), .C(\Regfile[10][1] ), 
        .D(\Regfile[11][1] ), .S0(N11), .S1(N12), .Y(n143) );
  MX4X1M U331 ( .A(\Regfile[12][1] ), .B(\Regfile[13][1] ), .C(
        \Regfile[14][1] ), .D(\Regfile[15][1] ), .S0(n338), .S1(n335), .Y(n142) );
  AO22X1M U332 ( .A0(N40), .A1(n365), .B0(RdData[2]), .B1(n160), .Y(n309) );
  MX4X1M U333 ( .A(n149), .B(n147), .C(n148), .D(n146), .S0(N14), .S1(N13), 
        .Y(N40) );
  MX4X1M U334 ( .A(REG0[2]), .B(REG1[2]), .C(REG2[2]), .D(REG3[2]), .S0(n337), 
        .S1(n335), .Y(n149) );
  MX4X1M U335 ( .A(\Regfile[8][2] ), .B(\Regfile[9][2] ), .C(\Regfile[10][2] ), 
        .D(\Regfile[11][2] ), .S0(n337), .S1(n335), .Y(n147) );
  AO22X1M U336 ( .A0(N39), .A1(n365), .B0(RdData[3]), .B1(n160), .Y(n310) );
  MX4X1M U337 ( .A(n317), .B(n315), .C(n316), .D(n150), .S0(N14), .S1(N13), 
        .Y(N39) );
  MX4X1M U338 ( .A(REG0[3]), .B(REG1[3]), .C(REG2[3]), .D(REG3[3]), .S0(n337), 
        .S1(n335), .Y(n317) );
  MX4X1M U339 ( .A(\Regfile[8][3] ), .B(\Regfile[9][3] ), .C(\Regfile[10][3] ), 
        .D(\Regfile[11][3] ), .S0(n337), .S1(n335), .Y(n315) );
  AO22X1M U340 ( .A0(N38), .A1(n365), .B0(RdData[4]), .B1(n160), .Y(n311) );
  MX4X1M U341 ( .A(n321), .B(n319), .C(n320), .D(n318), .S0(N14), .S1(N13), 
        .Y(N38) );
  MX4X1M U342 ( .A(REG0[4]), .B(REG1[4]), .C(REG2[4]), .D(REG3[4]), .S0(n338), 
        .S1(n335), .Y(n321) );
  MX4X1M U343 ( .A(\Regfile[8][4] ), .B(\Regfile[9][4] ), .C(\Regfile[10][4] ), 
        .D(\Regfile[11][4] ), .S0(n337), .S1(n335), .Y(n319) );
  INVX2M U344 ( .A(N11), .Y(n339) );
  NAND2X2M U345 ( .A(RdEn), .B(n366), .Y(n160) );
  NOR2X2M U346 ( .A(n366), .B(N14), .Y(n172) );
  INVX2M U347 ( .A(N13), .Y(n364) );
  MX4X1M U348 ( .A(REG0[1]), .B(REG1[1]), .C(REG2[1]), .D(REG3[1]), .S0(n337), 
        .S1(N12), .Y(n145) );
  MX4X1M U349 ( .A(\Regfile[4][0] ), .B(\Regfile[5][0] ), .C(\Regfile[6][0] ), 
        .D(\Regfile[7][0] ), .S0(N11), .S1(N12), .Y(n140) );
  MX4X1M U350 ( .A(\Regfile[4][5] ), .B(\Regfile[5][5] ), .C(\Regfile[6][5] ), 
        .D(\Regfile[7][5] ), .S0(n338), .S1(N12), .Y(n324) );
  MX4X1M U351 ( .A(\Regfile[4][6] ), .B(\Regfile[5][6] ), .C(\Regfile[6][6] ), 
        .D(\Regfile[7][6] ), .S0(n338), .S1(N12), .Y(n328) );
  MX4X1M U352 ( .A(\Regfile[4][7] ), .B(\Regfile[5][7] ), .C(\Regfile[6][7] ), 
        .D(\Regfile[7][7] ), .S0(n338), .S1(N12), .Y(n332) );
  MX4X1M U353 ( .A(\Regfile[12][0] ), .B(\Regfile[13][0] ), .C(
        \Regfile[14][0] ), .D(\Regfile[15][0] ), .S0(n337), .S1(n335), .Y(n138) );
  MX4X1M U354 ( .A(\Regfile[12][5] ), .B(\Regfile[13][5] ), .C(
        \Regfile[14][5] ), .D(\Regfile[15][5] ), .S0(n338), .S1(N12), .Y(n322)
         );
  MX4X1M U355 ( .A(\Regfile[12][6] ), .B(\Regfile[13][6] ), .C(
        \Regfile[14][6] ), .D(\Regfile[15][6] ), .S0(n338), .S1(N12), .Y(n326)
         );
  MX4X1M U356 ( .A(\Regfile[12][7] ), .B(\Regfile[13][7] ), .C(
        \Regfile[14][7] ), .D(\Regfile[15][7] ), .S0(n338), .S1(N12), .Y(n330)
         );
  INVX2M U357 ( .A(WrEn), .Y(n366) );
  AND2X2M U358 ( .A(N14), .B(WrEn), .Y(n177) );
  AO22X1M U359 ( .A0(N42), .A1(n365), .B0(RdData[0]), .B1(n160), .Y(n307) );
  MX4X1M U360 ( .A(n141), .B(n139), .C(n140), .D(n138), .S0(N14), .S1(N13), 
        .Y(N42) );
  MX4X1M U361 ( .A(REG0[0]), .B(REG1[0]), .C(REG2[0]), .D(REG3[0]), .S0(N11), 
        .S1(N12), .Y(n141) );
  MX4X1M U362 ( .A(\Regfile[8][0] ), .B(\Regfile[9][0] ), .C(\Regfile[10][0] ), 
        .D(\Regfile[11][0] ), .S0(N11), .S1(N12), .Y(n139) );
  AO22X1M U363 ( .A0(N37), .A1(n365), .B0(RdData[5]), .B1(n160), .Y(n312) );
  MX4X1M U364 ( .A(n325), .B(n323), .C(n324), .D(n322), .S0(N14), .S1(N13), 
        .Y(N37) );
  MX4X1M U365 ( .A(REG0[5]), .B(REG1[5]), .C(REG2[5]), .D(REG3[5]), .S0(n338), 
        .S1(N12), .Y(n325) );
  MX4X1M U366 ( .A(\Regfile[8][5] ), .B(\Regfile[9][5] ), .C(\Regfile[10][5] ), 
        .D(\Regfile[11][5] ), .S0(n338), .S1(N12), .Y(n323) );
  AO22X1M U367 ( .A0(N36), .A1(n365), .B0(RdData[6]), .B1(n160), .Y(n313) );
  MX4X1M U368 ( .A(n329), .B(n327), .C(n328), .D(n326), .S0(N14), .S1(N13), 
        .Y(N36) );
  MX4X1M U369 ( .A(REG0[6]), .B(REG1[6]), .C(REG2[6]), .D(REG3[6]), .S0(n338), 
        .S1(N12), .Y(n329) );
  MX4X1M U370 ( .A(\Regfile[8][6] ), .B(\Regfile[9][6] ), .C(\Regfile[10][6] ), 
        .D(\Regfile[11][6] ), .S0(n338), .S1(N12), .Y(n327) );
  AO22X1M U371 ( .A0(N35), .A1(n365), .B0(RdData[7]), .B1(n160), .Y(n314) );
  MX4X1M U372 ( .A(n333), .B(n331), .C(n332), .D(n330), .S0(N14), .S1(N13), 
        .Y(N35) );
  MX4X1M U373 ( .A(REG0[7]), .B(REG1[7]), .C(REG2[7]), .D(REG3[7]), .S0(n338), 
        .S1(N12), .Y(n333) );
  MX4X1M U374 ( .A(\Regfile[8][7] ), .B(\Regfile[9][7] ), .C(\Regfile[10][7] ), 
        .D(\Regfile[11][7] ), .S0(n338), .S1(N12), .Y(n331) );
  INVX2M U375 ( .A(N12), .Y(n340) );
  OAI2BB1X2M U376 ( .A0N(RdData_valid), .A1N(n366), .B0(n160), .Y(n306) );
  DLY1X1M U377 ( .A(test_se), .Y(n371) );
  DLY1X1M U378 ( .A(test_se), .Y(n372) );
  DLY1X1M U379 ( .A(test_se), .Y(n373) );
  DLY1X1M U380 ( .A(test_se), .Y(n374) );
endmodule


module SYS_TOP ( SI, SE, test_mode, scan_clk, scan_rst, SO, REF_CLK, RST_N, 
        UART_CLK, UART_RX_IN, UART_TX_O, parity_error, framing_error, test_si2, 
        test_so2, test_si3, test_so3, test_si4, test_so4, test_si5 );
  input SI, SE, test_mode, scan_clk, scan_rst, REF_CLK, RST_N, UART_CLK,
         UART_RX_IN, test_si2, test_si3, test_si4, test_si5;
  output SO, UART_TX_O, parity_error, framing_error, test_so2, test_so3,
         test_so4;
  wire   Ref_clk_muxed, UART_clk_muxed, UART_RX_clk_internal,
         UART_RX_clk_muxed, UART_TX_clk_internal, UART_TX_clk_muxed, RST_muxed,
         SYNC_RST_domain_1, SYNC_RST_domain_1_muxed, SYNC_RST_domain_2,
         SYNC_RST_domain_2_muxed, OUT_VALID_internal, RX_d_valid_SYNC_internal,
         RdData_valid_internal, Wfull_internal, ALU_EN_internal,
         CLK_EN_internal, WrEN_internal, RdEN_internal, TX_d_valid_internal,
         RX_data_valid_internal, busy_internal, Rempty_internal, Rinc_internal,
         _2_net_, ALU_clk_internal, n1, n2, n3, n4, n5, n6, n7, n8, n10, n11,
         n12, n13, n16, n17, n18, n22, n25, n26, n28, n29, n30, n31, n32, n33,
         n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46;
  wire   [2:0] RX_clock_div_ratio_internal;
  wire   [7:0] REG3_internal;
  wire   [7:0] ALU_OUT_internal;
  wire   [7:0] RX_p_data_SYNC_internal;
  wire   [7:0] Rd_data_internal;
  wire   [3:0] ALU_FUN_internal;
  wire   [3:0] Address_internal;
  wire   [7:0] WrData_internal;
  wire   [7:0] TX_p_data_internal;
  wire   [7:0] RX_P_DATA_internal;
  wire   [7:0] REG2_internal;
  wire   [7:0] Rdata_internal;
  wire   [7:0] REG0_internal;
  wire   [7:0] REG1_internal;
  assign test_so2 = Rd_data_internal[7];

  INVX2M U11 ( .A(n6), .Y(n5) );
  INVX2M U12 ( .A(n8), .Y(n7) );
  OR2X2M U13 ( .A(CLK_EN_internal), .B(n2), .Y(_2_net_) );
  BUFX2M U14 ( .A(Address_internal[0]), .Y(n3) );
  INVX2M U15 ( .A(Rempty_internal), .Y(n1) );
  BUFX2M U16 ( .A(Address_internal[1]), .Y(n4) );
  INVX2M U17 ( .A(SYNC_RST_domain_1_muxed), .Y(n8) );
  INVX2M U18 ( .A(SYNC_RST_domain_2_muxed), .Y(n6) );
  BUFX2M U19 ( .A(test_mode), .Y(n2) );
  DLY1X1M U21 ( .A(n46), .Y(n28) );
  INVXLM U22 ( .A(n44), .Y(n29) );
  INVXLM U23 ( .A(n44), .Y(n30) );
  DLY1X1M U24 ( .A(n43), .Y(n31) );
  DLY1X1M U25 ( .A(n34), .Y(n32) );
  INVXLM U26 ( .A(n45), .Y(n33) );
  INVXLM U27 ( .A(n33), .Y(n34) );
  INVXLM U28 ( .A(n33), .Y(n35) );
  DLY1X1M U29 ( .A(n38), .Y(n36) );
  INVXLM U30 ( .A(n29), .Y(n37) );
  INVXLM U31 ( .A(n37), .Y(n38) );
  INVXLM U32 ( .A(n37), .Y(n39) );
  DLY1X1M U33 ( .A(n42), .Y(n40) );
  INVXLM U34 ( .A(n30), .Y(n41) );
  INVXLM U35 ( .A(n41), .Y(n42) );
  INVXLM U36 ( .A(n41), .Y(n43) );
  INVXLM U37 ( .A(SE), .Y(n44) );
  INVXLM U38 ( .A(n44), .Y(n45) );
  INVXLM U39 ( .A(n44), .Y(n46) );
  mux2X1_0 U1 ( .IN_0(REF_CLK), .IN_1(scan_clk), .SEL(n2), .OUT(Ref_clk_muxed)
         );
  mux2X1_6 U2 ( .IN_0(UART_CLK), .IN_1(scan_clk), .SEL(n2), .OUT(
        UART_clk_muxed) );
  mux2X1_5 U3 ( .IN_0(UART_RX_clk_internal), .IN_1(scan_clk), .SEL(n2), .OUT(
        UART_RX_clk_muxed) );
  mux2X1_4 U4 ( .IN_0(UART_TX_clk_internal), .IN_1(scan_clk), .SEL(n2), .OUT(
        UART_TX_clk_muxed) );
  mux2X1_3 U5 ( .IN_0(RST_N), .IN_1(scan_rst), .SEL(n2), .OUT(RST_muxed) );
  mux2X1_2 U6 ( .IN_0(SYNC_RST_domain_1), .IN_1(scan_rst), .SEL(n2), .OUT(
        SYNC_RST_domain_1_muxed) );
  mux2X1_1 U7 ( .IN_0(SYNC_RST_domain_2), .IN_1(scan_rst), .SEL(n2), .OUT(
        SYNC_RST_domain_2_muxed) );
  RST_SYNC_00000002_test_0 Reset_synchronizer1 ( .RST(RST_muxed), .CLK(
        Ref_clk_muxed), .SYNC_RST(SYNC_RST_domain_1), .test_si(n18), .test_so(
        n17), .test_se(n35) );
  RST_SYNC_00000002_test_1 Reset_synchronizer2 ( .RST(RST_muxed), .CLK(
        UART_clk_muxed), .SYNC_RST(SYNC_RST_domain_2), .test_si(n17), 
        .test_so(n16), .test_se(n39) );
  ClkDiv_test_0 clock_divider_UART_RX ( .i_ref_clk(UART_clk_muxed), .i_rst_n(
        n5), .i_clk_en(1'b1), .i_div_ratio({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        RX_clock_div_ratio_internal}), .o_div_clk(UART_RX_clk_internal), 
        .test_si(n12), .test_so(n11), .test_se(n45) );
  ClkDiv_test_1 clock_divider_UART_TX ( .i_ref_clk(UART_clk_muxed), .i_rst_n(
        n5), .i_clk_en(1'b1), .i_div_ratio(REG3_internal), .o_div_clk(
        UART_TX_clk_internal), .test_si(n11), .test_so(n10), .test_se(n39) );
  SYS_CTRL_00000008_00000004_test_1 System_control ( .ALU_OUT(ALU_OUT_internal), .OUT_VALID(OUT_VALID_internal), .RX_p_data(RX_p_data_SYNC_internal), 
        .RX_d_valid(RX_d_valid_SYNC_internal), .Rd_data(Rd_data_internal), 
        .RdData_valid(RdData_valid_internal), .FIFO_full(Wfull_internal), 
        .CLK(Ref_clk_muxed), .RST(n7), .ALU_EN(ALU_EN_internal), .ALU_FUN(
        ALU_FUN_internal), .CLK_EN(CLK_EN_internal), .Address(Address_internal), .WrEN(WrEN_internal), .RdEN(RdEN_internal), .WrData(WrData_internal), 
        .TX_p_data(TX_p_data_internal), .TX_d_valid(TX_d_valid_internal), 
        .test_si2(test_si5), .test_si1(n16), .test_so2(n13), .test_so1(
        test_so4), .test_se(n32) );
  DATA_SYNC_00000002_00000008_test_1 Data_syncrhonizer ( .unsync_bus(
        RX_P_DATA_internal), .bus_enable(RX_data_valid_internal), .CLK(
        Ref_clk_muxed), .RST(n7), .sync_bus(RX_p_data_SYNC_internal), 
        .enable_pulse(RX_d_valid_SYNC_internal), .test_si(n26), .test_so(n25), 
        .test_se(n36) );
  UART_RX_00000008_test_1 UARTRX ( .CLK(UART_RX_clk_muxed), .RST(n5), .RX_IN(
        UART_RX_IN), .prescale(REG2_internal[7:2]), .PAR_EN(REG2_internal[0]), 
        .PAR_TYP(REG2_internal[1]), .RX_P_DATA(RX_P_DATA_internal), 
        .RX_data_valid(RX_data_valid_internal), .parity_error(parity_error), 
        .framing_error(framing_error), .test_si(n13), .test_se(n28) );
  UART_TX_00000008_test_1 UARTTX ( .CLK(UART_TX_clk_muxed), .RST(n5), .P_DATA(
        Rdata_internal), .Data_Valid(n1), .parity_enable(REG2_internal[0]), 
        .parity_type(REG2_internal[1]), .TX_OUT(UART_TX_O), .busy(
        busy_internal), .test_si2(n10), .test_si1(framing_error), .test_so1(
        n12), .test_se(n40) );
  PULSE_GEN_test_1 Pulse_gen ( .LVL_SIG(busy_internal), .CLK(UART_TX_clk_muxed), .RST(n5), .PULSE_SIG(Rinc_internal), .test_si(n22), .test_se(n39) );
  ASYNC_FIFO_00000008_00000008_00000004_00000002_test_1 FIFO ( .Winc(
        TX_d_valid_internal), .Wrst(n7), .Wclk(Ref_clk_muxed), .Rinc(
        Rinc_internal), .Rrst(n5), .Rclk(UART_TX_clk_muxed), .Wrdata(
        TX_p_data_internal), .Wfull(Wfull_internal), .Rempty(Rempty_internal), 
        .Rdata(Rdata_internal), .test_si2(test_si2), .test_si1(n25), 
        .test_so2(n22), .test_so1(SO), .test_se(SE) );
  MUX_prescale Prescale_MUX ( .prescale(REG2_internal[7:2]), .OUT(
        RX_clock_div_ratio_internal) );
  CLK_gate clock_gating_ALU ( .CLK_EN(_2_net_), .CLK(Ref_clk_muxed), 
        .GATED_CLK(ALU_clk_internal) );
  ALU_00000008_00000008_test_1 ALU1 ( .A(REG0_internal), .B(REG1_internal), 
        .ALU_FUN(ALU_FUN_internal), .CLK(ALU_clk_internal), .RST(n7), .ALU_EN(
        ALU_EN_internal), .ALU_OUT(ALU_OUT_internal), .OUT_VALID(
        OUT_VALID_internal), .test_si(SI), .test_so(n26), .test_se(n31) );
  Register_file_00000008_00000004_test_1 Regfile ( .WrData(WrData_internal), 
        .Address({Address_internal[3:2], n4, n3}), .WrEn(WrEN_internal), 
        .RdEn(RdEN_internal), .CLK(Ref_clk_muxed), .RST(n7), .RdData(
        Rd_data_internal), .RdData_valid(RdData_valid_internal), .REG0(
        REG0_internal), .REG1(REG1_internal), .REG2(REG2_internal), .REG3(
        REG3_internal), .test_si3(test_si4), .test_si2(test_si3), .test_si1(
        Rinc_internal), .test_so2(n18), .test_so1(test_so3), .test_se(SE) );
endmodule

