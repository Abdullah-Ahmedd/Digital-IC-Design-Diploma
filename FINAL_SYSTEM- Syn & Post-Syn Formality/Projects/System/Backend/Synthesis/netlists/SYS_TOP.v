/////////////////////////////////////////////////////////////
// Created by: Synopsys DC Expert(TM) in wire load mode
// Version   : K-2015.06
// Date      : Wed Oct  1 05:53:17 2025
/////////////////////////////////////////////////////////////


module RST_SYNC_00000002_0 ( RST, CLK, SYNC_RST );
  input RST, CLK;
  output SYNC_RST;

  wire   [1:0] sync_reg;

  DFFRQX2M \sync_reg_reg[1]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(sync_reg[1])
         );
  DFFRQX1M \sync_reg_reg[0]  ( .D(sync_reg[1]), .CK(CLK), .RN(RST), .Q(
        sync_reg[0]) );
  DFFRQX1M SYNC_RST_reg ( .D(sync_reg[0]), .CK(CLK), .RN(RST), .Q(SYNC_RST) );
endmodule


module RST_SYNC_00000002_1 ( RST, CLK, SYNC_RST );
  input RST, CLK;
  output SYNC_RST;

  wire   [1:0] sync_reg;

  DFFRQX2M SYNC_RST_reg ( .D(sync_reg[0]), .CK(CLK), .RN(RST), .Q(SYNC_RST) );
  DFFRQX2M \sync_reg_reg[0]  ( .D(sync_reg[1]), .CK(CLK), .RN(RST), .Q(
        sync_reg[0]) );
  DFFRQX2M \sync_reg_reg[1]  ( .D(1'b1), .CK(CLK), .RN(RST), .Q(sync_reg[1])
         );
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


module ClkDiv_0 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N2, div_clk, odd_edge_tog, N16, N17, N18, N19, N20, N21, N22, N23,
         n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n1, n2, n3, n4, n5,
         n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n27, n28, n29, n30,
         n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44,
         n45, n46, n47, n48, n49, n50, n51, n52;
  wire   [7:0] count;
  wire   [6:0] Counter_half;

  ClkDiv_0_DW01_inc_0 add_48 ( .A(count), .SUM({N23, N22, N21, N20, N19, N18, 
        N17, N16}) );
  DFFSQX2M odd_edge_tog_reg ( .D(n17), .CK(i_ref_clk), .SN(i_rst_n), .Q(
        odd_edge_tog) );
  DFFRX1M \count_reg[6]  ( .D(n20), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[6]), 
        .QN(n14) );
  DFFRX1M \count_reg[5]  ( .D(n21), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[5]), 
        .QN(n13) );
  DFFRX1M \count_reg[4]  ( .D(n22), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[4]), 
        .QN(n12) );
  DFFRX1M \count_reg[3]  ( .D(n23), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[3]), 
        .QN(n11) );
  DFFRX1M \count_reg[2]  ( .D(n24), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[2]), 
        .QN(n10) );
  DFFRX1M \count_reg[1]  ( .D(n25), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[1]), 
        .QN(n9) );
  DFFRX1M \count_reg[0]  ( .D(n26), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[0]), 
        .QN(n7) );
  DFFRX1M div_clk_reg ( .D(n18), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_clk) );
  DFFRX1M \count_reg[7]  ( .D(n19), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[7]), 
        .QN(n15) );
  OR2X2M U3 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n1) );
  MX2X2M U4 ( .A(i_ref_clk), .B(div_clk), .S0(N2), .Y(o_div_clk) );
  NOR2BX2M U5 ( .AN(i_clk_en), .B(n51), .Y(N2) );
  INVX2M U6 ( .A(i_div_ratio[5]), .Y(n6) );
  CLKINVX1M U7 ( .A(i_div_ratio[1]), .Y(Counter_half[0]) );
  OAI2BB1X1M U8 ( .A0N(i_div_ratio[1]), .A1N(i_div_ratio[2]), .B0(n1), .Y(
        Counter_half[1]) );
  OR2X1M U9 ( .A(n1), .B(i_div_ratio[3]), .Y(n2) );
  OAI2BB1X1M U10 ( .A0N(n1), .A1N(i_div_ratio[3]), .B0(n2), .Y(Counter_half[2]) );
  NOR2X1M U11 ( .A(n2), .B(i_div_ratio[4]), .Y(n3) );
  AO21XLM U12 ( .A0(n2), .A1(i_div_ratio[4]), .B0(n3), .Y(Counter_half[3]) );
  CLKNAND2X2M U13 ( .A(n3), .B(n6), .Y(n4) );
  OAI21X1M U14 ( .A0(n3), .A1(n6), .B0(n4), .Y(Counter_half[4]) );
  XNOR2X1M U15 ( .A(i_div_ratio[6]), .B(n4), .Y(Counter_half[5]) );
  NOR2X1M U16 ( .A(i_div_ratio[6]), .B(n4), .Y(n5) );
  CLKXOR2X2M U17 ( .A(i_div_ratio[7]), .B(n5), .Y(Counter_half[6]) );
  OAI2BB2X1M U18 ( .B0(N2), .B1(n7), .A0N(N16), .A1N(n8), .Y(n26) );
  OAI2BB2X1M U19 ( .B0(N2), .B1(n9), .A0N(N17), .A1N(n8), .Y(n25) );
  OAI2BB2X1M U20 ( .B0(N2), .B1(n10), .A0N(N18), .A1N(n8), .Y(n24) );
  OAI2BB2X1M U21 ( .B0(N2), .B1(n11), .A0N(N19), .A1N(n8), .Y(n23) );
  OAI2BB2X1M U22 ( .B0(N2), .B1(n12), .A0N(N20), .A1N(n8), .Y(n22) );
  OAI2BB2X1M U23 ( .B0(N2), .B1(n13), .A0N(N21), .A1N(n8), .Y(n21) );
  OAI2BB2X1M U24 ( .B0(N2), .B1(n14), .A0N(N22), .A1N(n8), .Y(n20) );
  OAI2BB2X1M U25 ( .B0(N2), .B1(n15), .A0N(N23), .A1N(n8), .Y(n19) );
  AND3X1M U26 ( .A(n16), .B(n27), .C(N2), .Y(n8) );
  CLKXOR2X2M U27 ( .A(div_clk), .B(n28), .Y(n18) );
  AOI21BX1M U28 ( .A0(n27), .A1(n16), .B0N(N2), .Y(n28) );
  NAND3BX1M U29 ( .AN(i_div_ratio[0]), .B(n29), .C(n30), .Y(n16) );
  XNOR2X1M U30 ( .A(odd_edge_tog), .B(n31), .Y(n17) );
  NAND2BX1M U31 ( .AN(n27), .B(N2), .Y(n31) );
  CLKNAND2X2M U32 ( .A(n32), .B(i_div_ratio[0]), .Y(n27) );
  MXI2X1M U33 ( .A(n33), .B(n34), .S0(odd_edge_tog), .Y(n32) );
  CLKNAND2X2M U34 ( .A(n30), .B(n29), .Y(n34) );
  AND4X1M U35 ( .A(n35), .B(n36), .C(n37), .D(n38), .Y(n29) );
  CLKXOR2X2M U36 ( .A(n11), .B(Counter_half[3]), .Y(n38) );
  CLKXOR2X2M U37 ( .A(n12), .B(Counter_half[4]), .Y(n37) );
  CLKXOR2X2M U38 ( .A(n13), .B(Counter_half[5]), .Y(n36) );
  CLKXOR2X2M U39 ( .A(n14), .B(Counter_half[6]), .Y(n35) );
  AND4X1M U40 ( .A(n39), .B(n40), .C(n41), .D(n15), .Y(n30) );
  CLKXOR2X2M U41 ( .A(n7), .B(Counter_half[0]), .Y(n41) );
  CLKXOR2X2M U42 ( .A(n9), .B(Counter_half[1]), .Y(n40) );
  CLKXOR2X2M U43 ( .A(n10), .B(Counter_half[2]), .Y(n39) );
  CLKNAND2X2M U44 ( .A(n42), .B(n43), .Y(n33) );
  NOR4X1M U45 ( .A(count[7]), .B(n44), .C(n45), .D(n46), .Y(n43) );
  CLKXOR2X2M U46 ( .A(i_div_ratio[3]), .B(count[2]), .Y(n46) );
  CLKXOR2X2M U47 ( .A(i_div_ratio[2]), .B(count[1]), .Y(n45) );
  CLKXOR2X2M U48 ( .A(i_div_ratio[1]), .B(count[0]), .Y(n44) );
  NOR4X1M U49 ( .A(n47), .B(n48), .C(n49), .D(n50), .Y(n42) );
  CLKXOR2X2M U50 ( .A(i_div_ratio[7]), .B(count[6]), .Y(n50) );
  CLKXOR2X2M U51 ( .A(i_div_ratio[6]), .B(count[5]), .Y(n49) );
  CLKXOR2X2M U52 ( .A(i_div_ratio[5]), .B(count[4]), .Y(n48) );
  CLKXOR2X2M U53 ( .A(i_div_ratio[4]), .B(count[3]), .Y(n47) );
  NOR4BX1M U54 ( .AN(n52), .B(i_div_ratio[2]), .C(i_div_ratio[3]), .D(
        i_div_ratio[1]), .Y(n51) );
  NOR4X1M U55 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n52) );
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


module ClkDiv_1 ( i_ref_clk, i_rst_n, i_clk_en, i_div_ratio, o_div_clk );
  input [7:0] i_div_ratio;
  input i_ref_clk, i_rst_n, i_clk_en;
  output o_div_clk;
  wire   N2, div_clk, odd_edge_tog, N16, N17, N18, N19, N20, N21, N22, N23, n1,
         n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40,
         n41, n42, n43, n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54,
         n55, n56, n57, n58, n59, n60, n61, n62;
  wire   [7:0] count;
  wire   [6:0] Counter_half;

  ClkDiv_1_DW01_inc_0 add_48 ( .A(count), .SUM({N23, N22, N21, N20, N19, N18, 
        N17, N16}) );
  DFFRQX2M div_clk_reg ( .D(n61), .CK(i_ref_clk), .RN(i_rst_n), .Q(div_clk) );
  DFFSQX2M odd_edge_tog_reg ( .D(n62), .CK(i_ref_clk), .SN(i_rst_n), .Q(
        odd_edge_tog) );
  DFFRQX2M \count_reg[7]  ( .D(n60), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[7]) );
  DFFRQX2M \count_reg[0]  ( .D(n53), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[0]) );
  DFFRQX2M \count_reg[4]  ( .D(n57), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[4]) );
  DFFRQX2M \count_reg[3]  ( .D(n56), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[3]) );
  DFFRQX2M \count_reg[1]  ( .D(n54), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[1]) );
  DFFRQX2M \count_reg[6]  ( .D(n59), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[6]) );
  DFFRQX2M \count_reg[5]  ( .D(n58), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[5]) );
  DFFRQX2M \count_reg[2]  ( .D(n55), .CK(i_ref_clk), .RN(i_rst_n), .Q(count[2]) );
  MX2X2M U3 ( .A(i_ref_clk), .B(div_clk), .S0(N2), .Y(o_div_clk) );
  NOR2BX2M U4 ( .AN(i_clk_en), .B(n51), .Y(N2) );
  OR2X2M U5 ( .A(i_div_ratio[2]), .B(i_div_ratio[1]), .Y(n1) );
  INVX2M U6 ( .A(i_div_ratio[5]), .Y(n6) );
  CLKINVX1M U7 ( .A(i_div_ratio[1]), .Y(Counter_half[0]) );
  OAI2BB1X1M U8 ( .A0N(i_div_ratio[1]), .A1N(i_div_ratio[2]), .B0(n1), .Y(
        Counter_half[1]) );
  OR2X1M U9 ( .A(n1), .B(i_div_ratio[3]), .Y(n2) );
  OAI2BB1X1M U10 ( .A0N(n1), .A1N(i_div_ratio[3]), .B0(n2), .Y(Counter_half[2]) );
  NOR2X1M U11 ( .A(n2), .B(i_div_ratio[4]), .Y(n3) );
  AO21XLM U12 ( .A0(n2), .A1(i_div_ratio[4]), .B0(n3), .Y(Counter_half[3]) );
  CLKNAND2X2M U13 ( .A(n3), .B(n6), .Y(n4) );
  OAI21X1M U14 ( .A0(n3), .A1(n6), .B0(n4), .Y(Counter_half[4]) );
  XNOR2X1M U15 ( .A(i_div_ratio[6]), .B(n4), .Y(Counter_half[5]) );
  NOR2X1M U16 ( .A(i_div_ratio[6]), .B(n4), .Y(n5) );
  CLKXOR2X2M U17 ( .A(i_div_ratio[7]), .B(n5), .Y(Counter_half[6]) );
  OAI2BB2X1M U18 ( .B0(N2), .B1(n7), .A0N(N16), .A1N(n8), .Y(n53) );
  OAI2BB2X1M U19 ( .B0(N2), .B1(n9), .A0N(N17), .A1N(n8), .Y(n54) );
  OAI2BB2X1M U20 ( .B0(N2), .B1(n10), .A0N(N18), .A1N(n8), .Y(n55) );
  OAI2BB2X1M U21 ( .B0(N2), .B1(n11), .A0N(N19), .A1N(n8), .Y(n56) );
  OAI2BB2X1M U22 ( .B0(N2), .B1(n12), .A0N(N20), .A1N(n8), .Y(n57) );
  OAI2BB2X1M U23 ( .B0(N2), .B1(n13), .A0N(N21), .A1N(n8), .Y(n58) );
  OAI2BB2X1M U24 ( .B0(N2), .B1(n14), .A0N(N22), .A1N(n8), .Y(n59) );
  OAI2BB2X1M U25 ( .B0(N2), .B1(n15), .A0N(N23), .A1N(n8), .Y(n60) );
  AND3X1M U26 ( .A(n16), .B(n27), .C(N2), .Y(n8) );
  CLKXOR2X2M U27 ( .A(div_clk), .B(n28), .Y(n61) );
  AOI21BX1M U28 ( .A0(n27), .A1(n16), .B0N(N2), .Y(n28) );
  NAND3BX1M U29 ( .AN(i_div_ratio[0]), .B(n29), .C(n30), .Y(n16) );
  XNOR2X1M U30 ( .A(odd_edge_tog), .B(n31), .Y(n62) );
  NAND2BX1M U31 ( .AN(n27), .B(N2), .Y(n31) );
  CLKNAND2X2M U32 ( .A(n32), .B(i_div_ratio[0]), .Y(n27) );
  MXI2X1M U33 ( .A(n33), .B(n34), .S0(odd_edge_tog), .Y(n32) );
  CLKNAND2X2M U34 ( .A(n30), .B(n29), .Y(n34) );
  AND4X1M U35 ( .A(n35), .B(n36), .C(n37), .D(n38), .Y(n29) );
  CLKXOR2X2M U36 ( .A(n11), .B(Counter_half[3]), .Y(n38) );
  CLKINVX1M U37 ( .A(count[3]), .Y(n11) );
  CLKXOR2X2M U38 ( .A(n12), .B(Counter_half[4]), .Y(n37) );
  CLKINVX1M U39 ( .A(count[4]), .Y(n12) );
  CLKXOR2X2M U40 ( .A(n13), .B(Counter_half[5]), .Y(n36) );
  CLKINVX1M U41 ( .A(count[5]), .Y(n13) );
  CLKXOR2X2M U42 ( .A(n14), .B(Counter_half[6]), .Y(n35) );
  CLKINVX1M U43 ( .A(count[6]), .Y(n14) );
  AND4X1M U44 ( .A(n39), .B(n40), .C(n41), .D(n15), .Y(n30) );
  CLKINVX1M U45 ( .A(count[7]), .Y(n15) );
  CLKXOR2X2M U46 ( .A(n7), .B(Counter_half[0]), .Y(n41) );
  CLKINVX1M U47 ( .A(count[0]), .Y(n7) );
  CLKXOR2X2M U48 ( .A(n9), .B(Counter_half[1]), .Y(n40) );
  CLKINVX1M U49 ( .A(count[1]), .Y(n9) );
  CLKXOR2X2M U50 ( .A(n10), .B(Counter_half[2]), .Y(n39) );
  CLKINVX1M U51 ( .A(count[2]), .Y(n10) );
  CLKNAND2X2M U52 ( .A(n42), .B(n43), .Y(n33) );
  NOR4X1M U53 ( .A(count[7]), .B(n44), .C(n45), .D(n46), .Y(n43) );
  CLKXOR2X2M U54 ( .A(i_div_ratio[3]), .B(count[2]), .Y(n46) );
  CLKXOR2X2M U55 ( .A(i_div_ratio[2]), .B(count[1]), .Y(n45) );
  CLKXOR2X2M U56 ( .A(i_div_ratio[1]), .B(count[0]), .Y(n44) );
  NOR4X1M U57 ( .A(n47), .B(n48), .C(n49), .D(n50), .Y(n42) );
  CLKXOR2X2M U58 ( .A(i_div_ratio[7]), .B(count[6]), .Y(n50) );
  CLKXOR2X2M U59 ( .A(i_div_ratio[6]), .B(count[5]), .Y(n49) );
  CLKXOR2X2M U60 ( .A(i_div_ratio[5]), .B(count[4]), .Y(n48) );
  CLKXOR2X2M U61 ( .A(i_div_ratio[4]), .B(count[3]), .Y(n47) );
  NOR4BX1M U62 ( .AN(n52), .B(i_div_ratio[2]), .C(i_div_ratio[3]), .D(
        i_div_ratio[1]), .Y(n51) );
  NOR4X1M U63 ( .A(i_div_ratio[7]), .B(i_div_ratio[6]), .C(i_div_ratio[5]), 
        .D(i_div_ratio[4]), .Y(n52) );
endmodule


module SYS_CTRL_00000008_00000004 ( ALU_OUT, OUT_VALID, RX_p_data, RX_d_valid, 
        Rd_data, RdData_valid, FIFO_full, CLK, RST, ALU_EN, ALU_FUN, CLK_EN, 
        Address, WrEN, RdEN, WrData, TX_p_data, TX_d_valid, clk_div_en );
  input [7:0] ALU_OUT;
  input [7:0] RX_p_data;
  input [7:0] Rd_data;
  output [3:0] ALU_FUN;
  output [3:0] Address;
  output [7:0] WrData;
  output [7:0] TX_p_data;
  input OUT_VALID, RX_d_valid, RdData_valid, FIFO_full, CLK, RST;
  output ALU_EN, CLK_EN, WrEN, RdEN, TX_d_valid, clk_div_en;
  wire   N257, n15, n16, n17, n18, n19, n20, n21, n22, n32, n33, n34, n35, n36,
         n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49, n50,
         n51, n52, n53, n54, n55, n56, n57, n58, n59, n60, n61, n62, n63, n64,
         n65, n66, n67, n68, n69, n70, n71, n72, n73, n74, n75, n76, n77, n78,
         n79, n80, n81, n82, n83, n84, n85, n86, n87, n88, n89, n90, n91, n92,
         n93, n94, n95, n96, n97, n98, n99, n100, n101, n102, n103, n104, n105,
         n106, n107, n108, n109, n110, n111, n112, n113, n114, n115, n116,
         n117, n118, n119, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14,
         n23, n24, n25, n26, n27, n28, n29, n30, n31, n120, n121, n122, n123,
         n124, n125, n126, n127, n128, n129, n130, n131, n132, n133, n134,
         n135, n136, n137, n138, n139, n140, n141, n142, n143;
  wire   [3:0] Current_state;
  wire   [7:0] command;
  wire   [7:0] RF_Data;
  wire   [7:0] command_reg;

  DFFRX1M \TX_data_reg[7]  ( .D(n95), .CK(CLK), .RN(RST), .QN(n15) );
  DFFRX1M \TX_data_reg[6]  ( .D(n94), .CK(CLK), .RN(RST), .QN(n16) );
  DFFRX1M \TX_data_reg[5]  ( .D(n93), .CK(CLK), .RN(RST), .QN(n17) );
  DFFRX1M \TX_data_reg[4]  ( .D(n92), .CK(CLK), .RN(RST), .QN(n18) );
  DFFRX1M \TX_data_reg[3]  ( .D(n91), .CK(CLK), .RN(RST), .QN(n19) );
  DFFRX1M \TX_data_reg[2]  ( .D(n90), .CK(CLK), .RN(RST), .QN(n20) );
  DFFRX1M \TX_data_reg[1]  ( .D(n89), .CK(CLK), .RN(RST), .QN(n21) );
  DFFRX1M \TX_data_reg[0]  ( .D(n88), .CK(CLK), .RN(RST), .QN(n22) );
  DFFRQX2M \Current_state_reg[2]  ( .D(n117), .CK(CLK), .RN(RST), .Q(
        Current_state[2]) );
  DFFRQX2M \Current_state_reg[3]  ( .D(n118), .CK(CLK), .RN(RST), .Q(
        Current_state[3]) );
  DFFRQX2M \Current_state_reg[1]  ( .D(n116), .CK(CLK), .RN(RST), .Q(
        Current_state[1]) );
  DFFRQX2M \Current_state_reg[0]  ( .D(n119), .CK(CLK), .RN(RST), .Q(
        Current_state[0]) );
  DFFRQX1M WrEN_reg ( .D(N257), .CK(CLK), .RN(RST), .Q(WrEN) );
  DFFRQX1M \command_reg_reg[5]  ( .D(n109), .CK(CLK), .RN(n130), .Q(
        command_reg[5]) );
  DFFRQX1M \command_reg_reg[2]  ( .D(n106), .CK(CLK), .RN(n130), .Q(
        command_reg[2]) );
  DFFRQX1M \command_reg_reg[7]  ( .D(n111), .CK(CLK), .RN(n130), .Q(
        command_reg[7]) );
  DFFRQX1M \command_reg_reg[6]  ( .D(n110), .CK(CLK), .RN(n130), .Q(
        command_reg[6]) );
  DFFRQX1M \command_reg_reg[4]  ( .D(n108), .CK(CLK), .RN(n130), .Q(
        command_reg[4]) );
  DFFRQX1M \command_reg_reg[3]  ( .D(n107), .CK(CLK), .RN(n130), .Q(
        command_reg[3]) );
  DFFRQX1M \command_reg_reg[1]  ( .D(n105), .CK(CLK), .RN(n130), .Q(
        command_reg[1]) );
  DFFRQX1M \command_reg_reg[0]  ( .D(n104), .CK(CLK), .RN(n130), .Q(
        command_reg[0]) );
  DFFRQX1M RdEN_reg ( .D(n138), .CK(CLK), .RN(RST), .Q(RdEN) );
  DFFRQX1M \ALU_FUN_reg[3]  ( .D(n87), .CK(CLK), .RN(RST), .Q(ALU_FUN[3]) );
  DFFRQX1M \ALU_FUN_reg[2]  ( .D(n86), .CK(CLK), .RN(RST), .Q(ALU_FUN[2]) );
  DFFRQX1M \ALU_FUN_reg[1]  ( .D(n85), .CK(CLK), .RN(RST), .Q(ALU_FUN[1]) );
  DFFRQX1M \ALU_FUN_reg[0]  ( .D(n84), .CK(CLK), .RN(RST), .Q(ALU_FUN[0]) );
  DFFRQX1M \RF_Data_reg[7]  ( .D(n103), .CK(CLK), .RN(n130), .Q(RF_Data[7]) );
  DFFRQX1M \RF_Data_reg[6]  ( .D(n102), .CK(CLK), .RN(n130), .Q(RF_Data[6]) );
  DFFRQX1M \RF_Data_reg[5]  ( .D(n101), .CK(CLK), .RN(n130), .Q(RF_Data[5]) );
  DFFRQX1M \RF_Data_reg[4]  ( .D(n100), .CK(CLK), .RN(n130), .Q(RF_Data[4]) );
  DFFRQX1M \Address_reg[3]  ( .D(n115), .CK(CLK), .RN(RST), .Q(Address[3]) );
  DFFRQX1M \Address_reg[2]  ( .D(n114), .CK(CLK), .RN(RST), .Q(Address[2]) );
  DFFRQX1M \Address_reg[1]  ( .D(n113), .CK(CLK), .RN(n130), .Q(Address[1]) );
  DFFRQX1M \RF_Data_reg[3]  ( .D(n99), .CK(CLK), .RN(n130), .Q(RF_Data[3]) );
  DFFRQX1M \RF_Data_reg[2]  ( .D(n98), .CK(CLK), .RN(n130), .Q(RF_Data[2]) );
  DFFRQX1M \RF_Data_reg[1]  ( .D(n97), .CK(CLK), .RN(n130), .Q(RF_Data[1]) );
  DFFRQX1M \RF_Data_reg[0]  ( .D(n96), .CK(CLK), .RN(n130), .Q(RF_Data[0]) );
  DFFRQX1M \Address_reg[0]  ( .D(n112), .CK(CLK), .RN(n130), .Q(Address[0]) );
  INVX2M U3 ( .A(1'b0), .Y(clk_div_en) );
  MXI2X1M U5 ( .A(command_reg[5]), .B(n12), .S0(n28), .Y(n3) );
  MXI2X1M U6 ( .A(command_reg[1]), .B(n8), .S0(n28), .Y(n4) );
  AOI21BX2M U7 ( .A0(n142), .A1(n23), .B0N(n25), .Y(n5) );
  OAI222X1M U8 ( .A0(n77), .A1(RX_d_valid), .B0(RdData_valid), .B1(n70), .C0(
        OUT_VALID), .C1(n44), .Y(n63) );
  BUFX2M U9 ( .A(n45), .Y(n129) );
  INVX2M U10 ( .A(n131), .Y(n130) );
  INVX2M U11 ( .A(n70), .Y(n138) );
  INVX2M U12 ( .A(n52), .Y(n136) );
  INVX2M U13 ( .A(n65), .Y(n137) );
  BUFX2M U14 ( .A(n132), .Y(n131) );
  NOR3BX2M U15 ( .AN(n78), .B(n140), .C(n125), .Y(n46) );
  NOR3BX2M U16 ( .AN(n80), .B(command[0]), .C(command[4]), .Y(n75) );
  NOR3BX2M U17 ( .AN(n81), .B(command[0]), .C(command[4]), .Y(n66) );
  OAI31X1M U18 ( .A0(n60), .A1(n128), .A2(n135), .B0(n65), .Y(n56) );
  INVX2M U19 ( .A(n66), .Y(n135) );
  OAI21X2M U20 ( .A0(n133), .A1(n143), .B0(n53), .Y(n116) );
  OAI31X1M U21 ( .A0(n54), .A1(n55), .A2(n56), .B0(n133), .Y(n53) );
  OAI22X1M U22 ( .A0(n52), .A1(n57), .B0(n58), .B1(n47), .Y(n54) );
  OA21X2M U23 ( .A0(n59), .A1(n60), .B0(n57), .Y(n58) );
  NOR4X1M U24 ( .A(n3), .B(n4), .C(command[2]), .D(command[6]), .Y(n80) );
  OAI22X1M U25 ( .A0(n61), .A1(n27), .B0(n62), .B1(n63), .Y(n117) );
  NOR3X2M U26 ( .A(n56), .B(n46), .C(n64), .Y(n62) );
  NOR3X2M U27 ( .A(n59), .B(n52), .C(n60), .Y(n64) );
  AOI2BB1X2M U28 ( .A0N(n76), .A1N(n47), .B0(n63), .Y(n61) );
  AOI31X2M U29 ( .A0(n69), .A1(n59), .A2(n79), .B0(n60), .Y(n76) );
  NOR2X2M U30 ( .A(n66), .B(n75), .Y(n79) );
  INVX2M U31 ( .A(n63), .Y(n133) );
  NAND2BX2M U32 ( .AN(n60), .B(n75), .Y(n57) );
  OAI21X2M U33 ( .A0(n133), .A1(n142), .B0(n67), .Y(n118) );
  OAI31X1M U34 ( .A0(n68), .A1(n33), .A2(n141), .B0(n133), .Y(n67) );
  OAI31X1M U35 ( .A0(n69), .A1(n127), .A2(n60), .B0(n139), .Y(n68) );
  INVX2M U36 ( .A(n55), .Y(n139) );
  AND4X2M U37 ( .A(command[6]), .B(command[2]), .C(n4), .D(n3), .Y(n81) );
  INVX2M U38 ( .A(n125), .Y(n27) );
  AO21XLM U39 ( .A0(ALU_EN), .A1(OUT_VALID), .B0(n138), .Y(n34) );
  NOR2BX2M U40 ( .AN(n34), .B(n44), .Y(n36) );
  NAND4X2M U41 ( .A(n125), .B(n140), .C(n143), .D(n142), .Y(n70) );
  NAND3X2M U42 ( .A(n140), .B(n27), .C(n78), .Y(n52) );
  NAND3X2M U43 ( .A(n125), .B(n140), .C(n78), .Y(n65) );
  OR2X2M U44 ( .A(n51), .B(n52), .Y(n48) );
  NAND3X2M U45 ( .A(command[0]), .B(n80), .C(command[4]), .Y(n59) );
  NAND3X2M U46 ( .A(n70), .B(n71), .C(n44), .Y(n55) );
  INVX2M U47 ( .A(n44), .Y(ALU_EN) );
  NAND3X2M U48 ( .A(command[0]), .B(n81), .C(command[4]), .Y(n69) );
  MX2X2M U49 ( .A(n140), .B(n142), .S0(n125), .Y(n26) );
  INVX2M U50 ( .A(n49), .Y(n141) );
  INVX2M U51 ( .A(n126), .Y(TX_d_valid) );
  NAND3X2M U52 ( .A(n49), .B(n71), .C(n65), .Y(N257) );
  NAND2X2M U53 ( .A(n143), .B(n27), .Y(n74) );
  INVX2M U54 ( .A(RST), .Y(n132) );
  NOR4X1M U55 ( .A(n46), .B(n141), .C(n136), .D(n137), .Y(n77) );
  OAI21X2M U56 ( .A0(n61), .A1(n140), .B0(n72), .Y(n119) );
  OAI31X1M U57 ( .A0(n73), .A1(n46), .A2(n137), .B0(n133), .Y(n72) );
  OAI32X1M U58 ( .A0(n74), .A1(Current_state[0]), .A2(n134), .B0(n52), .B1(n57), .Y(n73) );
  INVX2M U59 ( .A(RX_d_valid), .Y(n134) );
  INVX2M U60 ( .A(Current_state[0]), .Y(n140) );
  NOR2X2M U61 ( .A(n143), .B(Current_state[3]), .Y(n78) );
  INVX2M U62 ( .A(Current_state[1]), .Y(n143) );
  MX2X2M U63 ( .A(command_reg[6]), .B(n13), .S0(n28), .Y(command[6]) );
  NOR2X2M U64 ( .A(n140), .B(n123), .Y(n13) );
  INVX2M U65 ( .A(RX_p_data[6]), .Y(n123) );
  BUFX2M U66 ( .A(Current_state[2]), .Y(n125) );
  MX2X2M U67 ( .A(command_reg[2]), .B(n9), .S0(n28), .Y(command[2]) );
  NOR2X2M U68 ( .A(n140), .B(n31), .Y(n9) );
  INVX2M U69 ( .A(RX_p_data[2]), .Y(n31) );
  INVX2M U70 ( .A(n24), .Y(n28) );
  NAND3BX2M U71 ( .AN(Current_state[3]), .B(n143), .C(n27), .Y(n24) );
  NOR2X2M U72 ( .A(n140), .B(n122), .Y(n12) );
  INVX2M U73 ( .A(RX_p_data[5]), .Y(n122) );
  NOR2X2M U74 ( .A(n140), .B(n30), .Y(n8) );
  INVX2M U75 ( .A(RX_p_data[1]), .Y(n30) );
  AOI211X2M U76 ( .A0(RX_d_valid), .A1(n136), .B0(n137), .C0(n141), .Y(n51) );
  NOR3X2M U77 ( .A(Current_state[1]), .B(n125), .C(n142), .Y(CLK_EN) );
  OAI21X2M U78 ( .A0(n34), .A1(n22), .B0(n35), .Y(n88) );
  AOI22X1M U79 ( .A0(ALU_OUT[0]), .A1(n36), .B0(Rd_data[0]), .B1(n138), .Y(n35) );
  OAI21X2M U80 ( .A0(n34), .A1(n21), .B0(n37), .Y(n89) );
  AOI22X1M U81 ( .A0(ALU_OUT[1]), .A1(n36), .B0(Rd_data[1]), .B1(n138), .Y(n37) );
  OAI21X2M U82 ( .A0(n34), .A1(n20), .B0(n38), .Y(n90) );
  AOI22X1M U83 ( .A0(ALU_OUT[2]), .A1(n36), .B0(Rd_data[2]), .B1(n138), .Y(n38) );
  OAI21X2M U84 ( .A0(n34), .A1(n19), .B0(n39), .Y(n91) );
  AOI22X1M U85 ( .A0(ALU_OUT[3]), .A1(n36), .B0(Rd_data[3]), .B1(n138), .Y(n39) );
  OAI21X2M U86 ( .A0(n34), .A1(n18), .B0(n40), .Y(n92) );
  AOI22X1M U87 ( .A0(ALU_OUT[4]), .A1(n36), .B0(Rd_data[4]), .B1(n138), .Y(n40) );
  OAI21X2M U88 ( .A0(n34), .A1(n17), .B0(n41), .Y(n93) );
  AOI22X1M U89 ( .A0(ALU_OUT[5]), .A1(n36), .B0(Rd_data[5]), .B1(n138), .Y(n41) );
  OAI21X2M U90 ( .A0(n34), .A1(n16), .B0(n42), .Y(n94) );
  AOI22X1M U91 ( .A0(ALU_OUT[6]), .A1(n36), .B0(Rd_data[6]), .B1(n138), .Y(n42) );
  OAI21X2M U92 ( .A0(n34), .A1(n15), .B0(n43), .Y(n95) );
  AOI22X1M U93 ( .A0(ALU_OUT[7]), .A1(n36), .B0(Rd_data[7]), .B1(n138), .Y(n43) );
  NAND4X2M U94 ( .A(Current_state[0]), .B(n143), .C(n27), .D(n142), .Y(n128)
         );
  NAND2X2M U95 ( .A(Current_state[0]), .B(CLK_EN), .Y(n44) );
  NAND3X2M U96 ( .A(n125), .B(Current_state[0]), .C(n78), .Y(n49) );
  INVX2M U97 ( .A(Current_state[3]), .Y(n142) );
  OAI211X2M U98 ( .A0(n29), .A1(n48), .B0(n49), .C0(n50), .Y(n112) );
  NAND2X2M U99 ( .A(Address[0]), .B(n51), .Y(n50) );
  MX2X2M U100 ( .A(command_reg[4]), .B(n11), .S0(n28), .Y(command[4]) );
  NOR2X2M U101 ( .A(n140), .B(n121), .Y(n11) );
  INVX2M U102 ( .A(RX_p_data[4]), .Y(n121) );
  MX2X2M U103 ( .A(RF_Data[0]), .B(RX_p_data[0]), .S0(n5), .Y(WrData[0]) );
  MX2X2M U104 ( .A(RF_Data[1]), .B(RX_p_data[1]), .S0(n5), .Y(WrData[1]) );
  MX2X2M U105 ( .A(RF_Data[2]), .B(RX_p_data[2]), .S0(n5), .Y(WrData[2]) );
  MX2X2M U106 ( .A(RF_Data[3]), .B(RX_p_data[3]), .S0(n5), .Y(WrData[3]) );
  MX2X2M U107 ( .A(RF_Data[4]), .B(RX_p_data[4]), .S0(n5), .Y(WrData[4]) );
  MX2X2M U108 ( .A(RF_Data[5]), .B(RX_p_data[5]), .S0(n5), .Y(WrData[5]) );
  MX2X2M U109 ( .A(RF_Data[6]), .B(RX_p_data[6]), .S0(n5), .Y(WrData[6]) );
  MX2X2M U110 ( .A(RF_Data[7]), .B(RX_p_data[7]), .S0(n5), .Y(WrData[7]) );
  NAND2X2M U111 ( .A(command[7]), .B(command[3]), .Y(n60) );
  MX2X2M U112 ( .A(command_reg[7]), .B(n14), .S0(n28), .Y(command[7]) );
  MX2X2M U113 ( .A(command_reg[3]), .B(n10), .S0(n28), .Y(command[3]) );
  NOR2X2M U114 ( .A(n140), .B(n124), .Y(n14) );
  OAI2BB2X1M U115 ( .B0(n129), .B1(n121), .A0N(RF_Data[4]), .A1N(n129), .Y(
        n100) );
  OAI2BB2X1M U116 ( .B0(n129), .B1(n122), .A0N(RF_Data[5]), .A1N(n129), .Y(
        n101) );
  OAI2BB2X1M U117 ( .B0(n129), .B1(n123), .A0N(RF_Data[6]), .A1N(n129), .Y(
        n102) );
  OAI2BB2X1M U118 ( .B0(n129), .B1(n124), .A0N(RF_Data[7]), .A1N(n129), .Y(
        n103) );
  OAI2BB2X1M U119 ( .B0(n30), .B1(n48), .A0N(Address[1]), .A1N(n51), .Y(n113)
         );
  OAI2BB2X1M U120 ( .B0(n31), .B1(n48), .A0N(Address[2]), .A1N(n51), .Y(n114)
         );
  OAI2BB2X1M U121 ( .B0(n120), .B1(n48), .A0N(Address[3]), .A1N(n51), .Y(n115)
         );
  OAI2BB2X1M U122 ( .B0(n29), .B1(n129), .A0N(RF_Data[0]), .A1N(n129), .Y(n96)
         );
  OAI2BB2X1M U123 ( .B0(n30), .B1(n129), .A0N(RF_Data[1]), .A1N(n129), .Y(n97)
         );
  OAI2BB2X1M U124 ( .B0(n31), .B1(n129), .A0N(RF_Data[2]), .A1N(n129), .Y(n98)
         );
  OAI2BB2X1M U125 ( .B0(n120), .B1(n129), .A0N(RF_Data[3]), .A1N(n129), .Y(n99) );
  BUFX2M U126 ( .A(n82), .Y(n126) );
  NAND3X2M U127 ( .A(Current_state[1]), .B(Current_state[3]), .C(n83), .Y(n82)
         );
  NOR3X2M U128 ( .A(Current_state[0]), .B(FIFO_full), .C(n125), .Y(n83) );
  NAND2X2M U129 ( .A(n46), .B(RX_d_valid), .Y(n45) );
  NOR2X2M U130 ( .A(n140), .B(n120), .Y(n10) );
  INVX2M U131 ( .A(RX_p_data[3]), .Y(n120) );
  MX2X2M U132 ( .A(command_reg[0]), .B(n7), .S0(n6), .Y(command[0]) );
  NOR3BX2M U133 ( .AN(n27), .B(Current_state[3]), .C(Current_state[1]), .Y(n6)
         );
  NOR2X2M U134 ( .A(n29), .B(n140), .Y(n7) );
  INVX2M U135 ( .A(RX_p_data[0]), .Y(n29) );
  OR2X2M U136 ( .A(n143), .B(n27), .Y(n23) );
  MX2X2M U137 ( .A(n27), .B(n26), .S0(Current_state[1]), .Y(n25) );
  NAND4X2M U138 ( .A(Current_state[0]), .B(n143), .C(n27), .D(n142), .Y(n127)
         );
  NAND4X2M U139 ( .A(Current_state[0]), .B(n143), .C(n27), .D(n142), .Y(n47)
         );
  NAND4X2M U140 ( .A(n125), .B(Current_state[0]), .C(n143), .D(n142), .Y(n71)
         );
  NAND2X2M U141 ( .A(RX_d_valid), .B(n33), .Y(n32) );
  NOR2BX2M U142 ( .AN(CLK_EN), .B(Current_state[0]), .Y(n33) );
  OAI2BB2X1M U143 ( .B0(n29), .B1(n128), .A0N(command_reg[0]), .A1N(n128), .Y(
        n104) );
  OAI2BB2X1M U144 ( .B0(n30), .B1(n127), .A0N(command_reg[1]), .A1N(n127), .Y(
        n105) );
  OAI2BB2X1M U145 ( .B0(n120), .B1(n128), .A0N(command_reg[3]), .A1N(n128), 
        .Y(n107) );
  OAI2BB2X1M U146 ( .B0(n121), .B1(n127), .A0N(command_reg[4]), .A1N(n127), 
        .Y(n108) );
  OAI2BB2X1M U147 ( .B0(n123), .B1(n128), .A0N(command_reg[6]), .A1N(n128), 
        .Y(n110) );
  OAI2BB2X1M U148 ( .B0(n124), .B1(n127), .A0N(command_reg[7]), .A1N(n127), 
        .Y(n111) );
  OAI2BB2X1M U149 ( .B0(n31), .B1(n47), .A0N(command_reg[2]), .A1N(n47), .Y(
        n106) );
  OAI2BB2X1M U150 ( .B0(n122), .B1(n47), .A0N(command_reg[5]), .A1N(n47), .Y(
        n109) );
  NOR2X2M U151 ( .A(n22), .B(n126), .Y(TX_p_data[0]) );
  NOR2X2M U152 ( .A(n21), .B(n126), .Y(TX_p_data[1]) );
  NOR2X2M U153 ( .A(n20), .B(n126), .Y(TX_p_data[2]) );
  NOR2X2M U154 ( .A(n19), .B(n126), .Y(TX_p_data[3]) );
  NOR2X2M U155 ( .A(n18), .B(n126), .Y(TX_p_data[4]) );
  NOR2X2M U156 ( .A(n17), .B(n126), .Y(TX_p_data[5]) );
  NOR2X2M U157 ( .A(n16), .B(n126), .Y(TX_p_data[6]) );
  NOR2X2M U158 ( .A(n15), .B(n126), .Y(TX_p_data[7]) );
  OAI2BB2X1M U159 ( .B0(n32), .B1(n29), .A0N(ALU_FUN[0]), .A1N(n32), .Y(n84)
         );
  OAI2BB2X1M U160 ( .B0(n32), .B1(n30), .A0N(ALU_FUN[1]), .A1N(n32), .Y(n85)
         );
  OAI2BB2X1M U161 ( .B0(n32), .B1(n31), .A0N(ALU_FUN[2]), .A1N(n32), .Y(n86)
         );
  OAI2BB2X1M U162 ( .B0(n32), .B1(n120), .A0N(ALU_FUN[3]), .A1N(n32), .Y(n87)
         );
  INVX2M U163 ( .A(RX_p_data[7]), .Y(n124) );
endmodule


module DATA_SYNC_00000002_00000008 ( unsync_bus, bus_enable, CLK, RST, 
        sync_bus, enable_pulse );
  input [7:0] unsync_bus;
  output [7:0] sync_bus;
  input bus_enable, CLK, RST;
  output enable_pulse;
  wire   \syn_reg[1] , N2, N4, N5, pulse_gen, n14, n15, n16, n17, n18, n19,
         n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n1, n2, n3, n4, n5,
         n6, n7, n8, n9, n10, n11, n12, n13, n30, n31, n32, n33, n34, n35, n36,
         n37, n38, n39, n40;
  wire   [7:0] unsync_reg;

  DFFRX1M \syn_reg_reg[0]  ( .D(N4), .CK(CLK), .RN(n2), .QN(n40) );
  DFFRQX1M enable_pulse_reg ( .D(pulse_gen), .CK(CLK), .RN(n2), .Q(
        enable_pulse) );
  DFFRQX1M \sync_bus_reg[7]  ( .D(n21), .CK(CLK), .RN(n2), .Q(sync_bus[7]) );
  DFFRQX1M \sync_bus_reg[6]  ( .D(n20), .CK(CLK), .RN(n2), .Q(sync_bus[6]) );
  DFFRQX1M \sync_bus_reg[5]  ( .D(n19), .CK(CLK), .RN(n2), .Q(sync_bus[5]) );
  DFFRQX1M \sync_bus_reg[4]  ( .D(n18), .CK(CLK), .RN(n2), .Q(sync_bus[4]) );
  DFFRQX1M \sync_bus_reg[3]  ( .D(n17), .CK(CLK), .RN(n2), .Q(sync_bus[3]) );
  DFFRQX1M \sync_bus_reg[2]  ( .D(n16), .CK(CLK), .RN(n2), .Q(sync_bus[2]) );
  DFFRQX1M \sync_bus_reg[1]  ( .D(n15), .CK(CLK), .RN(n2), .Q(sync_bus[1]) );
  DFFRQX1M \sync_bus_reg[0]  ( .D(n14), .CK(CLK), .RN(n2), .Q(sync_bus[0]) );
  DFFRQX1M \syn_reg_reg[1]  ( .D(N5), .CK(CLK), .RN(n2), .Q(\syn_reg[1] ) );
  DFFRQX1M \unsync_reg_reg[7]  ( .D(n22), .CK(CLK), .RN(n2), .Q(unsync_reg[7])
         );
  DFFRQX1M \unsync_reg_reg[6]  ( .D(n23), .CK(CLK), .RN(n2), .Q(unsync_reg[6])
         );
  DFFRQX1M \unsync_reg_reg[5]  ( .D(n24), .CK(CLK), .RN(n2), .Q(unsync_reg[5])
         );
  DFFRQX1M \unsync_reg_reg[4]  ( .D(n25), .CK(CLK), .RN(n2), .Q(unsync_reg[4])
         );
  DFFRQX1M \unsync_reg_reg[3]  ( .D(n26), .CK(CLK), .RN(n2), .Q(unsync_reg[3])
         );
  DFFRQX1M \unsync_reg_reg[2]  ( .D(n27), .CK(CLK), .RN(n2), .Q(unsync_reg[2])
         );
  DFFRQX1M \unsync_reg_reg[1]  ( .D(n28), .CK(CLK), .RN(n2), .Q(unsync_reg[1])
         );
  DFFRQX1M \unsync_reg_reg[0]  ( .D(n29), .CK(CLK), .RN(RST), .Q(unsync_reg[0]) );
  INVX2M U3 ( .A(pulse_gen), .Y(n39) );
  NOR2X2M U4 ( .A(n1), .B(n40), .Y(N5) );
  NOR2BX2M U5 ( .AN(bus_enable), .B(n1), .Y(N4) );
  BUFX2M U6 ( .A(RST), .Y(n2) );
  NOR2X2M U7 ( .A(\syn_reg[1] ), .B(n40), .Y(pulse_gen) );
  BUFX2M U8 ( .A(N2), .Y(n1) );
  OAI2BB2X1M U9 ( .B0(n39), .B1(n31), .A0N(sync_bus[0]), .A1N(n39), .Y(n14) );
  OAI2BB2X1M U10 ( .B0(n39), .B1(n32), .A0N(sync_bus[1]), .A1N(n39), .Y(n15)
         );
  OAI2BB2X1M U11 ( .B0(n39), .B1(n33), .A0N(sync_bus[2]), .A1N(n39), .Y(n16)
         );
  OAI2BB2X1M U12 ( .B0(n39), .B1(n34), .A0N(sync_bus[3]), .A1N(n39), .Y(n17)
         );
  OAI2BB2X1M U13 ( .B0(n39), .B1(n35), .A0N(sync_bus[4]), .A1N(n39), .Y(n18)
         );
  OAI2BB2X1M U14 ( .B0(n39), .B1(n36), .A0N(sync_bus[5]), .A1N(n39), .Y(n19)
         );
  OAI2BB2X1M U15 ( .B0(n39), .B1(n37), .A0N(sync_bus[6]), .A1N(n39), .Y(n20)
         );
  OAI2BB2X1M U16 ( .B0(n39), .B1(n38), .A0N(sync_bus[7]), .A1N(n39), .Y(n21)
         );
  OAI2BB2X1M U17 ( .B0(n1), .B1(n38), .A0N(unsync_bus[7]), .A1N(n1), .Y(n22)
         );
  OAI2BB2X1M U18 ( .B0(n1), .B1(n37), .A0N(unsync_bus[6]), .A1N(n1), .Y(n23)
         );
  OAI2BB2X1M U19 ( .B0(n1), .B1(n36), .A0N(unsync_bus[5]), .A1N(n1), .Y(n24)
         );
  OAI2BB2X1M U20 ( .B0(n1), .B1(n35), .A0N(unsync_bus[4]), .A1N(n1), .Y(n25)
         );
  OAI2BB2X1M U21 ( .B0(n1), .B1(n34), .A0N(unsync_bus[3]), .A1N(n1), .Y(n26)
         );
  OAI2BB2X1M U22 ( .B0(n1), .B1(n33), .A0N(unsync_bus[2]), .A1N(n1), .Y(n27)
         );
  OAI2BB2X1M U23 ( .B0(n1), .B1(n32), .A0N(unsync_bus[1]), .A1N(n1), .Y(n28)
         );
  OAI2BB2X1M U24 ( .B0(n1), .B1(n31), .A0N(unsync_bus[0]), .A1N(n1), .Y(n29)
         );
  INVX2M U25 ( .A(unsync_reg[1]), .Y(n32) );
  INVX2M U26 ( .A(unsync_reg[0]), .Y(n31) );
  INVX2M U27 ( .A(unsync_reg[7]), .Y(n38) );
  INVX2M U28 ( .A(unsync_reg[6]), .Y(n37) );
  INVX2M U29 ( .A(unsync_reg[5]), .Y(n36) );
  INVX2M U30 ( .A(unsync_reg[4]), .Y(n35) );
  INVX2M U31 ( .A(unsync_reg[3]), .Y(n34) );
  INVX2M U32 ( .A(unsync_reg[2]), .Y(n33) );
  NAND4X2M U33 ( .A(n30), .B(n13), .C(n12), .D(n11), .Y(N2) );
  NOR2BX1M U34 ( .AN(unsync_bus[0]), .B(unsync_reg[0]), .Y(n3) );
  OAI2B2X1M U35 ( .A1N(unsync_reg[1]), .A0(n3), .B0(unsync_bus[1]), .B1(n3), 
        .Y(n30) );
  NOR2BX1M U36 ( .AN(unsync_reg[0]), .B(unsync_bus[0]), .Y(n4) );
  OAI2B2X1M U37 ( .A1N(unsync_bus[1]), .A0(n4), .B0(unsync_reg[1]), .B1(n4), 
        .Y(n13) );
  CLKXOR2X2M U38 ( .A(unsync_bus[2]), .B(unsync_reg[2]), .Y(n6) );
  CLKXOR2X2M U39 ( .A(unsync_bus[3]), .B(unsync_reg[3]), .Y(n5) );
  NOR2X1M U40 ( .A(n6), .B(n5), .Y(n12) );
  CLKXOR2X2M U41 ( .A(unsync_bus[4]), .B(unsync_reg[4]), .Y(n10) );
  CLKXOR2X2M U42 ( .A(unsync_bus[5]), .B(unsync_reg[5]), .Y(n9) );
  CLKXOR2X2M U43 ( .A(unsync_bus[6]), .B(unsync_reg[6]), .Y(n8) );
  CLKXOR2X2M U44 ( .A(unsync_bus[7]), .B(unsync_reg[7]), .Y(n7) );
  NOR4X1M U45 ( .A(n10), .B(n9), .C(n8), .D(n7), .Y(n11) );
endmodule


module edge_bit_counter ( CLK, RST, reset_counters, enable, prescale, bit_cnt, 
        edge_cnt );
  input [5:0] prescale;
  output [3:0] bit_cnt;
  output [5:0] edge_cnt;
  input CLK, RST, reset_counters, enable;
  wire   N3, N5, N6, N7, N8, N9, N10, N28, N29, N30, N31, N32, N33, N34, n7,
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23, n24, n25,
         n26, n27, n28, n29, n30, n31, n32, \add_31/carry[5] ,
         \add_31/carry[4] , \add_31/carry[3] , \add_31/carry[2] , n1, n2, n3,
         n4, n5, n6, n8, n9, n10, n11, n33, n34, n35, n36, n37, n38, n39, n40;

  DFFRX1M \bit_cnt_reg[3]  ( .D(n23), .CK(CLK), .RN(RST), .Q(bit_cnt[3]), .QN(
        n7) );
  DFFRQX2M \edge_cnt_reg[5]  ( .D(n27), .CK(CLK), .RN(RST), .Q(edge_cnt[5]) );
  DFFRQX2M \edge_cnt_reg[0]  ( .D(n32), .CK(CLK), .RN(RST), .Q(edge_cnt[0]) );
  DFFRQX2M \edge_cnt_reg[4]  ( .D(n28), .CK(CLK), .RN(RST), .Q(edge_cnt[4]) );
  DFFRQX2M \edge_cnt_reg[3]  ( .D(n29), .CK(CLK), .RN(RST), .Q(edge_cnt[3]) );
  DFFRQX2M \edge_cnt_reg[2]  ( .D(n30), .CK(CLK), .RN(RST), .Q(edge_cnt[2]) );
  DFFRQX2M \edge_cnt_reg[1]  ( .D(n31), .CK(CLK), .RN(RST), .Q(edge_cnt[1]) );
  DFFRQX2M \bit_cnt_reg[2]  ( .D(n24), .CK(CLK), .RN(RST), .Q(bit_cnt[2]) );
  DFFRQX2M \bit_cnt_reg[1]  ( .D(n25), .CK(CLK), .RN(RST), .Q(bit_cnt[1]) );
  DFFRQX2M \bit_cnt_reg[0]  ( .D(n26), .CK(CLK), .RN(RST), .Q(bit_cnt[0]) );
  INVX2M U3 ( .A(n20), .Y(n37) );
  INVX2M U4 ( .A(n18), .Y(n36) );
  AOI21X2M U5 ( .A0(N3), .A1(n18), .B0(reset_counters), .Y(n20) );
  NOR2BX2M U6 ( .AN(enable), .B(reset_counters), .Y(n18) );
  NOR2X2M U7 ( .A(n36), .B(N3), .Y(n22) );
  NOR2X2M U8 ( .A(reset_counters), .B(n18), .Y(n21) );
  AOI21X2M U9 ( .A0(n38), .A1(n18), .B0(n20), .Y(n19) );
  AND2X1M U10 ( .A(enable), .B(N3), .Y(n15) );
  OAI32X1M U11 ( .A0(n36), .A1(bit_cnt[0]), .A2(n20), .B0(n38), .B1(n37), .Y(
        n26) );
  OAI32X1M U12 ( .A0(n16), .A1(bit_cnt[2]), .A2(n39), .B0(n17), .B1(n40), .Y(
        n24) );
  INVX2M U13 ( .A(bit_cnt[2]), .Y(n40) );
  AOI21BX2M U14 ( .A0(n18), .A1(n39), .B0N(n19), .Y(n17) );
  AOI2B1XLM U15 ( .A1N(n12), .A0(n13), .B0(reset_counters), .Y(n23) );
  NAND4X2M U16 ( .A(bit_cnt[2]), .B(n14), .C(n15), .D(n7), .Y(n13) );
  AOI31X2M U17 ( .A0(bit_cnt[2]), .A1(n15), .A2(n14), .B0(n7), .Y(n12) );
  NOR2X2M U18 ( .A(n39), .B(n38), .Y(n14) );
  OAI22X1M U19 ( .A0(n19), .A1(n39), .B0(bit_cnt[1]), .B1(n16), .Y(n25) );
  NAND3X2M U20 ( .A(bit_cnt[0]), .B(n37), .C(n18), .Y(n16) );
  AO22X1M U21 ( .A0(edge_cnt[1]), .A1(n21), .B0(N6), .B1(n22), .Y(n31) );
  AO22X1M U22 ( .A0(edge_cnt[2]), .A1(n21), .B0(N7), .B1(n22), .Y(n30) );
  AO22X1M U23 ( .A0(edge_cnt[3]), .A1(n21), .B0(N8), .B1(n22), .Y(n29) );
  AO22X1M U24 ( .A0(edge_cnt[4]), .A1(n21), .B0(N9), .B1(n22), .Y(n28) );
  AO22X1M U25 ( .A0(edge_cnt[5]), .A1(n21), .B0(N10), .B1(n22), .Y(n27) );
  AO22X1M U26 ( .A0(edge_cnt[0]), .A1(n21), .B0(N5), .B1(n22), .Y(n32) );
  INVX2M U27 ( .A(bit_cnt[0]), .Y(n38) );
  INVX2M U28 ( .A(bit_cnt[1]), .Y(n39) );
  ADDHX1M U29 ( .A(edge_cnt[1]), .B(edge_cnt[0]), .CO(\add_31/carry[2] ), .S(
        N6) );
  ADDHX1M U30 ( .A(edge_cnt[2]), .B(\add_31/carry[2] ), .CO(\add_31/carry[3] ), 
        .S(N7) );
  ADDHX1M U31 ( .A(edge_cnt[3]), .B(\add_31/carry[3] ), .CO(\add_31/carry[4] ), 
        .S(N8) );
  ADDHX1M U32 ( .A(edge_cnt[4]), .B(\add_31/carry[4] ), .CO(\add_31/carry[5] ), 
        .S(N9) );
  OR2X2M U33 ( .A(prescale[1]), .B(prescale[0]), .Y(n1) );
  CLKINVX1M U34 ( .A(prescale[0]), .Y(N28) );
  OAI2BB1X1M U35 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n1), .Y(N29) );
  OR2X1M U36 ( .A(n1), .B(prescale[2]), .Y(n2) );
  OAI2BB1X1M U37 ( .A0N(n1), .A1N(prescale[2]), .B0(n2), .Y(N30) );
  OR2X1M U38 ( .A(n2), .B(prescale[3]), .Y(n3) );
  OAI2BB1X1M U39 ( .A0N(n2), .A1N(prescale[3]), .B0(n3), .Y(N31) );
  OR2X1M U40 ( .A(n3), .B(prescale[4]), .Y(n4) );
  OAI2BB1X1M U41 ( .A0N(n3), .A1N(prescale[4]), .B0(n4), .Y(N32) );
  NOR2X1M U42 ( .A(n4), .B(prescale[5]), .Y(N34) );
  AO21XLM U43 ( .A0(n4), .A1(prescale[5]), .B0(N34), .Y(N33) );
  CLKINVX1M U44 ( .A(edge_cnt[0]), .Y(N5) );
  CLKXOR2X2M U45 ( .A(\add_31/carry[5] ), .B(edge_cnt[5]), .Y(N10) );
  NOR2BX1M U46 ( .AN(N28), .B(edge_cnt[0]), .Y(n5) );
  OAI2B2X1M U47 ( .A1N(edge_cnt[1]), .A0(n5), .B0(N29), .B1(n5), .Y(n10) );
  XNOR2X1M U48 ( .A(N33), .B(edge_cnt[5]), .Y(n9) );
  NOR2BX1M U49 ( .AN(edge_cnt[0]), .B(N28), .Y(n6) );
  OAI2B2X1M U50 ( .A1N(N29), .A0(n6), .B0(edge_cnt[1]), .B1(n6), .Y(n8) );
  NAND4BX1M U51 ( .AN(N34), .B(n10), .C(n9), .D(n8), .Y(n35) );
  CLKXOR2X2M U52 ( .A(N32), .B(edge_cnt[4]), .Y(n34) );
  CLKXOR2X2M U53 ( .A(N30), .B(edge_cnt[2]), .Y(n33) );
  CLKXOR2X2M U54 ( .A(N31), .B(edge_cnt[3]), .Y(n11) );
  NOR4X1M U55 ( .A(n35), .B(n34), .C(n33), .D(n11), .Y(N3) );
endmodule


module data_sampling ( CLK, RST, data_sample_enable, RX_IN, prescale, edge_cnt, 
        sampled_bit );
  input [5:0] prescale;
  input [5:0] edge_cnt;
  input CLK, RST, data_sample_enable, RX_IN;
  output sampled_bit;
  wire   sample1, sample2, sample3, N5, N6, N7, N8, N9, N10, N11, N14, N15,
         N16, N17, N18, n17, n18, n19, n20, \add_37/carry[4] ,
         \add_37/carry[3] , \add_37/carry[2] , n1, n2, n3, n4, n5, n6, n7, n8,
         n9, n10, n11, n12, n13, n14, n15, n16, n21, n22, n23, n24, n25, n26,
         n27, n28, n29, n30, n31, n32, n33, n34, n35, n36;

  DFFSQX2M sample2_reg ( .D(n19), .CK(CLK), .SN(RST), .Q(sample2) );
  DFFSQX2M sample1_reg ( .D(n20), .CK(CLK), .SN(RST), .Q(sample1) );
  DFFSQX2M sample3_reg ( .D(n18), .CK(CLK), .SN(RST), .Q(sample3) );
  DFFSQX2M sampled_bit_reg ( .D(n17), .CK(CLK), .SN(RST), .Q(sampled_bit) );
  OR2X2M U3 ( .A(prescale[2]), .B(prescale[1]), .Y(n1) );
  ADDHX1M U4 ( .A(prescale[2]), .B(prescale[1]), .CO(\add_37/carry[2] ), .S(
        N14) );
  ADDHX1M U5 ( .A(prescale[4]), .B(\add_37/carry[3] ), .CO(\add_37/carry[4] ), 
        .S(N16) );
  ADDHX1M U6 ( .A(prescale[3]), .B(\add_37/carry[2] ), .CO(\add_37/carry[3] ), 
        .S(N15) );
  ADDHX1M U7 ( .A(prescale[5]), .B(\add_37/carry[4] ), .CO(N18), .S(N17) );
  CLKINVX1M U8 ( .A(prescale[1]), .Y(N5) );
  OAI2BB1X1M U9 ( .A0N(prescale[1]), .A1N(prescale[2]), .B0(n1), .Y(N6) );
  OR2X1M U10 ( .A(n1), .B(prescale[3]), .Y(n2) );
  OAI2BB1X1M U11 ( .A0N(n1), .A1N(prescale[3]), .B0(n2), .Y(N7) );
  XNOR2X1M U12 ( .A(prescale[4]), .B(n2), .Y(N8) );
  NOR3X1M U13 ( .A(prescale[4]), .B(prescale[5]), .C(n2), .Y(N10) );
  OAI21X1M U14 ( .A0(prescale[4]), .A1(n2), .B0(prescale[5]), .Y(n3) );
  NAND2BX1M U15 ( .AN(N10), .B(n3), .Y(N9) );
  NOR2BX1M U16 ( .AN(edge_cnt[0]), .B(N5), .Y(n4) );
  OAI2B2X1M U17 ( .A1N(N6), .A0(n4), .B0(edge_cnt[1]), .B1(n4), .Y(n7) );
  NOR2BX1M U18 ( .AN(N5), .B(edge_cnt[0]), .Y(n5) );
  OAI2B2X1M U19 ( .A1N(edge_cnt[1]), .A0(n5), .B0(N6), .B1(n5), .Y(n6) );
  NAND4BBX1M U20 ( .AN(N10), .BN(edge_cnt[5]), .C(n7), .D(n6), .Y(n11) );
  CLKXOR2X2M U21 ( .A(N9), .B(edge_cnt[4]), .Y(n10) );
  CLKXOR2X2M U22 ( .A(N7), .B(edge_cnt[2]), .Y(n9) );
  CLKXOR2X2M U23 ( .A(N8), .B(edge_cnt[3]), .Y(n8) );
  NOR4X1M U24 ( .A(n11), .B(n10), .C(n9), .D(n8), .Y(N11) );
  MXI2X1M U25 ( .A(n12), .B(n13), .S0(n14), .Y(n20) );
  AND2X1M U26 ( .A(N11), .B(data_sample_enable), .Y(n14) );
  MXI2X1M U27 ( .A(n15), .B(n13), .S0(n16), .Y(n19) );
  NOR4X1M U28 ( .A(n21), .B(n22), .C(n23), .D(n24), .Y(n16) );
  CLKXOR2X2M U29 ( .A(prescale[3]), .B(edge_cnt[2]), .Y(n24) );
  CLKXOR2X2M U30 ( .A(prescale[5]), .B(edge_cnt[4]), .Y(n23) );
  CLKXOR2X2M U31 ( .A(prescale[4]), .B(edge_cnt[3]), .Y(n22) );
  NAND4BX1M U32 ( .AN(edge_cnt[5]), .B(n25), .C(n26), .D(data_sample_enable), 
        .Y(n21) );
  XNOR2X1M U33 ( .A(edge_cnt[0]), .B(prescale[1]), .Y(n26) );
  XNOR2X1M U34 ( .A(edge_cnt[1]), .B(prescale[2]), .Y(n25) );
  CLKINVX1M U35 ( .A(RX_IN), .Y(n13) );
  CLKMX2X2M U36 ( .A(sample3), .B(RX_IN), .S0(n27), .Y(n18) );
  CLKMX2X2M U37 ( .A(sampled_bit), .B(n28), .S0(n27), .Y(n17) );
  AND4X1M U38 ( .A(n29), .B(n30), .C(n31), .D(n32), .Y(n27) );
  NOR4BX1M U39 ( .AN(data_sample_enable), .B(n33), .C(n34), .D(n35), .Y(n32)
         );
  CLKXOR2X2M U40 ( .A(edge_cnt[2]), .B(N15), .Y(n35) );
  CLKXOR2X2M U41 ( .A(edge_cnt[1]), .B(N14), .Y(n34) );
  CLKXOR2X2M U42 ( .A(edge_cnt[0]), .B(N5), .Y(n33) );
  XNOR2X1M U43 ( .A(edge_cnt[4]), .B(N17), .Y(n31) );
  XNOR2X1M U44 ( .A(edge_cnt[5]), .B(N18), .Y(n30) );
  XNOR2X1M U45 ( .A(edge_cnt[3]), .B(N16), .Y(n29) );
  OAI21X1M U46 ( .A0(n12), .A1(n15), .B0(n36), .Y(n28) );
  OAI21X1M U47 ( .A0(sample1), .A1(sample2), .B0(sample3), .Y(n36) );
  CLKINVX1M U48 ( .A(sample2), .Y(n15) );
  CLKINVX1M U49 ( .A(sample1), .Y(n12) );
endmodule


module deserializer_00000008 ( CLK, RST, sampled_bit, deserializer_enable, 
        bit_cnt, P_DATA );
  input [3:0] bit_cnt;
  output [7:0] P_DATA;
  input CLK, RST, sampled_bit, deserializer_enable;
  wire   n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22,
         n23, n24, n25, n26, n27, n28, n1, n2, n3, n4;

  DFFRQX2M \P_DATA_reg[0]  ( .D(n21), .CK(CLK), .RN(RST), .Q(P_DATA[0]) );
  DFFRQX2M \P_DATA_reg[1]  ( .D(n22), .CK(CLK), .RN(RST), .Q(P_DATA[1]) );
  DFFRQX2M \P_DATA_reg[7]  ( .D(n28), .CK(CLK), .RN(RST), .Q(P_DATA[7]) );
  DFFRQX2M \P_DATA_reg[6]  ( .D(n27), .CK(CLK), .RN(RST), .Q(P_DATA[6]) );
  DFFRQX2M \P_DATA_reg[5]  ( .D(n26), .CK(CLK), .RN(RST), .Q(P_DATA[5]) );
  DFFRQX2M \P_DATA_reg[4]  ( .D(n25), .CK(CLK), .RN(RST), .Q(P_DATA[4]) );
  DFFRQX2M \P_DATA_reg[3]  ( .D(n24), .CK(CLK), .RN(RST), .Q(P_DATA[3]) );
  DFFRQX2M \P_DATA_reg[2]  ( .D(n23), .CK(CLK), .RN(RST), .Q(P_DATA[2]) );
  AOI2B1X1M U3 ( .A1N(n20), .A0(bit_cnt[3]), .B0(n1), .Y(n13) );
  NOR3X2M U4 ( .A(bit_cnt[0]), .B(bit_cnt[2]), .C(bit_cnt[1]), .Y(n20) );
  INVX2M U5 ( .A(deserializer_enable), .Y(n1) );
  NOR2BX2M U6 ( .AN(n13), .B(bit_cnt[2]), .Y(n10) );
  INVX2M U7 ( .A(bit_cnt[0]), .Y(n3) );
  INVX2M U8 ( .A(bit_cnt[1]), .Y(n4) );
  OAI2BB2X1M U9 ( .B0(n2), .B1(n14), .A0N(P_DATA[3]), .A1N(n14), .Y(n24) );
  NAND3X2M U10 ( .A(n3), .B(n4), .C(n15), .Y(n14) );
  OAI2BB2X1M U11 ( .B0(n9), .B1(n2), .A0N(P_DATA[0]), .A1N(n9), .Y(n21) );
  NAND3X2M U12 ( .A(n10), .B(n4), .C(bit_cnt[0]), .Y(n9) );
  OAI2BB2X1M U13 ( .B0(n2), .B1(n11), .A0N(P_DATA[1]), .A1N(n11), .Y(n22) );
  NAND3X2M U14 ( .A(n10), .B(n3), .C(bit_cnt[1]), .Y(n11) );
  OAI2BB2X1M U15 ( .B0(n2), .B1(n12), .A0N(P_DATA[2]), .A1N(n12), .Y(n23) );
  NAND3X2M U16 ( .A(bit_cnt[0]), .B(n10), .C(bit_cnt[1]), .Y(n12) );
  OAI2BB2X1M U17 ( .B0(n2), .B1(n16), .A0N(P_DATA[4]), .A1N(n16), .Y(n25) );
  NAND3X2M U18 ( .A(bit_cnt[0]), .B(n4), .C(n15), .Y(n16) );
  OAI2BB2X1M U19 ( .B0(n2), .B1(n17), .A0N(P_DATA[5]), .A1N(n17), .Y(n26) );
  NAND3X2M U20 ( .A(bit_cnt[1]), .B(n3), .C(n15), .Y(n17) );
  OAI2BB2X1M U21 ( .B0(n2), .B1(n18), .A0N(P_DATA[6]), .A1N(n18), .Y(n27) );
  NAND3X2M U22 ( .A(bit_cnt[1]), .B(bit_cnt[0]), .C(n15), .Y(n18) );
  OAI2BB2X1M U23 ( .B0(n2), .B1(n19), .A0N(P_DATA[7]), .A1N(n19), .Y(n28) );
  NAND2X2M U24 ( .A(n13), .B(bit_cnt[3]), .Y(n19) );
  AND2X2M U25 ( .A(bit_cnt[2]), .B(n13), .Y(n15) );
  INVX2M U26 ( .A(sampled_bit), .Y(n2) );
endmodule


module parity_checker_00000008 ( CLK, RST, PAR_TYP, parity_checker_enable, 
        bit_cnt, sampled_bit, parity_error );
  input [3:0] bit_cnt;
  input CLK, RST, PAR_TYP, parity_checker_enable, sampled_bit;
  output parity_error;
  wire   P_flag, n9, n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20,
         n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34,
         n35, n36, n37, n1, n2, n3, n4;
  wire   [6:0] data;

  DFFRQX2M \data_reg[5]  ( .D(n36), .CK(CLK), .RN(RST), .Q(data[5]) );
  DFFRQX2M \data_reg[1]  ( .D(n32), .CK(CLK), .RN(RST), .Q(data[1]) );
  DFFRQX2M \data_reg[4]  ( .D(n35), .CK(CLK), .RN(RST), .Q(data[4]) );
  DFFRQX2M \data_reg[0]  ( .D(n31), .CK(CLK), .RN(RST), .Q(data[0]) );
  DFFRQX2M P_flag_reg ( .D(n30), .CK(CLK), .RN(RST), .Q(P_flag) );
  DFFRQX2M \data_reg[2]  ( .D(n33), .CK(CLK), .RN(RST), .Q(data[2]) );
  DFFRQX2M \data_reg[3]  ( .D(n34), .CK(CLK), .RN(RST), .Q(data[3]) );
  DFFRQX2M \data_reg[6]  ( .D(n37), .CK(CLK), .RN(RST), .Q(data[6]) );
  DFFRQX2M parity_error_reg ( .D(n29), .CK(CLK), .RN(RST), .Q(parity_error) );
  OAI2BB2X1M U3 ( .B0(n9), .B1(n10), .A0N(parity_error), .A1N(n10), .Y(n29) );
  XOR3XLM U4 ( .A(n1), .B(PAR_TYP), .C(P_flag), .Y(n9) );
  NAND2X2M U5 ( .A(bit_cnt[0]), .B(n11), .Y(n10) );
  OAI2BB2X1M U6 ( .B0(n1), .B1(n28), .A0N(n28), .A1N(data[6]), .Y(n37) );
  NAND3X2M U7 ( .A(bit_cnt[1]), .B(bit_cnt[0]), .C(n25), .Y(n28) );
  OAI2BB2X1M U8 ( .B0(n1), .B1(n24), .A0N(n24), .A1N(data[3]), .Y(n34) );
  NAND3X2M U9 ( .A(n2), .B(n3), .C(n25), .Y(n24) );
  OAI2BB2X1M U10 ( .B0(n1), .B1(n23), .A0N(n23), .A1N(data[2]), .Y(n33) );
  NAND2X2M U11 ( .A(n22), .B(bit_cnt[0]), .Y(n23) );
  OAI2BB2X1M U12 ( .B0(n12), .B1(n13), .A0N(n13), .A1N(P_flag), .Y(n30) );
  CLKXOR2X2M U13 ( .A(n15), .B(n16), .Y(n12) );
  NAND2X2M U14 ( .A(n11), .B(n2), .Y(n13) );
  XOR3XLM U15 ( .A(data[5]), .B(data[4]), .C(n17), .Y(n16) );
  OAI2BB2X1M U16 ( .B0(n1), .B1(n19), .A0N(n19), .A1N(data[0]), .Y(n31) );
  NAND2X2M U17 ( .A(n20), .B(n14), .Y(n19) );
  OAI2BB2X1M U18 ( .B0(n1), .B1(n21), .A0N(n21), .A1N(data[1]), .Y(n32) );
  NAND2X2M U19 ( .A(n22), .B(n2), .Y(n21) );
  OAI2BB2X1M U20 ( .B0(n1), .B1(n26), .A0N(n26), .A1N(data[4]), .Y(n35) );
  NAND3X2M U21 ( .A(bit_cnt[0]), .B(n3), .C(n25), .Y(n26) );
  OAI2BB2X1M U22 ( .B0(n1), .B1(n27), .A0N(n27), .A1N(data[5]), .Y(n36) );
  NAND3X2M U23 ( .A(bit_cnt[1]), .B(n2), .C(n25), .Y(n27) );
  NOR3BX2M U24 ( .AN(n20), .B(bit_cnt[2]), .C(n3), .Y(n22) );
  AOI211X2M U25 ( .A0(n2), .A1(n14), .B0(bit_cnt[3]), .C0(n4), .Y(n20) );
  INVX2M U26 ( .A(parity_checker_enable), .Y(n4) );
  INVX2M U27 ( .A(bit_cnt[0]), .Y(n2) );
  NOR2X2M U28 ( .A(bit_cnt[1]), .B(bit_cnt[2]), .Y(n14) );
  XOR3XLM U29 ( .A(data[1]), .B(data[0]), .C(n18), .Y(n15) );
  XNOR2X2M U30 ( .A(data[2]), .B(data[3]), .Y(n18) );
  INVX2M U31 ( .A(bit_cnt[1]), .Y(n3) );
  AND3X2M U32 ( .A(bit_cnt[3]), .B(n14), .C(parity_checker_enable), .Y(n11) );
  INVX2M U33 ( .A(sampled_bit), .Y(n1) );
  AND2X2M U34 ( .A(bit_cnt[2]), .B(n20), .Y(n25) );
  CLKXOR2X2M U35 ( .A(sampled_bit), .B(data[6]), .Y(n17) );
endmodule


module start_checker ( CLK, RST, start_checker_enable, sampled_bit, 
        start_glitch );
  input CLK, RST, start_checker_enable, sampled_bit;
  output start_glitch;
  wire   n1;

  DFFRQX2M start_glitch_reg ( .D(n1), .CK(CLK), .RN(RST), .Q(start_glitch) );
  AO2B2X2M U2 ( .B0(start_checker_enable), .B1(sampled_bit), .A0(start_glitch), 
        .A1N(start_checker_enable), .Y(n1) );
endmodule


module stop_checker ( CLK, RST, stop_checker_enable, sampled_bit, stop_error
 );
  input CLK, RST, stop_checker_enable, sampled_bit;
  output stop_error;
  wire   n2, n1;

  DFFRQX2M stop_error_reg ( .D(n2), .CK(CLK), .RN(RST), .Q(stop_error) );
  OAI2BB2X1M U2 ( .B0(sampled_bit), .B1(n1), .A0N(stop_error), .A1N(n1), .Y(n2) );
  INVX2M U3 ( .A(stop_checker_enable), .Y(n1) );
endmodule


module UART_RX_FSM_00000008 ( CLK, RST, RX_IN, edge_cnt, bit_cnt, prescale, 
        stop_error, start_glitch, parity_error, PAR_EN, data_sample_enable, 
        enable, deserializer_enable, data_valid, stop_checker_enable, 
        start_checker_enable, parity_checker_enable, reset_counters );
  input [5:0] edge_cnt;
  input [3:0] bit_cnt;
  input [5:0] prescale;
  input CLK, RST, RX_IN, stop_error, start_glitch, parity_error, PAR_EN;
  output data_sample_enable, enable, deserializer_enable, data_valid,
         stop_checker_enable, start_checker_enable, parity_checker_enable,
         reset_counters;
  wire   N65, N66, N67, N68, N69, N70, N71, N72, n25, n26, n27, n28, n29, n30,
         n31, n34, n35, n36, n37, n38, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10,
         n11, n12, n13, n14, n15, n17, n18, n19, n20, n21, n22, n23, n24;
  wire   [5:0] Current_state;
  wire   [5:0] Next_state;

  DFFSQX2M \Current_state_reg[0]  ( .D(Next_state[0]), .CK(CLK), .SN(RST), .Q(
        Current_state[0]) );
  DFFRQX2M \Current_state_reg[5]  ( .D(Next_state[5]), .CK(CLK), .RN(RST), .Q(
        Current_state[5]) );
  DFFRQX2M \Current_state_reg[1]  ( .D(Next_state[1]), .CK(CLK), .RN(RST), .Q(
        Current_state[1]) );
  DFFRQX2M \Current_state_reg[4]  ( .D(Next_state[4]), .CK(CLK), .RN(RST), .Q(
        Current_state[4]) );
  DFFRQX2M \Current_state_reg[2]  ( .D(Next_state[2]), .CK(CLK), .RN(RST), .Q(
        Current_state[2]) );
  DFFRQX2M \Current_state_reg[3]  ( .D(n18), .CK(CLK), .RN(RST), .Q(
        Current_state[3]) );
  NOR3BX2M U3 ( .AN(n38), .B(Current_state[5]), .C(n17), .Y(reset_counters) );
  INVX2M U4 ( .A(N72), .Y(n22) );
  NOR2X2M U5 ( .A(reset_counters), .B(data_valid), .Y(n34) );
  NAND4X2M U6 ( .A(n28), .B(n27), .C(n31), .D(n25), .Y(data_sample_enable) );
  OR2X2M U7 ( .A(data_sample_enable), .B(data_valid), .Y(enable) );
  INVX2M U8 ( .A(n25), .Y(stop_checker_enable) );
  INVX2M U9 ( .A(n27), .Y(parity_checker_enable) );
  OAI222X1M U10 ( .A0(n34), .A1(n24), .B0(n35), .B1(n22), .C0(reset_counters), 
        .C1(enable), .Y(Next_state[0]) );
  AOI222X1M U11 ( .A0(start_glitch), .A1(start_checker_enable), .B0(stop_error), .B1(stop_checker_enable), .C0(parity_error), .C1(parity_checker_enable), .Y(
        n35) );
  INVX2M U12 ( .A(RX_IN), .Y(n24) );
  OAI22X1M U13 ( .A0(N72), .A1(n31), .B0(RX_IN), .B1(n34), .Y(Next_state[1])
         );
  NOR3X2M U14 ( .A(Current_state[4]), .B(Current_state[5]), .C(
        Current_state[0]), .Y(n36) );
  OAI32X1M U15 ( .A0(n31), .A1(start_glitch), .A2(n22), .B0(n28), .B1(n29), 
        .Y(Next_state[2]) );
  NAND4X2M U16 ( .A(Current_state[1]), .B(n36), .C(n21), .D(n20), .Y(n31) );
  NAND4X2M U17 ( .A(Current_state[2]), .B(n36), .C(n19), .D(n20), .Y(n28) );
  NAND4X2M U18 ( .A(n17), .B(n19), .C(Current_state[4]), .D(n37), .Y(n25) );
  NOR3X2M U19 ( .A(Current_state[2]), .B(Current_state[5]), .C(
        Current_state[3]), .Y(n37) );
  NAND4X2M U20 ( .A(Current_state[3]), .B(n36), .C(n19), .D(n21), .Y(n27) );
  OAI21BXLM U21 ( .A0(N72), .A1(n25), .B0N(n26), .Y(Next_state[4]) );
  OAI33X2M U22 ( .A0(n22), .A1(parity_error), .A2(n27), .B0(n23), .B1(PAR_EN), 
        .B2(n28), .Y(n26) );
  INVX2M U23 ( .A(n29), .Y(n23) );
  NOR4X1M U24 ( .A(Current_state[1]), .B(Current_state[2]), .C(
        Current_state[3]), .D(Current_state[4]), .Y(n38) );
  NOR3X2M U25 ( .A(n22), .B(stop_error), .C(n25), .Y(Next_state[5]) );
  AND3X2M U26 ( .A(n38), .B(n17), .C(Current_state[5]), .Y(data_valid) );
  INVX2M U27 ( .A(Current_state[1]), .Y(n19) );
  INVX2M U28 ( .A(Current_state[3]), .Y(n20) );
  INVX2M U29 ( .A(Current_state[2]), .Y(n21) );
  INVX2M U30 ( .A(n30), .Y(n18) );
  AOI32X1M U31 ( .A0(PAR_EN), .A1(n29), .A2(deserializer_enable), .B0(n22), 
        .B1(parity_checker_enable), .Y(n30) );
  INVX2M U32 ( .A(Current_state[0]), .Y(n17) );
  INVX2M U33 ( .A(n28), .Y(deserializer_enable) );
  AO21XLM U34 ( .A0(bit_cnt[3]), .A1(n1), .B0(n2), .Y(n29) );
  OR3X2M U35 ( .A(bit_cnt[0]), .B(bit_cnt[2]), .C(bit_cnt[1]), .Y(n1) );
  NOR4X1M U36 ( .A(bit_cnt[0]), .B(bit_cnt[1]), .C(bit_cnt[2]), .D(bit_cnt[3]), 
        .Y(n2) );
  INVX2M U37 ( .A(n31), .Y(start_checker_enable) );
  OR2X2M U38 ( .A(prescale[1]), .B(prescale[0]), .Y(n3) );
  CLKINVX1M U39 ( .A(prescale[0]), .Y(N65) );
  OAI2BB1X1M U40 ( .A0N(prescale[0]), .A1N(prescale[1]), .B0(n3), .Y(N66) );
  OR2X1M U41 ( .A(n3), .B(prescale[2]), .Y(n4) );
  OAI2BB1X1M U42 ( .A0N(n3), .A1N(prescale[2]), .B0(n4), .Y(N67) );
  OR2X1M U43 ( .A(n4), .B(prescale[3]), .Y(n5) );
  OAI2BB1X1M U44 ( .A0N(n4), .A1N(prescale[3]), .B0(n5), .Y(N68) );
  OR2X1M U45 ( .A(n5), .B(prescale[4]), .Y(n6) );
  OAI2BB1X1M U46 ( .A0N(n5), .A1N(prescale[4]), .B0(n6), .Y(N69) );
  NOR2X1M U47 ( .A(n6), .B(prescale[5]), .Y(N71) );
  AO21XLM U48 ( .A0(n6), .A1(prescale[5]), .B0(N71), .Y(N70) );
  NOR2BX1M U49 ( .AN(N65), .B(edge_cnt[0]), .Y(n7) );
  OAI2B2X1M U50 ( .A1N(edge_cnt[1]), .A0(n7), .B0(N66), .B1(n7), .Y(n11) );
  XNOR2X1M U51 ( .A(N70), .B(edge_cnt[5]), .Y(n10) );
  NOR2BX1M U52 ( .AN(edge_cnt[0]), .B(N65), .Y(n8) );
  OAI2B2X1M U53 ( .A1N(N66), .A0(n8), .B0(edge_cnt[1]), .B1(n8), .Y(n9) );
  NAND4BX1M U54 ( .AN(N71), .B(n11), .C(n10), .D(n9), .Y(n15) );
  CLKXOR2X2M U55 ( .A(N69), .B(edge_cnt[4]), .Y(n14) );
  CLKXOR2X2M U56 ( .A(N67), .B(edge_cnt[2]), .Y(n13) );
  CLKXOR2X2M U57 ( .A(N68), .B(edge_cnt[3]), .Y(n12) );
  NOR4X1M U58 ( .A(n15), .B(n14), .C(n13), .D(n12), .Y(N72) );
endmodule


module UART_RX_00000008 ( CLK, RST, RX_IN, prescale, PAR_EN, PAR_TYP, 
        RX_P_DATA, RX_data_valid, parity_error, framing_error );
  input [5:0] prescale;
  output [7:0] RX_P_DATA;
  input CLK, RST, RX_IN, PAR_EN, PAR_TYP;
  output RX_data_valid, parity_error, framing_error;
  wire   reset_counters_internal, enable_internal, data_sample_enable_internal,
         sampled_bit_internal, deserializer_enable_internal,
         start_checker_enable_internal, start_glitch_internal,
         stop_checker_enable_internal, n1, n2;
  wire   [3:0] bit_cnt_internal;
  wire   [5:0] edge_cnt_counter_internal;

  edge_bit_counter ebc ( .CLK(CLK), .RST(n1), .reset_counters(
        reset_counters_internal), .enable(enable_internal), .prescale(prescale), .bit_cnt(bit_cnt_internal), .edge_cnt(edge_cnt_counter_internal) );
  data_sampling ds ( .CLK(CLK), .RST(n1), .data_sample_enable(
        data_sample_enable_internal), .RX_IN(RX_IN), .prescale(prescale), 
        .edge_cnt(edge_cnt_counter_internal), .sampled_bit(
        sampled_bit_internal) );
  deserializer_00000008 d ( .CLK(CLK), .RST(n1), .sampled_bit(
        sampled_bit_internal), .deserializer_enable(
        deserializer_enable_internal), .bit_cnt(bit_cnt_internal), .P_DATA(
        RX_P_DATA) );
  parity_checker_00000008 pc ( .CLK(CLK), .RST(n1), .PAR_TYP(PAR_TYP), 
        .parity_checker_enable(1'b0), .bit_cnt(bit_cnt_internal), 
        .sampled_bit(sampled_bit_internal), .parity_error(parity_error) );
  start_checker start ( .CLK(CLK), .RST(n1), .start_checker_enable(
        start_checker_enable_internal), .sampled_bit(sampled_bit_internal), 
        .start_glitch(start_glitch_internal) );
  stop_checker stop ( .CLK(CLK), .RST(n1), .stop_checker_enable(
        stop_checker_enable_internal), .sampled_bit(sampled_bit_internal), 
        .stop_error(framing_error) );
  UART_RX_FSM_00000008 FSM1 ( .CLK(CLK), .RST(n1), .RX_IN(RX_IN), .edge_cnt(
        edge_cnt_counter_internal), .bit_cnt(bit_cnt_internal), .prescale(
        prescale), .stop_error(framing_error), .start_glitch(
        start_glitch_internal), .parity_error(parity_error), .PAR_EN(PAR_EN), 
        .data_sample_enable(data_sample_enable_internal), .enable(
        enable_internal), .deserializer_enable(deserializer_enable_internal), 
        .data_valid(RX_data_valid), .stop_checker_enable(
        stop_checker_enable_internal), .start_checker_enable(
        start_checker_enable_internal), .reset_counters(
        reset_counters_internal) );
  INVX4M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module uart_tx_fsm ( CLK, RST, Data_Valid, ser_done, parity_enable, Ser_enable, 
        mux_sel, busy );
  output [1:0] mux_sel;
  input CLK, RST, Data_Valid, ser_done, parity_enable;
  output Ser_enable, busy;
  wire   busy_c, n4, n5, n6, n7, n8, n9, n1, n2, n3;
  wire   [2:0] current_state;
  wire   [2:0] next_state;

  DFFRQX2M busy_reg ( .D(busy_c), .CK(CLK), .RN(RST), .Q(busy) );
  DFFRQX2M \current_state_reg[1]  ( .D(next_state[1]), .CK(CLK), .RN(RST), .Q(
        current_state[1]) );
  DFFRQX2M \current_state_reg[0]  ( .D(next_state[0]), .CK(CLK), .RN(RST), .Q(
        current_state[0]) );
  DFFRQX2M \current_state_reg[2]  ( .D(next_state[2]), .CK(CLK), .RN(RST), .Q(
        current_state[2]) );
  INVX2M U3 ( .A(n9), .Y(n1) );
  OAI2B2X1M U4 ( .A1N(current_state[2]), .A0(n8), .B0(current_state[2]), .B1(
        n9), .Y(mux_sel[0]) );
  NOR3X2M U5 ( .A(n5), .B(ser_done), .C(current_state[2]), .Y(Ser_enable) );
  OAI21X2M U6 ( .A0(current_state[1]), .A1(n2), .B0(n8), .Y(n9) );
  OAI21X2M U7 ( .A0(current_state[2]), .A1(current_state[0]), .B0(n8), .Y(
        mux_sel[1]) );
  NAND2X2M U8 ( .A(current_state[1]), .B(n2), .Y(n8) );
  NAND2X2M U9 ( .A(n1), .B(current_state[0]), .Y(n5) );
  INVX2M U10 ( .A(current_state[0]), .Y(n2) );
  NOR3X2M U11 ( .A(n3), .B(current_state[2]), .C(n4), .Y(next_state[2]) );
  AOI2B1X1M U12 ( .A1N(parity_enable), .A0(ser_done), .B0(n2), .Y(n4) );
  OAI21X2M U13 ( .A0(current_state[2]), .A1(n2), .B0(n8), .Y(busy_c) );
  AOI21X2M U14 ( .A0(n1), .A1(n5), .B0(current_state[2]), .Y(next_state[1]) );
  AOI21X2M U15 ( .A0(n6), .A1(n7), .B0(current_state[2]), .Y(next_state[0]) );
  NAND2BX2M U16 ( .AN(ser_done), .B(current_state[0]), .Y(n6) );
  OAI21X2M U17 ( .A0(Data_Valid), .A1(current_state[0]), .B0(n3), .Y(n7) );
  INVX2M U18 ( .A(current_state[1]), .Y(n3) );
endmodule


module Serializer_00000008 ( CLK, RST, DATA, Enable, Busy, Data_Valid, ser_out, 
        ser_done );
  input [7:0] DATA;
  input CLK, RST, Enable, Busy, Data_Valid;
  output ser_out, ser_done;
  wire   N23, N24, N25, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n1, n2, n3;
  wire   [7:1] DATA_V;
  wire   [2:0] ser_count;

  DFFRQX2M \DATA_V_reg[0]  ( .D(n17), .CK(CLK), .RN(RST), .Q(ser_out) );
  DFFRQX2M \DATA_V_reg[6]  ( .D(n19), .CK(CLK), .RN(RST), .Q(DATA_V[6]) );
  DFFRQX2M \DATA_V_reg[5]  ( .D(n20), .CK(CLK), .RN(RST), .Q(DATA_V[5]) );
  DFFRQX2M \DATA_V_reg[4]  ( .D(n21), .CK(CLK), .RN(RST), .Q(DATA_V[4]) );
  DFFRQX2M \DATA_V_reg[3]  ( .D(n22), .CK(CLK), .RN(RST), .Q(DATA_V[3]) );
  DFFRQX2M \DATA_V_reg[2]  ( .D(n23), .CK(CLK), .RN(RST), .Q(DATA_V[2]) );
  DFFRQX2M \DATA_V_reg[1]  ( .D(n24), .CK(CLK), .RN(RST), .Q(DATA_V[1]) );
  DFFRQX2M \DATA_V_reg[7]  ( .D(n18), .CK(CLK), .RN(RST), .Q(DATA_V[7]) );
  DFFRQX2M \ser_count_reg[2]  ( .D(N25), .CK(CLK), .RN(RST), .Q(ser_count[2])
         );
  DFFRQX2M \ser_count_reg[1]  ( .D(N24), .CK(CLK), .RN(RST), .Q(ser_count[1])
         );
  DFFRQX2M \ser_count_reg[0]  ( .D(N23), .CK(CLK), .RN(RST), .Q(ser_count[0])
         );
  NOR2BX2M U3 ( .AN(Data_Valid), .B(Busy), .Y(n7) );
  NOR2X2M U4 ( .A(n1), .B(n7), .Y(n6) );
  NOR2X2M U5 ( .A(n7), .B(n6), .Y(n4) );
  INVX2M U6 ( .A(Enable), .Y(n1) );
  OAI32X1M U7 ( .A0(n14), .A1(n2), .A2(n1), .B0(n15), .B1(n3), .Y(N25) );
  NAND2X2M U8 ( .A(ser_count[0]), .B(n3), .Y(n14) );
  AOI21X2M U9 ( .A0(Enable), .A1(n2), .B0(N23), .Y(n15) );
  INVX2M U10 ( .A(ser_count[2]), .Y(n3) );
  AND3X2M U11 ( .A(ser_count[0]), .B(ser_count[2]), .C(ser_count[1]), .Y(
        ser_done) );
  NOR2X2M U12 ( .A(n1), .B(ser_count[0]), .Y(N23) );
  NOR2X2M U13 ( .A(n16), .B(n1), .Y(N24) );
  CLKXOR2X2M U14 ( .A(ser_count[0]), .B(n2), .Y(n16) );
  OAI2BB1X2M U15 ( .A0N(ser_out), .A1N(n4), .B0(n5), .Y(n17) );
  AOI22X1M U16 ( .A0(DATA_V[1]), .A1(n6), .B0(DATA[0]), .B1(n7), .Y(n5) );
  OAI2BB1X2M U17 ( .A0N(DATA_V[1]), .A1N(n4), .B0(n13), .Y(n24) );
  AOI22X1M U18 ( .A0(DATA_V[2]), .A1(n6), .B0(DATA[1]), .B1(n7), .Y(n13) );
  OAI2BB1X2M U19 ( .A0N(n4), .A1N(DATA_V[2]), .B0(n12), .Y(n23) );
  AOI22X1M U20 ( .A0(DATA_V[3]), .A1(n6), .B0(DATA[2]), .B1(n7), .Y(n12) );
  OAI2BB1X2M U21 ( .A0N(n4), .A1N(DATA_V[3]), .B0(n11), .Y(n22) );
  AOI22X1M U22 ( .A0(DATA_V[4]), .A1(n6), .B0(DATA[3]), .B1(n7), .Y(n11) );
  OAI2BB1X2M U23 ( .A0N(n4), .A1N(DATA_V[4]), .B0(n10), .Y(n21) );
  AOI22X1M U24 ( .A0(DATA_V[5]), .A1(n6), .B0(DATA[4]), .B1(n7), .Y(n10) );
  OAI2BB1X2M U25 ( .A0N(n4), .A1N(DATA_V[5]), .B0(n9), .Y(n20) );
  AOI22X1M U26 ( .A0(DATA_V[6]), .A1(n6), .B0(DATA[5]), .B1(n7), .Y(n9) );
  OAI2BB1X2M U27 ( .A0N(n4), .A1N(DATA_V[6]), .B0(n8), .Y(n19) );
  AOI22X1M U28 ( .A0(DATA_V[7]), .A1(n6), .B0(DATA[6]), .B1(n7), .Y(n8) );
  AO22X1M U29 ( .A0(n4), .A1(DATA_V[7]), .B0(DATA[7]), .B1(n7), .Y(n18) );
  INVX2M U30 ( .A(ser_count[1]), .Y(n2) );
endmodule


module mux ( CLK, RST, IN_0, IN_1, IN_2, IN_3, SEL, OUT );
  input [1:0] SEL;
  input CLK, RST, IN_0, IN_1, IN_2, IN_3;
  output OUT;
  wire   mux_out, n2, n3, n1;

  DFFRQX2M OUT_reg ( .D(mux_out), .CK(CLK), .RN(RST), .Q(OUT) );
  INVX2M U3 ( .A(SEL[0]), .Y(n1) );
  OAI2B2X1M U4 ( .A1N(SEL[1]), .A0(n2), .B0(SEL[1]), .B1(n3), .Y(mux_out) );
  AOI22X1M U5 ( .A0(IN_0), .A1(n1), .B0(SEL[0]), .B1(IN_1), .Y(n3) );
  AOI22X1M U6 ( .A0(IN_2), .A1(n1), .B0(IN_3), .B1(SEL[0]), .Y(n2) );
endmodule


module parity_calc_00000008 ( CLK, RST, parity_enable, parity_type, Busy, DATA, 
        Data_Valid, parity );
  input [7:0] DATA;
  input CLK, RST, parity_enable, parity_type, Busy, Data_Valid;
  output parity;
  wire   n1, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n14, n15, n16, n2
;
  wire   [7:0] DATA_V;

  DFFRQX2M \DATA_V_reg[1]  ( .D(n10), .CK(CLK), .RN(RST), .Q(DATA_V[1]) );
  DFFRQX2M \DATA_V_reg[0]  ( .D(n9), .CK(CLK), .RN(RST), .Q(DATA_V[0]) );
  DFFRQX2M \DATA_V_reg[2]  ( .D(n11), .CK(CLK), .RN(RST), .Q(DATA_V[2]) );
  DFFRQX2M parity_reg ( .D(n8), .CK(CLK), .RN(RST), .Q(parity) );
  DFFRQX2M \DATA_V_reg[3]  ( .D(n12), .CK(CLK), .RN(RST), .Q(DATA_V[3]) );
  DFFRQX2M \DATA_V_reg[5]  ( .D(n14), .CK(CLK), .RN(RST), .Q(DATA_V[5]) );
  DFFRQX2M \DATA_V_reg[4]  ( .D(n13), .CK(CLK), .RN(RST), .Q(DATA_V[4]) );
  DFFRQX2M \DATA_V_reg[6]  ( .D(n15), .CK(CLK), .RN(RST), .Q(DATA_V[6]) );
  DFFRQX2M \DATA_V_reg[7]  ( .D(n16), .CK(CLK), .RN(RST), .Q(DATA_V[7]) );
  OAI2BB2X1M U2 ( .B0(n1), .B1(n2), .A0N(parity), .A1N(n2), .Y(n8) );
  INVX2M U3 ( .A(parity_enable), .Y(n2) );
  XOR3XLM U4 ( .A(n3), .B(parity_type), .C(n4), .Y(n1) );
  XOR3XLM U5 ( .A(DATA_V[1]), .B(DATA_V[0]), .C(n5), .Y(n4) );
  XOR3XLM U6 ( .A(DATA_V[5]), .B(DATA_V[4]), .C(n6), .Y(n3) );
  CLKXOR2X2M U7 ( .A(DATA_V[7]), .B(DATA_V[6]), .Y(n6) );
  NOR2BX2M U8 ( .AN(Data_Valid), .B(Busy), .Y(n7) );
  XNOR2X2M U9 ( .A(DATA_V[2]), .B(DATA_V[3]), .Y(n5) );
  AO2B2X2M U10 ( .B0(DATA[0]), .B1(n7), .A0(DATA_V[0]), .A1N(n7), .Y(n9) );
  AO2B2X2M U11 ( .B0(DATA[1]), .B1(n7), .A0(DATA_V[1]), .A1N(n7), .Y(n10) );
  AO2B2X2M U12 ( .B0(DATA[2]), .B1(n7), .A0(DATA_V[2]), .A1N(n7), .Y(n11) );
  AO2B2X2M U13 ( .B0(DATA[3]), .B1(n7), .A0(DATA_V[3]), .A1N(n7), .Y(n12) );
  AO2B2X2M U14 ( .B0(DATA[4]), .B1(n7), .A0(DATA_V[4]), .A1N(n7), .Y(n13) );
  AO2B2X2M U15 ( .B0(DATA[5]), .B1(n7), .A0(DATA_V[5]), .A1N(n7), .Y(n14) );
  AO2B2X2M U16 ( .B0(DATA[6]), .B1(n7), .A0(DATA_V[6]), .A1N(n7), .Y(n15) );
  AO2B2X2M U17 ( .B0(DATA[7]), .B1(n7), .A0(DATA_V[7]), .A1N(n7), .Y(n16) );
endmodule


module UART_TX_00000008 ( CLK, RST, P_DATA, Data_Valid, parity_enable, 
        parity_type, TX_OUT, busy );
  input [7:0] P_DATA;
  input CLK, RST, Data_Valid, parity_enable, parity_type;
  output TX_OUT, busy;
  wire   seriz_done, seriz_en, ser_data, parity, n1, n2;
  wire   [1:0] mux_sel;

  uart_tx_fsm U0_fsm ( .CLK(CLK), .RST(n1), .Data_Valid(Data_Valid), 
        .ser_done(seriz_done), .parity_enable(parity_enable), .Ser_enable(
        seriz_en), .mux_sel(mux_sel), .busy(busy) );
  Serializer_00000008 U0_Serializer ( .CLK(CLK), .RST(n1), .DATA(P_DATA), 
        .Enable(seriz_en), .Busy(busy), .Data_Valid(Data_Valid), .ser_out(
        ser_data), .ser_done(seriz_done) );
  mux U0_mux ( .CLK(CLK), .RST(n1), .IN_0(1'b0), .IN_1(ser_data), .IN_2(parity), .IN_3(1'b1), .SEL(mux_sel), .OUT(TX_OUT) );
  parity_calc_00000008 U0_parity_calc ( .CLK(CLK), .RST(n1), .parity_enable(
        parity_enable), .parity_type(parity_type), .Busy(busy), .DATA(P_DATA), 
        .Data_Valid(Data_Valid), .parity(parity) );
  INVX2M U3 ( .A(n2), .Y(n1) );
  INVX2M U4 ( .A(RST), .Y(n2) );
endmodule


module PULSE_GEN ( LVL_SIG, CLK, RST, PULSE_SIG );
  input LVL_SIG, CLK, RST;
  output PULSE_SIG;
  wire   PREV, N1;

  DFFRQX2M PREV_reg ( .D(LVL_SIG), .CK(CLK), .RN(RST), .Q(PREV) );
  DFFRQX2M PULSE_SIG_reg ( .D(N1), .CK(CLK), .RN(RST), .Q(PULSE_SIG) );
  NOR2BX2M U3 ( .AN(LVL_SIG), .B(PREV), .Y(N1) );
endmodule


module FIFO_wprt_wfull_00000004 ( Wrst, Winc, Wclk, Wq2_rptr, Wadder, Wptr, 
        Wfull );
  input [4:0] Wq2_rptr;
  output [2:0] Wadder;
  output [4:0] Wptr;
  input Wrst, Winc, Wclk;
  output Wfull;
  wire   \Wadder_binary_current[3] , N5, n3, n4, n5, n6, n7, n8, n9, n10, n11,
         n12, n13, n14, n15, n16;
  wire   [3:0] Wadder_binary_next;
  wire   [2:0] Wadder_gray_next;

  DFFRQX2M \Wadder_binary_current_reg[3]  ( .D(n16), .CK(Wclk), .RN(Wrst), .Q(
        \Wadder_binary_current[3] ) );
  DFFRQX2M Wfull_reg ( .D(N5), .CK(Wclk), .RN(Wrst), .Q(Wfull) );
  DFFRQX2M \Wptr_reg[3]  ( .D(n16), .CK(Wclk), .RN(Wrst), .Q(Wptr[3]) );
  DFFRQX2M \Wptr_reg[2]  ( .D(Wadder_gray_next[2]), .CK(Wclk), .RN(Wrst), .Q(
        Wptr[2]) );
  DFFRQX2M \Wptr_reg[1]  ( .D(Wadder_gray_next[1]), .CK(Wclk), .RN(Wrst), .Q(
        Wptr[1]) );
  DFFRQX2M \Wptr_reg[0]  ( .D(Wadder_gray_next[0]), .CK(Wclk), .RN(Wrst), .Q(
        Wptr[0]) );
  DFFRQX1M \Wadder_binary_current_reg[0]  ( .D(Wadder_binary_next[0]), .CK(
        Wclk), .RN(Wrst), .Q(Wadder[0]) );
  DFFRQX1M \Wadder_binary_current_reg[1]  ( .D(n15), .CK(Wclk), .RN(Wrst), .Q(
        Wadder[1]) );
  DFFRQX1M \Wadder_binary_current_reg[2]  ( .D(Wadder_binary_next[2]), .CK(
        Wclk), .RN(Wrst), .Q(Wadder[2]) );
  INVX2M U4 ( .A(1'b1), .Y(Wptr[4]) );
  XNOR2X2M U6 ( .A(n12), .B(Wadder_binary_next[0]), .Y(Wadder_gray_next[0]) );
  INVX2M U7 ( .A(n12), .Y(n15) );
  CLKXOR2X2M U8 ( .A(n16), .B(Wadder_binary_next[2]), .Y(Wadder_gray_next[2])
         );
  CLKXOR2X2M U9 ( .A(Wadder_binary_next[2]), .B(n15), .Y(Wadder_gray_next[1])
         );
  INVX2M U10 ( .A(n7), .Y(n16) );
  XNOR2X2M U11 ( .A(n13), .B(Wadder[2]), .Y(Wadder_binary_next[2]) );
  NAND2X2M U12 ( .A(Wadder[1]), .B(n9), .Y(n13) );
  XNOR2X2M U13 ( .A(n9), .B(Wadder[1]), .Y(n12) );
  XNOR2X2M U14 ( .A(Wadder_gray_next[1]), .B(Wq2_rptr[1]), .Y(n11) );
  XNOR2X2M U15 ( .A(Wadder_gray_next[0]), .B(Wq2_rptr[0]), .Y(n10) );
  NOR4X1M U16 ( .A(n3), .B(n4), .C(n5), .D(n6), .Y(N5) );
  XNOR2X2M U17 ( .A(Wadder_gray_next[0]), .B(Wq2_rptr[4]), .Y(n5) );
  CLKXOR2X2M U18 ( .A(n7), .B(Wq2_rptr[3]), .Y(n6) );
  NAND2X2M U19 ( .A(n10), .B(n11), .Y(n3) );
  NOR2BX2M U20 ( .AN(Winc), .B(Wfull), .Y(n14) );
  AND2X2M U21 ( .A(Wadder[0]), .B(n14), .Y(n9) );
  CLKXOR2X2M U22 ( .A(n8), .B(\Wadder_binary_current[3] ), .Y(n7) );
  NAND3X2M U23 ( .A(Wadder[1]), .B(n9), .C(Wadder[2]), .Y(n8) );
  CLKXOR2X2M U24 ( .A(Wq2_rptr[2]), .B(Wadder_gray_next[2]), .Y(n4) );
  CLKXOR2X2M U25 ( .A(n14), .B(Wadder[0]), .Y(Wadder_binary_next[0]) );
endmodule


module Comb_logic ( Winc, Wfull, Wclken );
  input Winc, Wfull;
  output Wclken;


  NOR2BX2M U1 ( .AN(Winc), .B(Wfull), .Y(Wclken) );
endmodule


module FIFO_MEMORY_00000008_00000008_00000004 ( Wrdata, Wadder, Wclken, Wclk, 
        Rdata, Radder, Rempty_flag, Rclk );
  input [7:0] Wrdata;
  input [2:0] Wadder;
  output [7:0] Rdata;
  input [2:0] Radder;
  input Wclken, Wclk, Rempty_flag, Rclk;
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
         N32, N33, N34, N35, N36, N37, N38, n12, n13, n14, n15, n16, n17, n18,
         n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32,
         n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46,
         n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57, n58, n59, n60,
         n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71, n72, n73, n74,
         n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85, n1, n2, n3, n4,
         n5, n6, n7, n8, n9, n10, n11, n86, n87, n88, n89, n90, n91, n92, n93,
         n94, n95, n96, n97, n98, n99, n100, n101, n102, n103, n104, n105;
  assign N10 = Radder[0];
  assign N11 = Radder[1];
  assign N12 = Radder[2];

  EDFFHQX2M \Rdata_reg[7]  ( .D(N31), .E(n95), .CK(Rclk), .Q(Rdata[7]) );
  EDFFHQX2M \Rdata_reg[6]  ( .D(N32), .E(n95), .CK(Rclk), .Q(Rdata[6]) );
  EDFFHQX2M \Rdata_reg[5]  ( .D(N33), .E(n95), .CK(Rclk), .Q(Rdata[5]) );
  EDFFHQX2M \Rdata_reg[4]  ( .D(N34), .E(n95), .CK(Rclk), .Q(Rdata[4]) );
  EDFFHQX2M \Rdata_reg[3]  ( .D(N35), .E(n95), .CK(Rclk), .Q(Rdata[3]) );
  EDFFHQX2M \Rdata_reg[2]  ( .D(N36), .E(n95), .CK(Rclk), .Q(Rdata[2]) );
  EDFFHQX2M \Rdata_reg[1]  ( .D(N37), .E(n95), .CK(Rclk), .Q(Rdata[1]) );
  EDFFHQX2M \Rdata_reg[0]  ( .D(N38), .E(n95), .CK(Rclk), .Q(Rdata[0]) );
  DFFQX2M \MEM_reg[5][7]  ( .D(n69), .CK(Wclk), .Q(\MEM[5][7] ) );
  DFFQX2M \MEM_reg[5][6]  ( .D(n68), .CK(Wclk), .Q(\MEM[5][6] ) );
  DFFQX2M \MEM_reg[5][5]  ( .D(n67), .CK(Wclk), .Q(\MEM[5][5] ) );
  DFFQX2M \MEM_reg[5][4]  ( .D(n66), .CK(Wclk), .Q(\MEM[5][4] ) );
  DFFQX2M \MEM_reg[5][3]  ( .D(n65), .CK(Wclk), .Q(\MEM[5][3] ) );
  DFFQX2M \MEM_reg[5][2]  ( .D(n64), .CK(Wclk), .Q(\MEM[5][2] ) );
  DFFQX2M \MEM_reg[5][1]  ( .D(n63), .CK(Wclk), .Q(\MEM[5][1] ) );
  DFFQX2M \MEM_reg[5][0]  ( .D(n62), .CK(Wclk), .Q(\MEM[5][0] ) );
  DFFQX2M \MEM_reg[1][7]  ( .D(n37), .CK(Wclk), .Q(\MEM[1][7] ) );
  DFFQX2M \MEM_reg[1][6]  ( .D(n36), .CK(Wclk), .Q(\MEM[1][6] ) );
  DFFQX2M \MEM_reg[1][5]  ( .D(n35), .CK(Wclk), .Q(\MEM[1][5] ) );
  DFFQX2M \MEM_reg[1][4]  ( .D(n34), .CK(Wclk), .Q(\MEM[1][4] ) );
  DFFQX2M \MEM_reg[1][3]  ( .D(n33), .CK(Wclk), .Q(\MEM[1][3] ) );
  DFFQX2M \MEM_reg[1][2]  ( .D(n32), .CK(Wclk), .Q(\MEM[1][2] ) );
  DFFQX2M \MEM_reg[1][1]  ( .D(n31), .CK(Wclk), .Q(\MEM[1][1] ) );
  DFFQX2M \MEM_reg[1][0]  ( .D(n30), .CK(Wclk), .Q(\MEM[1][0] ) );
  DFFQX2M \MEM_reg[7][7]  ( .D(n85), .CK(Wclk), .Q(\MEM[7][7] ) );
  DFFQX2M \MEM_reg[7][6]  ( .D(n84), .CK(Wclk), .Q(\MEM[7][6] ) );
  DFFQX2M \MEM_reg[7][5]  ( .D(n83), .CK(Wclk), .Q(\MEM[7][5] ) );
  DFFQX2M \MEM_reg[7][4]  ( .D(n82), .CK(Wclk), .Q(\MEM[7][4] ) );
  DFFQX2M \MEM_reg[7][3]  ( .D(n81), .CK(Wclk), .Q(\MEM[7][3] ) );
  DFFQX2M \MEM_reg[7][2]  ( .D(n80), .CK(Wclk), .Q(\MEM[7][2] ) );
  DFFQX2M \MEM_reg[7][1]  ( .D(n79), .CK(Wclk), .Q(\MEM[7][1] ) );
  DFFQX2M \MEM_reg[7][0]  ( .D(n78), .CK(Wclk), .Q(\MEM[7][0] ) );
  DFFQX2M \MEM_reg[3][7]  ( .D(n53), .CK(Wclk), .Q(\MEM[3][7] ) );
  DFFQX2M \MEM_reg[3][6]  ( .D(n52), .CK(Wclk), .Q(\MEM[3][6] ) );
  DFFQX2M \MEM_reg[3][5]  ( .D(n51), .CK(Wclk), .Q(\MEM[3][5] ) );
  DFFQX2M \MEM_reg[3][4]  ( .D(n50), .CK(Wclk), .Q(\MEM[3][4] ) );
  DFFQX2M \MEM_reg[3][3]  ( .D(n49), .CK(Wclk), .Q(\MEM[3][3] ) );
  DFFQX2M \MEM_reg[3][2]  ( .D(n48), .CK(Wclk), .Q(\MEM[3][2] ) );
  DFFQX2M \MEM_reg[3][1]  ( .D(n47), .CK(Wclk), .Q(\MEM[3][1] ) );
  DFFQX2M \MEM_reg[3][0]  ( .D(n46), .CK(Wclk), .Q(\MEM[3][0] ) );
  DFFQX2M \MEM_reg[6][7]  ( .D(n77), .CK(Wclk), .Q(\MEM[6][7] ) );
  DFFQX2M \MEM_reg[6][6]  ( .D(n76), .CK(Wclk), .Q(\MEM[6][6] ) );
  DFFQX2M \MEM_reg[6][5]  ( .D(n75), .CK(Wclk), .Q(\MEM[6][5] ) );
  DFFQX2M \MEM_reg[6][4]  ( .D(n74), .CK(Wclk), .Q(\MEM[6][4] ) );
  DFFQX2M \MEM_reg[6][3]  ( .D(n73), .CK(Wclk), .Q(\MEM[6][3] ) );
  DFFQX2M \MEM_reg[6][2]  ( .D(n72), .CK(Wclk), .Q(\MEM[6][2] ) );
  DFFQX2M \MEM_reg[6][1]  ( .D(n71), .CK(Wclk), .Q(\MEM[6][1] ) );
  DFFQX2M \MEM_reg[6][0]  ( .D(n70), .CK(Wclk), .Q(\MEM[6][0] ) );
  DFFQX2M \MEM_reg[2][7]  ( .D(n45), .CK(Wclk), .Q(\MEM[2][7] ) );
  DFFQX2M \MEM_reg[2][6]  ( .D(n44), .CK(Wclk), .Q(\MEM[2][6] ) );
  DFFQX2M \MEM_reg[2][5]  ( .D(n43), .CK(Wclk), .Q(\MEM[2][5] ) );
  DFFQX2M \MEM_reg[2][4]  ( .D(n42), .CK(Wclk), .Q(\MEM[2][4] ) );
  DFFQX2M \MEM_reg[2][3]  ( .D(n41), .CK(Wclk), .Q(\MEM[2][3] ) );
  DFFQX2M \MEM_reg[2][2]  ( .D(n40), .CK(Wclk), .Q(\MEM[2][2] ) );
  DFFQX2M \MEM_reg[2][1]  ( .D(n39), .CK(Wclk), .Q(\MEM[2][1] ) );
  DFFQX2M \MEM_reg[2][0]  ( .D(n38), .CK(Wclk), .Q(\MEM[2][0] ) );
  DFFQX2M \MEM_reg[4][7]  ( .D(n61), .CK(Wclk), .Q(\MEM[4][7] ) );
  DFFQX2M \MEM_reg[4][6]  ( .D(n60), .CK(Wclk), .Q(\MEM[4][6] ) );
  DFFQX2M \MEM_reg[4][5]  ( .D(n59), .CK(Wclk), .Q(\MEM[4][5] ) );
  DFFQX2M \MEM_reg[4][4]  ( .D(n58), .CK(Wclk), .Q(\MEM[4][4] ) );
  DFFQX2M \MEM_reg[4][3]  ( .D(n57), .CK(Wclk), .Q(\MEM[4][3] ) );
  DFFQX2M \MEM_reg[4][2]  ( .D(n56), .CK(Wclk), .Q(\MEM[4][2] ) );
  DFFQX2M \MEM_reg[4][1]  ( .D(n55), .CK(Wclk), .Q(\MEM[4][1] ) );
  DFFQX2M \MEM_reg[4][0]  ( .D(n54), .CK(Wclk), .Q(\MEM[4][0] ) );
  DFFQX2M \MEM_reg[0][7]  ( .D(n29), .CK(Wclk), .Q(\MEM[0][7] ) );
  DFFQX2M \MEM_reg[0][6]  ( .D(n28), .CK(Wclk), .Q(\MEM[0][6] ) );
  DFFQX2M \MEM_reg[0][5]  ( .D(n27), .CK(Wclk), .Q(\MEM[0][5] ) );
  DFFQX2M \MEM_reg[0][4]  ( .D(n26), .CK(Wclk), .Q(\MEM[0][4] ) );
  DFFQX2M \MEM_reg[0][3]  ( .D(n25), .CK(Wclk), .Q(\MEM[0][3] ) );
  DFFQX2M \MEM_reg[0][2]  ( .D(n24), .CK(Wclk), .Q(\MEM[0][2] ) );
  DFFQX2M \MEM_reg[0][1]  ( .D(n23), .CK(Wclk), .Q(\MEM[0][1] ) );
  DFFQX2M \MEM_reg[0][0]  ( .D(n22), .CK(Wclk), .Q(\MEM[0][0] ) );
  NOR2BX2M U2 ( .AN(Wclken), .B(Wadder[2]), .Y(n13) );
  BUFX2M U3 ( .A(n19), .Y(n94) );
  BUFX2M U4 ( .A(n20), .Y(n93) );
  BUFX2M U5 ( .A(n21), .Y(n92) );
  NAND3X2M U6 ( .A(n104), .B(n105), .C(n18), .Y(n17) );
  NAND3X2M U7 ( .A(n104), .B(n105), .C(n13), .Y(n12) );
  NAND3X2M U8 ( .A(n13), .B(n104), .C(Wadder[1]), .Y(n15) );
  NAND3X2M U9 ( .A(Wadder[0]), .B(n13), .C(Wadder[1]), .Y(n16) );
  NAND3X2M U10 ( .A(n13), .B(n105), .C(Wadder[0]), .Y(n14) );
  OAI2BB2X1M U11 ( .B0(n12), .B1(n96), .A0N(\MEM[0][0] ), .A1N(n12), .Y(n22)
         );
  OAI2BB2X1M U12 ( .B0(n12), .B1(n97), .A0N(\MEM[0][1] ), .A1N(n12), .Y(n23)
         );
  OAI2BB2X1M U13 ( .B0(n12), .B1(n98), .A0N(\MEM[0][2] ), .A1N(n12), .Y(n24)
         );
  OAI2BB2X1M U14 ( .B0(n12), .B1(n99), .A0N(\MEM[0][3] ), .A1N(n12), .Y(n25)
         );
  OAI2BB2X1M U15 ( .B0(n12), .B1(n100), .A0N(\MEM[0][4] ), .A1N(n12), .Y(n26)
         );
  OAI2BB2X1M U16 ( .B0(n12), .B1(n101), .A0N(\MEM[0][5] ), .A1N(n12), .Y(n27)
         );
  OAI2BB2X1M U17 ( .B0(n12), .B1(n102), .A0N(\MEM[0][6] ), .A1N(n12), .Y(n28)
         );
  OAI2BB2X1M U18 ( .B0(n12), .B1(n103), .A0N(\MEM[0][7] ), .A1N(n12), .Y(n29)
         );
  OAI2BB2X1M U19 ( .B0(n96), .B1(n15), .A0N(\MEM[2][0] ), .A1N(n15), .Y(n38)
         );
  OAI2BB2X1M U20 ( .B0(n97), .B1(n15), .A0N(\MEM[2][1] ), .A1N(n15), .Y(n39)
         );
  OAI2BB2X1M U21 ( .B0(n98), .B1(n15), .A0N(\MEM[2][2] ), .A1N(n15), .Y(n40)
         );
  OAI2BB2X1M U22 ( .B0(n99), .B1(n15), .A0N(\MEM[2][3] ), .A1N(n15), .Y(n41)
         );
  OAI2BB2X1M U23 ( .B0(n100), .B1(n15), .A0N(\MEM[2][4] ), .A1N(n15), .Y(n42)
         );
  OAI2BB2X1M U24 ( .B0(n101), .B1(n15), .A0N(\MEM[2][5] ), .A1N(n15), .Y(n43)
         );
  OAI2BB2X1M U25 ( .B0(n102), .B1(n15), .A0N(\MEM[2][6] ), .A1N(n15), .Y(n44)
         );
  OAI2BB2X1M U26 ( .B0(n103), .B1(n15), .A0N(\MEM[2][7] ), .A1N(n15), .Y(n45)
         );
  OAI2BB2X1M U27 ( .B0(n96), .B1(n16), .A0N(\MEM[3][0] ), .A1N(n16), .Y(n46)
         );
  OAI2BB2X1M U28 ( .B0(n97), .B1(n16), .A0N(\MEM[3][1] ), .A1N(n16), .Y(n47)
         );
  OAI2BB2X1M U29 ( .B0(n98), .B1(n16), .A0N(\MEM[3][2] ), .A1N(n16), .Y(n48)
         );
  OAI2BB2X1M U30 ( .B0(n99), .B1(n16), .A0N(\MEM[3][3] ), .A1N(n16), .Y(n49)
         );
  OAI2BB2X1M U31 ( .B0(n100), .B1(n16), .A0N(\MEM[3][4] ), .A1N(n16), .Y(n50)
         );
  OAI2BB2X1M U32 ( .B0(n101), .B1(n16), .A0N(\MEM[3][5] ), .A1N(n16), .Y(n51)
         );
  OAI2BB2X1M U33 ( .B0(n102), .B1(n16), .A0N(\MEM[3][6] ), .A1N(n16), .Y(n52)
         );
  OAI2BB2X1M U34 ( .B0(n103), .B1(n16), .A0N(\MEM[3][7] ), .A1N(n16), .Y(n53)
         );
  OAI2BB2X1M U35 ( .B0(n96), .B1(n14), .A0N(\MEM[1][0] ), .A1N(n14), .Y(n30)
         );
  OAI2BB2X1M U36 ( .B0(n97), .B1(n14), .A0N(\MEM[1][1] ), .A1N(n14), .Y(n31)
         );
  OAI2BB2X1M U37 ( .B0(n98), .B1(n14), .A0N(\MEM[1][2] ), .A1N(n14), .Y(n32)
         );
  OAI2BB2X1M U38 ( .B0(n99), .B1(n14), .A0N(\MEM[1][3] ), .A1N(n14), .Y(n33)
         );
  OAI2BB2X1M U39 ( .B0(n100), .B1(n14), .A0N(\MEM[1][4] ), .A1N(n14), .Y(n34)
         );
  OAI2BB2X1M U40 ( .B0(n101), .B1(n14), .A0N(\MEM[1][5] ), .A1N(n14), .Y(n35)
         );
  OAI2BB2X1M U41 ( .B0(n102), .B1(n14), .A0N(\MEM[1][6] ), .A1N(n14), .Y(n36)
         );
  OAI2BB2X1M U42 ( .B0(n103), .B1(n14), .A0N(\MEM[1][7] ), .A1N(n14), .Y(n37)
         );
  OAI2BB2X1M U43 ( .B0(n96), .B1(n17), .A0N(\MEM[4][0] ), .A1N(n17), .Y(n54)
         );
  OAI2BB2X1M U44 ( .B0(n97), .B1(n17), .A0N(\MEM[4][1] ), .A1N(n17), .Y(n55)
         );
  OAI2BB2X1M U45 ( .B0(n98), .B1(n17), .A0N(\MEM[4][2] ), .A1N(n17), .Y(n56)
         );
  OAI2BB2X1M U46 ( .B0(n99), .B1(n17), .A0N(\MEM[4][3] ), .A1N(n17), .Y(n57)
         );
  OAI2BB2X1M U47 ( .B0(n100), .B1(n17), .A0N(\MEM[4][4] ), .A1N(n17), .Y(n58)
         );
  OAI2BB2X1M U48 ( .B0(n101), .B1(n17), .A0N(\MEM[4][5] ), .A1N(n17), .Y(n59)
         );
  OAI2BB2X1M U49 ( .B0(n102), .B1(n17), .A0N(\MEM[4][6] ), .A1N(n17), .Y(n60)
         );
  OAI2BB2X1M U50 ( .B0(n103), .B1(n17), .A0N(\MEM[4][7] ), .A1N(n17), .Y(n61)
         );
  OAI2BB2X1M U51 ( .B0(n96), .B1(n94), .A0N(\MEM[5][0] ), .A1N(n94), .Y(n62)
         );
  OAI2BB2X1M U52 ( .B0(n97), .B1(n94), .A0N(\MEM[5][1] ), .A1N(n94), .Y(n63)
         );
  OAI2BB2X1M U53 ( .B0(n98), .B1(n94), .A0N(\MEM[5][2] ), .A1N(n94), .Y(n64)
         );
  OAI2BB2X1M U54 ( .B0(n99), .B1(n94), .A0N(\MEM[5][3] ), .A1N(n94), .Y(n65)
         );
  OAI2BB2X1M U55 ( .B0(n100), .B1(n94), .A0N(\MEM[5][4] ), .A1N(n94), .Y(n66)
         );
  OAI2BB2X1M U56 ( .B0(n101), .B1(n94), .A0N(\MEM[5][5] ), .A1N(n94), .Y(n67)
         );
  OAI2BB2X1M U57 ( .B0(n102), .B1(n94), .A0N(\MEM[5][6] ), .A1N(n94), .Y(n68)
         );
  OAI2BB2X1M U58 ( .B0(n103), .B1(n94), .A0N(\MEM[5][7] ), .A1N(n94), .Y(n69)
         );
  OAI2BB2X1M U59 ( .B0(n96), .B1(n93), .A0N(\MEM[6][0] ), .A1N(n93), .Y(n70)
         );
  OAI2BB2X1M U60 ( .B0(n97), .B1(n93), .A0N(\MEM[6][1] ), .A1N(n93), .Y(n71)
         );
  OAI2BB2X1M U61 ( .B0(n98), .B1(n93), .A0N(\MEM[6][2] ), .A1N(n93), .Y(n72)
         );
  OAI2BB2X1M U62 ( .B0(n99), .B1(n93), .A0N(\MEM[6][3] ), .A1N(n93), .Y(n73)
         );
  OAI2BB2X1M U63 ( .B0(n100), .B1(n93), .A0N(\MEM[6][4] ), .A1N(n93), .Y(n74)
         );
  OAI2BB2X1M U64 ( .B0(n101), .B1(n93), .A0N(\MEM[6][5] ), .A1N(n93), .Y(n75)
         );
  OAI2BB2X1M U65 ( .B0(n102), .B1(n93), .A0N(\MEM[6][6] ), .A1N(n93), .Y(n76)
         );
  OAI2BB2X1M U66 ( .B0(n103), .B1(n93), .A0N(\MEM[6][7] ), .A1N(n93), .Y(n77)
         );
  OAI2BB2X1M U67 ( .B0(n96), .B1(n92), .A0N(\MEM[7][0] ), .A1N(n92), .Y(n78)
         );
  OAI2BB2X1M U68 ( .B0(n97), .B1(n92), .A0N(\MEM[7][1] ), .A1N(n92), .Y(n79)
         );
  OAI2BB2X1M U69 ( .B0(n98), .B1(n92), .A0N(\MEM[7][2] ), .A1N(n92), .Y(n80)
         );
  OAI2BB2X1M U70 ( .B0(n99), .B1(n92), .A0N(\MEM[7][3] ), .A1N(n92), .Y(n81)
         );
  OAI2BB2X1M U71 ( .B0(n100), .B1(n92), .A0N(\MEM[7][4] ), .A1N(n92), .Y(n82)
         );
  OAI2BB2X1M U72 ( .B0(n101), .B1(n92), .A0N(\MEM[7][5] ), .A1N(n92), .Y(n83)
         );
  OAI2BB2X1M U73 ( .B0(n102), .B1(n92), .A0N(\MEM[7][6] ), .A1N(n92), .Y(n84)
         );
  OAI2BB2X1M U74 ( .B0(n103), .B1(n92), .A0N(\MEM[7][7] ), .A1N(n92), .Y(n85)
         );
  AND2X2M U75 ( .A(Wadder[2]), .B(Wclken), .Y(n18) );
  NAND3X2M U76 ( .A(Wadder[1]), .B(n104), .C(n18), .Y(n20) );
  NAND3X2M U77 ( .A(Wadder[1]), .B(Wadder[0]), .C(n18), .Y(n21) );
  NAND3X2M U78 ( .A(Wadder[0]), .B(n105), .C(n18), .Y(n19) );
  INVX2M U79 ( .A(Wadder[1]), .Y(n105) );
  INVX2M U80 ( .A(Wadder[0]), .Y(n104) );
  INVX2M U81 ( .A(Wrdata[0]), .Y(n96) );
  INVX2M U82 ( .A(Wrdata[1]), .Y(n97) );
  INVX2M U83 ( .A(Wrdata[2]), .Y(n98) );
  INVX2M U84 ( .A(Wrdata[3]), .Y(n99) );
  INVX2M U85 ( .A(Wrdata[4]), .Y(n100) );
  INVX2M U86 ( .A(Wrdata[5]), .Y(n101) );
  INVX2M U87 ( .A(Wrdata[6]), .Y(n102) );
  INVX2M U88 ( .A(Wrdata[7]), .Y(n103) );
  BUFX4M U89 ( .A(N10), .Y(n91) );
  MX2X2M U90 ( .A(n2), .B(n1), .S0(N12), .Y(N38) );
  MX4X1M U91 ( .A(\MEM[4][0] ), .B(\MEM[5][0] ), .C(\MEM[6][0] ), .D(
        \MEM[7][0] ), .S0(n91), .S1(N11), .Y(n1) );
  MX4X1M U92 ( .A(\MEM[0][0] ), .B(\MEM[1][0] ), .C(\MEM[2][0] ), .D(
        \MEM[3][0] ), .S0(n91), .S1(N11), .Y(n2) );
  MX2X2M U93 ( .A(n4), .B(n3), .S0(N12), .Y(N37) );
  MX4X1M U94 ( .A(\MEM[4][1] ), .B(\MEM[5][1] ), .C(\MEM[6][1] ), .D(
        \MEM[7][1] ), .S0(n91), .S1(N11), .Y(n3) );
  MX4X1M U95 ( .A(\MEM[0][1] ), .B(\MEM[1][1] ), .C(\MEM[2][1] ), .D(
        \MEM[3][1] ), .S0(n91), .S1(N11), .Y(n4) );
  MX2X2M U96 ( .A(n6), .B(n5), .S0(N12), .Y(N36) );
  MX4X1M U97 ( .A(\MEM[4][2] ), .B(\MEM[5][2] ), .C(\MEM[6][2] ), .D(
        \MEM[7][2] ), .S0(n91), .S1(N11), .Y(n5) );
  MX4X1M U98 ( .A(\MEM[0][2] ), .B(\MEM[1][2] ), .C(\MEM[2][2] ), .D(
        \MEM[3][2] ), .S0(n91), .S1(N11), .Y(n6) );
  MX2X2M U99 ( .A(n8), .B(n7), .S0(N12), .Y(N35) );
  MX4X1M U100 ( .A(\MEM[4][3] ), .B(\MEM[5][3] ), .C(\MEM[6][3] ), .D(
        \MEM[7][3] ), .S0(n91), .S1(N11), .Y(n7) );
  MX4X1M U101 ( .A(\MEM[0][3] ), .B(\MEM[1][3] ), .C(\MEM[2][3] ), .D(
        \MEM[3][3] ), .S0(n91), .S1(N11), .Y(n8) );
  MX2X2M U102 ( .A(n10), .B(n9), .S0(N12), .Y(N34) );
  MX4X1M U103 ( .A(\MEM[4][4] ), .B(\MEM[5][4] ), .C(\MEM[6][4] ), .D(
        \MEM[7][4] ), .S0(n91), .S1(N11), .Y(n9) );
  MX4X1M U104 ( .A(\MEM[0][4] ), .B(\MEM[1][4] ), .C(\MEM[2][4] ), .D(
        \MEM[3][4] ), .S0(n91), .S1(N11), .Y(n10) );
  MX2X2M U105 ( .A(n86), .B(n11), .S0(N12), .Y(N33) );
  MX4X1M U106 ( .A(\MEM[4][5] ), .B(\MEM[5][5] ), .C(\MEM[6][5] ), .D(
        \MEM[7][5] ), .S0(n91), .S1(N11), .Y(n11) );
  MX4X1M U107 ( .A(\MEM[0][5] ), .B(\MEM[1][5] ), .C(\MEM[2][5] ), .D(
        \MEM[3][5] ), .S0(n91), .S1(N11), .Y(n86) );
  MX2X2M U108 ( .A(n88), .B(n87), .S0(N12), .Y(N32) );
  MX4X1M U109 ( .A(\MEM[4][6] ), .B(\MEM[5][6] ), .C(\MEM[6][6] ), .D(
        \MEM[7][6] ), .S0(n91), .S1(N11), .Y(n87) );
  MX4X1M U110 ( .A(\MEM[0][6] ), .B(\MEM[1][6] ), .C(\MEM[2][6] ), .D(
        \MEM[3][6] ), .S0(n91), .S1(N11), .Y(n88) );
  MX2X2M U111 ( .A(n90), .B(n89), .S0(N12), .Y(N31) );
  MX4X1M U112 ( .A(\MEM[4][7] ), .B(\MEM[5][7] ), .C(\MEM[6][7] ), .D(
        \MEM[7][7] ), .S0(n91), .S1(N11), .Y(n89) );
  MX4X1M U113 ( .A(\MEM[0][7] ), .B(\MEM[1][7] ), .C(\MEM[2][7] ), .D(
        \MEM[3][7] ), .S0(n91), .S1(N11), .Y(n90) );
  INVX2M U114 ( .A(Rempty_flag), .Y(n95) );
endmodule


module FIFO_rptr_rempty_00000004 ( Rinc, Rclk, Rrst, R2q_wptr, Radder, Rempty, 
        Rempty_flag, Rptr );
  input [4:0] R2q_wptr;
  output [2:0] Radder;
  output [4:0] Rptr;
  input Rinc, Rclk, Rrst;
  output Rempty, Rempty_flag;
  wire   N0, N2, \add_22/carry[4] , \add_22/carry[3] , \add_22/carry[2] ,
         \add_22/carry[1] , n1, n2, n3, n4, n5, n6, n7, n8;
  wire   [4:3] Radder_binary_current;
  wire   [4:0] Radder_binary_next;
  wire   [3:0] Radder_gray_next;

  DFFSQX2M Rempty_flag_reg ( .D(N2), .CK(Rclk), .SN(Rrst), .Q(Rempty_flag) );
  DFFRQX2M \Radder_binary_current_reg[4]  ( .D(Radder_binary_next[4]), .CK(
        Rclk), .RN(Rrst), .Q(Radder_binary_current[4]) );
  DFFRQX2M \Radder_binary_current_reg[3]  ( .D(Radder_binary_next[3]), .CK(
        Rclk), .RN(Rrst), .Q(Radder_binary_current[3]) );
  DFFRQX2M \Radder_binary_current_reg[2]  ( .D(Radder_binary_next[2]), .CK(
        Rclk), .RN(Rrst), .Q(Radder[2]) );
  DFFRQX2M \Radder_binary_current_reg[0]  ( .D(Radder_binary_next[0]), .CK(
        Rclk), .RN(Rrst), .Q(Radder[0]) );
  DFFSQX2M Rempty_reg ( .D(N2), .CK(Rclk), .SN(Rrst), .Q(Rempty) );
  DFFRQX2M \Radder_binary_current_reg[1]  ( .D(Radder_binary_next[1]), .CK(
        Rclk), .RN(Rrst), .Q(Radder[1]) );
  DFFRQX2M \Rptr_reg[4]  ( .D(Radder_binary_next[4]), .CK(Rclk), .RN(Rrst), 
        .Q(Rptr[4]) );
  DFFRQX2M \Rptr_reg[0]  ( .D(Radder_gray_next[0]), .CK(Rclk), .RN(Rrst), .Q(
        Rptr[0]) );
  DFFRQX2M \Rptr_reg[1]  ( .D(Radder_gray_next[1]), .CK(Rclk), .RN(Rrst), .Q(
        Rptr[1]) );
  DFFRQX2M \Rptr_reg[2]  ( .D(Radder_gray_next[2]), .CK(Rclk), .RN(Rrst), .Q(
        Rptr[2]) );
  DFFRQX2M \Rptr_reg[3]  ( .D(Radder_gray_next[3]), .CK(Rclk), .RN(Rrst), .Q(
        Rptr[3]) );
  CLKXOR2X2M U3 ( .A(Radder_binary_next[4]), .B(Radder_binary_next[3]), .Y(
        Radder_gray_next[3]) );
  CLKXOR2X2M U4 ( .A(Radder_binary_next[3]), .B(Radder_binary_next[2]), .Y(
        Radder_gray_next[2]) );
  CLKXOR2X2M U5 ( .A(Radder_binary_next[2]), .B(Radder_binary_next[1]), .Y(
        Radder_gray_next[1]) );
  CLKXOR2X2M U6 ( .A(Radder_binary_next[1]), .B(Radder_binary_next[0]), .Y(
        Radder_gray_next[0]) );
  NOR2BX2M U7 ( .AN(Rinc), .B(Rempty), .Y(N0) );
  CLKXOR2X2M U8 ( .A(Radder_binary_current[4]), .B(\add_22/carry[4] ), .Y(
        Radder_binary_next[4]) );
  AND2X1M U9 ( .A(\add_22/carry[3] ), .B(Radder_binary_current[3]), .Y(
        \add_22/carry[4] ) );
  CLKXOR2X2M U10 ( .A(Radder_binary_current[3]), .B(\add_22/carry[3] ), .Y(
        Radder_binary_next[3]) );
  AND2X1M U11 ( .A(\add_22/carry[2] ), .B(Radder[2]), .Y(\add_22/carry[3] ) );
  CLKXOR2X2M U12 ( .A(Radder[2]), .B(\add_22/carry[2] ), .Y(
        Radder_binary_next[2]) );
  AND2X1M U13 ( .A(\add_22/carry[1] ), .B(Radder[1]), .Y(\add_22/carry[2] ) );
  CLKXOR2X2M U14 ( .A(Radder[1]), .B(\add_22/carry[1] ), .Y(
        Radder_binary_next[1]) );
  AND2X1M U15 ( .A(Radder[0]), .B(N0), .Y(\add_22/carry[1] ) );
  CLKXOR2X2M U16 ( .A(N0), .B(Radder[0]), .Y(Radder_binary_next[0]) );
  CLKXOR2X2M U17 ( .A(R2q_wptr[2]), .B(Radder_gray_next[2]), .Y(n8) );
  NOR2BX1M U18 ( .AN(R2q_wptr[0]), .B(Radder_gray_next[0]), .Y(n1) );
  OAI2B2X1M U19 ( .A1N(Radder_gray_next[1]), .A0(n1), .B0(R2q_wptr[1]), .B1(n1), .Y(n4) );
  NOR2BX1M U20 ( .AN(Radder_gray_next[0]), .B(R2q_wptr[0]), .Y(n2) );
  OAI2B2X1M U21 ( .A1N(R2q_wptr[1]), .A0(n2), .B0(Radder_gray_next[1]), .B1(n2), .Y(n3) );
  CLKNAND2X2M U22 ( .A(n4), .B(n3), .Y(n7) );
  CLKXOR2X2M U23 ( .A(R2q_wptr[3]), .B(Radder_gray_next[3]), .Y(n6) );
  CLKXOR2X2M U24 ( .A(R2q_wptr[4]), .B(Radder_binary_next[4]), .Y(n5) );
  NOR4X1M U25 ( .A(n8), .B(n7), .C(n6), .D(n5), .Y(N2) );
endmodule


module BIT_SYNC_00000002_00000005_0 ( ASYNC, CLK, RST, SYNC );
  input [4:0] ASYNC;
  output [4:0] SYNC;
  input CLK, RST;
  wire   \sync_reg[4][0] , \sync_reg[3][0] , \sync_reg[2][0] ,
         \sync_reg[1][0] , \sync_reg[0][0] ;

  DFFRQX2M \sync_reg_reg[4][0]  ( .D(ASYNC[4]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[4][0] ) );
  DFFRQX2M \sync_reg_reg[3][0]  ( .D(ASYNC[3]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[3][0] ) );
  DFFRQX2M \sync_reg_reg[2][0]  ( .D(ASYNC[2]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[2][0] ) );
  DFFRQX2M \sync_reg_reg[1][0]  ( .D(ASYNC[1]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[1][0] ) );
  DFFRQX2M \sync_reg_reg[0][0]  ( .D(ASYNC[0]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[0][0] ) );
  DFFRQX1M \sync_reg_reg[4][1]  ( .D(\sync_reg[4][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[4]) );
  DFFRQX1M \sync_reg_reg[3][1]  ( .D(\sync_reg[3][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[3]) );
  DFFRQX1M \sync_reg_reg[2][1]  ( .D(\sync_reg[2][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[2]) );
  DFFRQX1M \sync_reg_reg[1][1]  ( .D(\sync_reg[1][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[1]) );
  DFFRQX1M \sync_reg_reg[0][1]  ( .D(\sync_reg[0][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[0]) );
endmodule


module BIT_SYNC_00000002_00000005_1 ( ASYNC, CLK, RST, SYNC );
  input [4:0] ASYNC;
  output [4:0] SYNC;
  input CLK, RST;
  wire   \sync_reg[4][0] , \sync_reg[3][0] , \sync_reg[2][0] ,
         \sync_reg[1][0] , \sync_reg[0][0] ;

  DFFRQX2M \sync_reg_reg[0][1]  ( .D(\sync_reg[0][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[0]) );
  DFFRQX2M \sync_reg_reg[1][1]  ( .D(\sync_reg[1][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[1]) );
  DFFRQX2M \sync_reg_reg[4][1]  ( .D(\sync_reg[4][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[4]) );
  DFFRQX2M \sync_reg_reg[3][1]  ( .D(\sync_reg[3][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[3]) );
  DFFRQX2M \sync_reg_reg[2][1]  ( .D(\sync_reg[2][0] ), .CK(CLK), .RN(RST), 
        .Q(SYNC[2]) );
  DFFRQX2M \sync_reg_reg[4][0]  ( .D(ASYNC[4]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[4][0] ) );
  DFFRQX2M \sync_reg_reg[3][0]  ( .D(ASYNC[3]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[3][0] ) );
  DFFRQX2M \sync_reg_reg[2][0]  ( .D(ASYNC[2]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[2][0] ) );
  DFFRQX2M \sync_reg_reg[1][0]  ( .D(ASYNC[1]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[1][0] ) );
  DFFRQX2M \sync_reg_reg[0][0]  ( .D(ASYNC[0]), .CK(CLK), .RN(RST), .Q(
        \sync_reg[0][0] ) );
endmodule


module ASYNC_FIFO_00000008_00000008_00000004_00000002 ( Winc, Wrst, Wclk, Rinc, 
        Rrst, Rclk, Wrdata, Wfull, Rempty, Rdata );
  input [7:0] Wrdata;
  output [7:0] Rdata;
  input Winc, Wrst, Wclk, Rinc, Rrst, Rclk;
  output Wfull, Rempty;
  wire   Wclken_internal, Rempty_flag_internal, n1, n2, n3, n4;
  wire   [4:0] Wq2_rptr_internal;
  wire   [2:0] Wadder_internal;
  wire   [4:0] Wptr_internal;
  wire   [2:0] Radder_internal;
  wire   [4:0] R2q_wptr_internal;
  wire   [4:0] Rptr_internal;
  wire   SYNOPSYS_UNCONNECTED__0;

  FIFO_wprt_wfull_00000004 FIFO_WPTRFULL ( .Wrst(n3), .Winc(Winc), .Wclk(Wclk), 
        .Wq2_rptr(Wq2_rptr_internal), .Wadder(Wadder_internal), .Wptr({
        SYNOPSYS_UNCONNECTED__0, Wptr_internal[3:0]}), .Wfull(Wfull) );
  Comb_logic Clogic ( .Winc(Winc), .Wfull(Wfull), .Wclken(Wclken_internal) );
  FIFO_MEMORY_00000008_00000008_00000004 FIFO_MEM ( .Wrdata(Wrdata), .Wadder(
        Wadder_internal), .Wclken(Wclken_internal), .Wclk(Wclk), .Rdata(Rdata), 
        .Radder(Radder_internal), .Rempty_flag(Rempty_flag_internal), .Rclk(
        Rclk) );
  FIFO_rptr_rempty_00000004 FIFO_RPTRREMPTY ( .Rinc(Rinc), .Rclk(Rclk), .Rrst(
        n1), .R2q_wptr(R2q_wptr_internal), .Radder(Radder_internal), .Rempty(
        Rempty), .Rempty_flag(Rempty_flag_internal), .Rptr(Rptr_internal) );
  BIT_SYNC_00000002_00000005_0 BIT_W2q_rptr ( .ASYNC(Rptr_internal), .CLK(Wclk), .RST(n3), .SYNC(Wq2_rptr_internal) );
  BIT_SYNC_00000002_00000005_1 BIT_r2q_wptr ( .ASYNC({1'b0, Wptr_internal[3:0]}), .CLK(Rclk), .RST(n1), .SYNC(R2q_wptr_internal) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(Rrst), .Y(n2) );
  INVX2M U3 ( .A(n4), .Y(n3) );
  INVX2M U4 ( .A(Wrst), .Y(n4) );
endmodule


module MUX_prescale ( prescale, OUT );
  input [5:0] prescale;
  output [2:0] OUT;
  wire   n1, n2, n3;

  OAI21X2M U3 ( .A0(n1), .A1(n3), .B0(n2), .Y(OUT[0]) );
  AND2X2M U4 ( .A(n2), .B(n3), .Y(OUT[1]) );
  AND2X2M U5 ( .A(n1), .B(n2), .Y(OUT[2]) );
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
         n12, n13, n14, n15, n16, n17, n18, n19, n20, n21;

  ADDFX2M \u_div/u_fa_PartRem_0_6_1  ( .A(\u_div/PartRem[7][1] ), .B(n17), 
        .CI(\u_div/CryTmp[6][1] ), .CO(\u_div/CryTmp[6][2] ), .S(
        \u_div/SumTmp[6][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_1  ( .A(\u_div/PartRem[1][1] ), .B(n17), 
        .CI(\u_div/CryTmp[0][1] ), .CO(\u_div/CryTmp[0][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_1  ( .A(\u_div/PartRem[2][1] ), .B(n17), 
        .CI(\u_div/CryTmp[1][1] ), .CO(\u_div/CryTmp[1][2] ), .S(
        \u_div/SumTmp[1][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_1  ( .A(\u_div/PartRem[3][1] ), .B(n17), 
        .CI(\u_div/CryTmp[2][1] ), .CO(\u_div/CryTmp[2][2] ), .S(
        \u_div/SumTmp[2][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_1  ( .A(\u_div/PartRem[4][1] ), .B(n17), 
        .CI(\u_div/CryTmp[3][1] ), .CO(\u_div/CryTmp[3][2] ), .S(
        \u_div/SumTmp[3][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_1  ( .A(\u_div/PartRem[5][1] ), .B(n17), 
        .CI(\u_div/CryTmp[4][1] ), .CO(\u_div/CryTmp[4][2] ), .S(
        \u_div/SumTmp[4][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_1  ( .A(\u_div/PartRem[6][1] ), .B(n17), 
        .CI(\u_div/CryTmp[5][1] ), .CO(\u_div/CryTmp[5][2] ), .S(
        \u_div/SumTmp[5][1] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_6  ( .A(\u_div/PartRem[2][6] ), .B(n12), 
        .CI(\u_div/CryTmp[1][6] ), .CO(\u_div/CryTmp[1][7] ), .S(
        \u_div/SumTmp[1][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_5  ( .A(\u_div/PartRem[3][5] ), .B(n13), 
        .CI(\u_div/CryTmp[2][5] ), .CO(\u_div/CryTmp[2][6] ), .S(
        \u_div/SumTmp[2][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_3  ( .A(\u_div/PartRem[5][3] ), .B(n15), 
        .CI(\u_div/CryTmp[4][3] ), .CO(\u_div/CryTmp[4][4] ), .S(
        \u_div/SumTmp[4][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_5_2  ( .A(\u_div/PartRem[6][2] ), .B(n16), 
        .CI(\u_div/CryTmp[5][2] ), .CO(\u_div/CryTmp[5][3] ), .S(
        \u_div/SumTmp[5][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_4  ( .A(\u_div/PartRem[4][4] ), .B(n14), 
        .CI(\u_div/CryTmp[3][4] ), .CO(\u_div/CryTmp[3][5] ), .S(
        \u_div/SumTmp[3][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_6  ( .A(\u_div/PartRem[1][6] ), .B(n12), 
        .CI(\u_div/CryTmp[0][6] ), .CO(\u_div/CryTmp[0][7] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_7  ( .A(\u_div/PartRem[1][7] ), .B(n11), 
        .CI(\u_div/CryTmp[0][7] ), .CO(quotient[0]) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_4  ( .A(\u_div/PartRem[1][4] ), .B(n14), 
        .CI(\u_div/CryTmp[0][4] ), .CO(\u_div/CryTmp[0][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_5  ( .A(\u_div/PartRem[1][5] ), .B(n13), 
        .CI(\u_div/CryTmp[0][5] ), .CO(\u_div/CryTmp[0][6] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_5  ( .A(\u_div/PartRem[2][5] ), .B(n13), 
        .CI(\u_div/CryTmp[1][5] ), .CO(\u_div/CryTmp[1][6] ), .S(
        \u_div/SumTmp[1][5] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_4  ( .A(\u_div/PartRem[2][4] ), .B(n14), 
        .CI(\u_div/CryTmp[1][4] ), .CO(\u_div/CryTmp[1][5] ), .S(
        \u_div/SumTmp[1][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_2  ( .A(\u_div/PartRem[1][2] ), .B(n16), 
        .CI(\u_div/CryTmp[0][2] ), .CO(\u_div/CryTmp[0][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_0_3  ( .A(\u_div/PartRem[1][3] ), .B(n15), 
        .CI(\u_div/CryTmp[0][3] ), .CO(\u_div/CryTmp[0][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_3  ( .A(\u_div/PartRem[2][3] ), .B(n15), 
        .CI(\u_div/CryTmp[1][3] ), .CO(\u_div/CryTmp[1][4] ), .S(
        \u_div/SumTmp[1][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_4  ( .A(\u_div/PartRem[3][4] ), .B(n14), 
        .CI(\u_div/CryTmp[2][4] ), .CO(\u_div/CryTmp[2][5] ), .S(
        \u_div/SumTmp[2][4] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_1_2  ( .A(\u_div/PartRem[2][2] ), .B(n16), 
        .CI(\u_div/CryTmp[1][2] ), .CO(\u_div/CryTmp[1][3] ), .S(
        \u_div/SumTmp[1][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_3  ( .A(\u_div/PartRem[3][3] ), .B(n15), 
        .CI(\u_div/CryTmp[2][3] ), .CO(\u_div/CryTmp[2][4] ), .S(
        \u_div/SumTmp[2][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_2_2  ( .A(\u_div/PartRem[3][2] ), .B(n16), 
        .CI(\u_div/CryTmp[2][2] ), .CO(\u_div/CryTmp[2][3] ), .S(
        \u_div/SumTmp[2][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_3  ( .A(\u_div/PartRem[4][3] ), .B(n15), 
        .CI(\u_div/CryTmp[3][3] ), .CO(\u_div/CryTmp[3][4] ), .S(
        \u_div/SumTmp[3][3] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_3_2  ( .A(\u_div/PartRem[4][2] ), .B(n16), 
        .CI(\u_div/CryTmp[3][2] ), .CO(\u_div/CryTmp[3][3] ), .S(
        \u_div/SumTmp[3][2] ) );
  ADDFX2M \u_div/u_fa_PartRem_0_4_2  ( .A(\u_div/PartRem[5][2] ), .B(n16), 
        .CI(\u_div/CryTmp[4][2] ), .CO(\u_div/CryTmp[4][3] ), .S(
        \u_div/SumTmp[4][2] ) );
  INVX2M U1 ( .A(b[0]), .Y(n18) );
  XNOR2X2M U2 ( .A(n18), .B(a[6]), .Y(\u_div/SumTmp[6][0] ) );
  XNOR2X2M U3 ( .A(n18), .B(a[7]), .Y(\u_div/SumTmp[7][0] ) );
  XNOR2X2M U4 ( .A(n18), .B(a[5]), .Y(\u_div/SumTmp[5][0] ) );
  XNOR2X2M U5 ( .A(n18), .B(a[4]), .Y(\u_div/SumTmp[4][0] ) );
  XNOR2X2M U6 ( .A(n18), .B(a[3]), .Y(\u_div/SumTmp[3][0] ) );
  XNOR2X2M U7 ( .A(n18), .B(a[2]), .Y(\u_div/SumTmp[2][0] ) );
  OR2X2M U8 ( .A(n18), .B(a[7]), .Y(\u_div/CryTmp[7][1] ) );
  INVX2M U9 ( .A(b[3]), .Y(n15) );
  INVX2M U10 ( .A(b[4]), .Y(n14) );
  INVX2M U11 ( .A(b[5]), .Y(n13) );
  NAND2X2M U12 ( .A(n3), .B(n4), .Y(\u_div/CryTmp[5][1] ) );
  INVX2M U13 ( .A(a[5]), .Y(n4) );
  INVX2M U14 ( .A(n18), .Y(n3) );
  NAND2X2M U15 ( .A(n5), .B(n6), .Y(\u_div/CryTmp[4][1] ) );
  INVX2M U16 ( .A(a[4]), .Y(n6) );
  INVX2M U17 ( .A(n18), .Y(n5) );
  NAND2X2M U18 ( .A(n5), .B(n7), .Y(\u_div/CryTmp[3][1] ) );
  INVX2M U19 ( .A(a[3]), .Y(n7) );
  NAND2X2M U20 ( .A(n5), .B(n8), .Y(\u_div/CryTmp[2][1] ) );
  INVX2M U21 ( .A(a[2]), .Y(n8) );
  NAND2X2M U22 ( .A(n5), .B(n9), .Y(\u_div/CryTmp[1][1] ) );
  INVX2M U23 ( .A(a[1]), .Y(n9) );
  NAND2X2M U24 ( .A(n5), .B(n10), .Y(\u_div/CryTmp[0][1] ) );
  INVX2M U25 ( .A(a[0]), .Y(n10) );
  NAND2X2M U26 ( .A(n1), .B(n2), .Y(\u_div/CryTmp[6][1] ) );
  INVX2M U27 ( .A(a[6]), .Y(n2) );
  INVX2M U28 ( .A(n18), .Y(n1) );
  INVX2M U29 ( .A(b[1]), .Y(n17) );
  INVX2M U30 ( .A(b[2]), .Y(n16) );
  INVX2M U31 ( .A(b[6]), .Y(n12) );
  XNOR2X2M U32 ( .A(n18), .B(a[1]), .Y(\u_div/SumTmp[1][0] ) );
  INVX2M U33 ( .A(b[7]), .Y(n11) );
  CLKMX2X2M U34 ( .A(\u_div/PartRem[2][6] ), .B(\u_div/SumTmp[1][6] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][7] ) );
  CLKMX2X2M U35 ( .A(\u_div/PartRem[3][5] ), .B(\u_div/SumTmp[2][5] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][6] ) );
  CLKMX2X2M U36 ( .A(\u_div/PartRem[4][4] ), .B(\u_div/SumTmp[3][4] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][5] ) );
  CLKMX2X2M U37 ( .A(\u_div/PartRem[5][3] ), .B(\u_div/SumTmp[4][3] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][4] ) );
  CLKMX2X2M U38 ( .A(\u_div/PartRem[6][2] ), .B(\u_div/SumTmp[5][2] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][3] ) );
  CLKMX2X2M U39 ( .A(\u_div/PartRem[7][1] ), .B(\u_div/SumTmp[6][1] ), .S0(
        quotient[6]), .Y(\u_div/PartRem[6][2] ) );
  CLKMX2X2M U40 ( .A(a[7]), .B(\u_div/SumTmp[7][0] ), .S0(quotient[7]), .Y(
        \u_div/PartRem[7][1] ) );
  CLKMX2X2M U41 ( .A(\u_div/PartRem[2][5] ), .B(\u_div/SumTmp[1][5] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][6] ) );
  CLKMX2X2M U42 ( .A(\u_div/PartRem[3][4] ), .B(\u_div/SumTmp[2][4] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][5] ) );
  CLKMX2X2M U43 ( .A(\u_div/PartRem[4][3] ), .B(\u_div/SumTmp[3][3] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][4] ) );
  CLKMX2X2M U44 ( .A(\u_div/PartRem[5][2] ), .B(\u_div/SumTmp[4][2] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][3] ) );
  CLKMX2X2M U45 ( .A(\u_div/PartRem[6][1] ), .B(\u_div/SumTmp[5][1] ), .S0(
        quotient[5]), .Y(\u_div/PartRem[5][2] ) );
  CLKMX2X2M U46 ( .A(a[6]), .B(\u_div/SumTmp[6][0] ), .S0(quotient[6]), .Y(
        \u_div/PartRem[6][1] ) );
  CLKMX2X2M U47 ( .A(\u_div/PartRem[2][4] ), .B(\u_div/SumTmp[1][4] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][5] ) );
  CLKMX2X2M U48 ( .A(\u_div/PartRem[3][3] ), .B(\u_div/SumTmp[2][3] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][4] ) );
  CLKMX2X2M U49 ( .A(\u_div/PartRem[4][2] ), .B(\u_div/SumTmp[3][2] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][3] ) );
  CLKMX2X2M U50 ( .A(\u_div/PartRem[5][1] ), .B(\u_div/SumTmp[4][1] ), .S0(
        quotient[4]), .Y(\u_div/PartRem[4][2] ) );
  CLKMX2X2M U51 ( .A(a[5]), .B(\u_div/SumTmp[5][0] ), .S0(quotient[5]), .Y(
        \u_div/PartRem[5][1] ) );
  CLKMX2X2M U52 ( .A(\u_div/PartRem[2][3] ), .B(\u_div/SumTmp[1][3] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][4] ) );
  CLKMX2X2M U53 ( .A(\u_div/PartRem[3][2] ), .B(\u_div/SumTmp[2][2] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][3] ) );
  CLKMX2X2M U54 ( .A(\u_div/PartRem[4][1] ), .B(\u_div/SumTmp[3][1] ), .S0(
        quotient[3]), .Y(\u_div/PartRem[3][2] ) );
  CLKMX2X2M U55 ( .A(a[4]), .B(\u_div/SumTmp[4][0] ), .S0(quotient[4]), .Y(
        \u_div/PartRem[4][1] ) );
  CLKMX2X2M U56 ( .A(\u_div/PartRem[2][2] ), .B(\u_div/SumTmp[1][2] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][3] ) );
  CLKMX2X2M U57 ( .A(\u_div/PartRem[3][1] ), .B(\u_div/SumTmp[2][1] ), .S0(
        quotient[2]), .Y(\u_div/PartRem[2][2] ) );
  CLKMX2X2M U58 ( .A(a[3]), .B(\u_div/SumTmp[3][0] ), .S0(quotient[3]), .Y(
        \u_div/PartRem[3][1] ) );
  CLKMX2X2M U59 ( .A(\u_div/PartRem[2][1] ), .B(\u_div/SumTmp[1][1] ), .S0(
        quotient[1]), .Y(\u_div/PartRem[1][2] ) );
  CLKMX2X2M U60 ( .A(a[2]), .B(\u_div/SumTmp[2][0] ), .S0(quotient[2]), .Y(
        \u_div/PartRem[2][1] ) );
  CLKMX2X2M U61 ( .A(a[1]), .B(\u_div/SumTmp[1][0] ), .S0(quotient[1]), .Y(
        \u_div/PartRem[1][1] ) );
  AND4X1M U62 ( .A(\u_div/CryTmp[7][1] ), .B(n19), .C(n17), .D(n16), .Y(
        quotient[7]) );
  AND3X1M U63 ( .A(n19), .B(n16), .C(\u_div/CryTmp[6][2] ), .Y(quotient[6]) );
  AND2X1M U64 ( .A(\u_div/CryTmp[5][3] ), .B(n19), .Y(quotient[5]) );
  AND2X1M U65 ( .A(n20), .B(n15), .Y(n19) );
  AND2X1M U66 ( .A(\u_div/CryTmp[4][4] ), .B(n20), .Y(quotient[4]) );
  AND3X1M U67 ( .A(n21), .B(n14), .C(n13), .Y(n20) );
  AND3X1M U68 ( .A(n21), .B(n13), .C(\u_div/CryTmp[3][5] ), .Y(quotient[3]) );
  AND2X1M U69 ( .A(\u_div/CryTmp[2][6] ), .B(n21), .Y(quotient[2]) );
  NOR2X1M U70 ( .A(b[6]), .B(b[7]), .Y(n21) );
  AND2X1M U71 ( .A(\u_div/CryTmp[1][7] ), .B(n11), .Y(quotient[1]) );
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
  INVX2M U3 ( .A(B[2]), .Y(n7) );
  INVX2M U4 ( .A(B[3]), .Y(n6) );
  INVX2M U5 ( .A(B[4]), .Y(n5) );
  INVX2M U6 ( .A(B[5]), .Y(n4) );
  INVX2M U7 ( .A(B[6]), .Y(n3) );
  INVX2M U8 ( .A(B[1]), .Y(n8) );
  NAND2X2M U9 ( .A(B[0]), .B(n1), .Y(carry[1]) );
  INVX2M U10 ( .A(A[0]), .Y(n1) );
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
  XOR3XLM U1_7 ( .A(A[7]), .B(B[7]), .C(carry[7]), .Y(SUM[7]) );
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
         n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29, n30;

  XOR3XLM S2_6_1 ( .A(\ab[6][1] ), .B(\CARRYB[5][1] ), .C(\SUMB[5][2] ), .Y(
        \SUMB[6][1] ) );
  XOR3XLM S4_0 ( .A(\ab[7][0] ), .B(\CARRYB[6][0] ), .C(\SUMB[6][1] ), .Y(
        PRODUCT[7]) );
  ADDFX2M S1_6_0 ( .A(\ab[6][0] ), .B(\CARRYB[5][0] ), .CI(\SUMB[5][1] ), .CO(
        \CARRYB[6][0] ), .S(PRODUCT[6]) );
  ADDFX2M S1_5_0 ( .A(\ab[5][0] ), .B(\CARRYB[4][0] ), .CI(\SUMB[4][1] ), .CO(
        \CARRYB[5][0] ), .S(PRODUCT[5]) );
  ADDFX2M S2_4_2 ( .A(\ab[4][2] ), .B(\CARRYB[3][2] ), .CI(\SUMB[3][3] ), .CO(
        \CARRYB[4][2] ), .S(\SUMB[4][2] ) );
  ADDFX2M S1_4_0 ( .A(\ab[4][0] ), .B(\CARRYB[3][0] ), .CI(\SUMB[3][1] ), .CO(
        \CARRYB[4][0] ), .S(PRODUCT[4]) );
  ADDFX2M S2_3_2 ( .A(\ab[3][2] ), .B(\CARRYB[2][2] ), .CI(\SUMB[2][3] ), .CO(
        \CARRYB[3][2] ), .S(\SUMB[3][2] ) );
  ADDFX2M S1_3_0 ( .A(\ab[3][0] ), .B(\CARRYB[2][0] ), .CI(\SUMB[2][1] ), .CO(
        \CARRYB[3][0] ), .S(PRODUCT[3]) );
  ADDFX2M S1_2_0 ( .A(\ab[2][0] ), .B(n7), .CI(\SUMB[1][1] ), .CO(
        \CARRYB[2][0] ), .S(PRODUCT[2]) );
  ADDFX2M S2_5_1 ( .A(\ab[5][1] ), .B(\CARRYB[4][1] ), .CI(\SUMB[4][2] ), .CO(
        \CARRYB[5][1] ), .S(\SUMB[5][1] ) );
  XOR3XLM S2_4_3 ( .A(\ab[4][3] ), .B(\CARRYB[3][3] ), .C(\SUMB[3][4] ), .Y(
        \SUMB[4][3] ) );
  XOR3XLM S2_5_2 ( .A(\ab[5][2] ), .B(\CARRYB[4][2] ), .C(\SUMB[4][3] ), .Y(
        \SUMB[5][2] ) );
  ADDFX2M S2_4_1 ( .A(\ab[4][1] ), .B(\CARRYB[3][1] ), .CI(\SUMB[3][2] ), .CO(
        \CARRYB[4][1] ), .S(\SUMB[4][1] ) );
  ADDFX2M S2_3_1 ( .A(\ab[3][1] ), .B(\CARRYB[2][1] ), .CI(\SUMB[2][2] ), .CO(
        \CARRYB[3][1] ), .S(\SUMB[3][1] ) );
  ADDFX2M S2_3_3 ( .A(\ab[3][3] ), .B(\CARRYB[2][3] ), .CI(\SUMB[2][4] ), .CO(
        \CARRYB[3][3] ), .S(\SUMB[3][3] ) );
  XOR3XLM S2_2_5 ( .A(\ab[2][5] ), .B(n8), .C(\SUMB[1][6] ), .Y(\SUMB[2][5] )
         );
  XOR3XLM S2_3_4 ( .A(\ab[3][4] ), .B(\CARRYB[2][4] ), .C(\SUMB[2][5] ), .Y(
        \SUMB[3][4] ) );
  ADDFX2M S2_2_1 ( .A(\ab[2][1] ), .B(n6), .CI(\SUMB[1][2] ), .CO(
        \CARRYB[2][1] ), .S(\SUMB[2][1] ) );
  ADDFX2M S2_2_2 ( .A(\ab[2][2] ), .B(n5), .CI(\SUMB[1][3] ), .CO(
        \CARRYB[2][2] ), .S(\SUMB[2][2] ) );
  ADDFX2M S2_2_3 ( .A(\ab[2][3] ), .B(n4), .CI(\SUMB[1][4] ), .CO(
        \CARRYB[2][3] ), .S(\SUMB[2][3] ) );
  ADDFX2M S2_2_4 ( .A(\ab[2][4] ), .B(n3), .CI(\SUMB[1][5] ), .CO(
        \CARRYB[2][4] ), .S(\SUMB[2][4] ) );
  AND2X2M U2 ( .A(\ab[0][5] ), .B(\ab[1][4] ), .Y(n3) );
  AND2X2M U3 ( .A(\ab[0][4] ), .B(\ab[1][3] ), .Y(n4) );
  AND2X2M U4 ( .A(\ab[0][3] ), .B(\ab[1][2] ), .Y(n5) );
  AND2X2M U5 ( .A(\ab[0][2] ), .B(\ab[1][1] ), .Y(n6) );
  AND2X2M U6 ( .A(\ab[0][1] ), .B(\ab[1][0] ), .Y(n7) );
  INVX2M U7 ( .A(\ab[0][6] ), .Y(n14) );
  INVX2M U8 ( .A(\ab[0][5] ), .Y(n13) );
  INVX2M U9 ( .A(\ab[0][4] ), .Y(n12) );
  INVX2M U10 ( .A(\ab[0][2] ), .Y(n10) );
  INVX2M U11 ( .A(\ab[0][3] ), .Y(n11) );
  AND2X2M U12 ( .A(\ab[0][6] ), .B(\ab[1][5] ), .Y(n8) );
  INVX2M U13 ( .A(\ab[0][1] ), .Y(n9) );
  XNOR2X2M U14 ( .A(\ab[1][0] ), .B(n9), .Y(PRODUCT[1]) );
  XNOR2X2M U15 ( .A(\ab[1][5] ), .B(n14), .Y(\SUMB[1][5] ) );
  XNOR2X2M U16 ( .A(\ab[1][4] ), .B(n13), .Y(\SUMB[1][4] ) );
  XNOR2X2M U17 ( .A(\ab[1][3] ), .B(n12), .Y(\SUMB[1][3] ) );
  XNOR2X2M U18 ( .A(\ab[1][2] ), .B(n11), .Y(\SUMB[1][2] ) );
  XNOR2X2M U19 ( .A(\ab[1][1] ), .B(n10), .Y(\SUMB[1][1] ) );
  CLKXOR2X2M U20 ( .A(\ab[1][6] ), .B(\ab[0][7] ), .Y(\SUMB[1][6] ) );
  INVX2M U21 ( .A(A[1]), .Y(n29) );
  INVX2M U22 ( .A(A[0]), .Y(n30) );
  INVX2M U23 ( .A(A[7]), .Y(n23) );
  INVX2M U24 ( .A(B[2]), .Y(n20) );
  INVX2M U25 ( .A(B[3]), .Y(n19) );
  INVX2M U26 ( .A(B[4]), .Y(n18) );
  INVX2M U27 ( .A(B[6]), .Y(n16) );
  INVX2M U28 ( .A(B[5]), .Y(n17) );
  INVX2M U29 ( .A(B[0]), .Y(n22) );
  INVX2M U30 ( .A(A[2]), .Y(n28) );
  INVX2M U31 ( .A(A[3]), .Y(n27) );
  INVX2M U32 ( .A(A[4]), .Y(n26) );
  INVX2M U33 ( .A(B[1]), .Y(n21) );
  INVX2M U34 ( .A(B[7]), .Y(n15) );
  INVX2M U35 ( .A(A[6]), .Y(n24) );
  INVX2M U36 ( .A(A[5]), .Y(n25) );
  NOR2X1M U37 ( .A(n23), .B(n22), .Y(\ab[7][0] ) );
  NOR2X1M U38 ( .A(n21), .B(n24), .Y(\ab[6][1] ) );
  NOR2X1M U39 ( .A(n22), .B(n24), .Y(\ab[6][0] ) );
  NOR2X1M U40 ( .A(n20), .B(n25), .Y(\ab[5][2] ) );
  NOR2X1M U41 ( .A(n21), .B(n25), .Y(\ab[5][1] ) );
  NOR2X1M U42 ( .A(n22), .B(n25), .Y(\ab[5][0] ) );
  NOR2X1M U43 ( .A(n19), .B(n26), .Y(\ab[4][3] ) );
  NOR2X1M U44 ( .A(n20), .B(n26), .Y(\ab[4][2] ) );
  NOR2X1M U45 ( .A(n21), .B(n26), .Y(\ab[4][1] ) );
  NOR2X1M U46 ( .A(n22), .B(n26), .Y(\ab[4][0] ) );
  NOR2X1M U47 ( .A(n18), .B(n27), .Y(\ab[3][4] ) );
  NOR2X1M U48 ( .A(n19), .B(n27), .Y(\ab[3][3] ) );
  NOR2X1M U49 ( .A(n20), .B(n27), .Y(\ab[3][2] ) );
  NOR2X1M U50 ( .A(n21), .B(n27), .Y(\ab[3][1] ) );
  NOR2X1M U51 ( .A(n22), .B(n27), .Y(\ab[3][0] ) );
  NOR2X1M U52 ( .A(n17), .B(n28), .Y(\ab[2][5] ) );
  NOR2X1M U53 ( .A(n18), .B(n28), .Y(\ab[2][4] ) );
  NOR2X1M U54 ( .A(n19), .B(n28), .Y(\ab[2][3] ) );
  NOR2X1M U55 ( .A(n20), .B(n28), .Y(\ab[2][2] ) );
  NOR2X1M U56 ( .A(n21), .B(n28), .Y(\ab[2][1] ) );
  NOR2X1M U57 ( .A(n22), .B(n28), .Y(\ab[2][0] ) );
  NOR2X1M U58 ( .A(n16), .B(n29), .Y(\ab[1][6] ) );
  NOR2X1M U59 ( .A(n17), .B(n29), .Y(\ab[1][5] ) );
  NOR2X1M U60 ( .A(n18), .B(n29), .Y(\ab[1][4] ) );
  NOR2X1M U61 ( .A(n19), .B(n29), .Y(\ab[1][3] ) );
  NOR2X1M U62 ( .A(n20), .B(n29), .Y(\ab[1][2] ) );
  NOR2X1M U63 ( .A(n21), .B(n29), .Y(\ab[1][1] ) );
  NOR2X1M U64 ( .A(n22), .B(n29), .Y(\ab[1][0] ) );
  NOR2X1M U65 ( .A(n15), .B(n30), .Y(\ab[0][7] ) );
  NOR2X1M U66 ( .A(n16), .B(n30), .Y(\ab[0][6] ) );
  NOR2X1M U67 ( .A(n17), .B(n30), .Y(\ab[0][5] ) );
  NOR2X1M U68 ( .A(n18), .B(n30), .Y(\ab[0][4] ) );
  NOR2X1M U69 ( .A(n19), .B(n30), .Y(\ab[0][3] ) );
  NOR2X1M U70 ( .A(n20), .B(n30), .Y(\ab[0][2] ) );
  NOR2X1M U71 ( .A(n21), .B(n30), .Y(\ab[0][1] ) );
  NOR2X1M U72 ( .A(n22), .B(n30), .Y(PRODUCT[0]) );
endmodule


module ARITHMATIC_UNIT_00000008_00000008 ( A, B, ALU_FUN, CLK, RST, 
        Arith_Enable, Arith_OUT, Arith_Flag );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Arith_OUT;
  input CLK, RST, Arith_Enable;
  output Arith_Flag;
  wire   N18, N19, N20, N21, N22, N23, N24, N25, N26, N27, N28, N29, N30, N31,
         N32, N33, N34, N35, N36, N37, N38, N39, N40, N41, N42, N43, N44, N45,
         N46, N47, N48, N49, N58, N59, N60, N61, N62, N63, N64, N65, n8, n9,
         n10, n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n22, n23,
         n24, n25, n26, n27, n3, n4;
  wire   SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        SYNOPSYS_UNCONNECTED__6, SYNOPSYS_UNCONNECTED__7;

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
  DFFRQX2M \Arith_OUT_reg[7]  ( .D(N65), .CK(CLK), .RN(RST), .Q(Arith_OUT[7])
         );
  DFFRQX2M \Arith_OUT_reg[6]  ( .D(N64), .CK(CLK), .RN(RST), .Q(Arith_OUT[6])
         );
  DFFRQX2M \Arith_OUT_reg[5]  ( .D(N63), .CK(CLK), .RN(RST), .Q(Arith_OUT[5])
         );
  DFFRQX2M \Arith_OUT_reg[4]  ( .D(N62), .CK(CLK), .RN(RST), .Q(Arith_OUT[4])
         );
  DFFRQX2M \Arith_OUT_reg[3]  ( .D(N61), .CK(CLK), .RN(RST), .Q(Arith_OUT[3])
         );
  DFFRQX2M \Arith_OUT_reg[2]  ( .D(N60), .CK(CLK), .RN(RST), .Q(Arith_OUT[2])
         );
  DFFRQX2M \Arith_OUT_reg[1]  ( .D(N59), .CK(CLK), .RN(RST), .Q(Arith_OUT[1])
         );
  DFFRQX2M \Arith_OUT_reg[0]  ( .D(N58), .CK(CLK), .RN(RST), .Q(Arith_OUT[0])
         );
  DFFRQX2M Arith_Flag_reg ( .D(Arith_Enable), .CK(CLK), .RN(RST), .Q(
        Arith_Flag) );
  AOI21X2M U3 ( .A0(n24), .A1(n25), .B0(n3), .Y(N59) );
  AOI22X1M U4 ( .A0(N27), .A1(n12), .B0(N19), .B1(n13), .Y(n24) );
  AOI22X1M U7 ( .A0(N43), .A1(n10), .B0(N35), .B1(n11), .Y(n25) );
  AOI21X2M U8 ( .A0(n22), .A1(n23), .B0(n3), .Y(N60) );
  AOI22X1M U9 ( .A0(N28), .A1(n12), .B0(N20), .B1(n13), .Y(n22) );
  AOI22X1M U10 ( .A0(N44), .A1(n10), .B0(N36), .B1(n11), .Y(n23) );
  AOI21X2M U11 ( .A0(n20), .A1(n21), .B0(n3), .Y(N61) );
  AOI22X1M U12 ( .A0(N29), .A1(n12), .B0(N21), .B1(n13), .Y(n20) );
  AOI22X1M U13 ( .A0(N45), .A1(n10), .B0(N37), .B1(n11), .Y(n21) );
  AOI21X2M U14 ( .A0(n18), .A1(n19), .B0(n3), .Y(N62) );
  AOI22X1M U15 ( .A0(N30), .A1(n12), .B0(N22), .B1(n13), .Y(n18) );
  AOI22X1M U16 ( .A0(N46), .A1(n10), .B0(N38), .B1(n11), .Y(n19) );
  AOI21X2M U17 ( .A0(n16), .A1(n17), .B0(n3), .Y(N63) );
  AOI22X1M U18 ( .A0(N31), .A1(n12), .B0(N23), .B1(n13), .Y(n16) );
  AOI22X1M U19 ( .A0(N47), .A1(n10), .B0(N39), .B1(n11), .Y(n17) );
  AOI21X2M U20 ( .A0(n14), .A1(n15), .B0(n3), .Y(N64) );
  AOI22X1M U21 ( .A0(N32), .A1(n12), .B0(N24), .B1(n13), .Y(n14) );
  AOI22X1M U22 ( .A0(N48), .A1(n10), .B0(N40), .B1(n11), .Y(n15) );
  INVX2M U23 ( .A(Arith_Enable), .Y(n3) );
  AOI21X2M U24 ( .A0(n26), .A1(n27), .B0(n3), .Y(N58) );
  AOI22X1M U25 ( .A0(N26), .A1(n12), .B0(N18), .B1(n13), .Y(n26) );
  AOI22X1M U26 ( .A0(N42), .A1(n10), .B0(N34), .B1(n11), .Y(n27) );
  AOI21X2M U27 ( .A0(n8), .A1(n9), .B0(n3), .Y(N65) );
  AOI22X1M U28 ( .A0(N33), .A1(n12), .B0(N25), .B1(n13), .Y(n8) );
  AOI22X1M U29 ( .A0(N49), .A1(n10), .B0(N41), .B1(n11), .Y(n9) );
  NOR2X2M U30 ( .A(n4), .B(ALU_FUN[1]), .Y(n12) );
  NOR2X2M U31 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n13) );
  INVX2M U32 ( .A(ALU_FUN[0]), .Y(n4) );
  AND2X2M U33 ( .A(ALU_FUN[1]), .B(ALU_FUN[0]), .Y(n10) );
  AND2X2M U34 ( .A(ALU_FUN[1]), .B(n4), .Y(n11) );
endmodule


module LOGIC_UNIT_00000008_00000008 ( A, B, ALU_FUN, CLK, RST, Logic_Enable, 
        Logic_OUT, Logic_Flag );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Logic_OUT;
  input CLK, RST, Logic_Enable;
  output Logic_Flag;
  wire   N56, N57, N58, N59, N60, N61, N62, N63, n16, n17, n18, n19, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n1, n2, n3, n4, n5, n6, n7,
         n8, n9, n10, n11, n12, n13, n14, n15, n44;

  DFFRQX2M Logic_Flag_reg ( .D(Logic_Enable), .CK(CLK), .RN(RST), .Q(
        Logic_Flag) );
  DFFRQX2M \Logic_OUT_reg[7]  ( .D(N63), .CK(CLK), .RN(RST), .Q(Logic_OUT[7])
         );
  DFFRQX2M \Logic_OUT_reg[6]  ( .D(N62), .CK(CLK), .RN(RST), .Q(Logic_OUT[6])
         );
  DFFRQX2M \Logic_OUT_reg[5]  ( .D(N61), .CK(CLK), .RN(RST), .Q(Logic_OUT[5])
         );
  DFFRQX2M \Logic_OUT_reg[4]  ( .D(N60), .CK(CLK), .RN(RST), .Q(Logic_OUT[4])
         );
  DFFRQX2M \Logic_OUT_reg[3]  ( .D(N59), .CK(CLK), .RN(RST), .Q(Logic_OUT[3])
         );
  DFFRQX2M \Logic_OUT_reg[2]  ( .D(N58), .CK(CLK), .RN(RST), .Q(Logic_OUT[2])
         );
  DFFRQX2M \Logic_OUT_reg[1]  ( .D(N57), .CK(CLK), .RN(RST), .Q(Logic_OUT[1])
         );
  DFFRQX2M \Logic_OUT_reg[0]  ( .D(N56), .CK(CLK), .RN(RST), .Q(Logic_OUT[0])
         );
  NAND2X2M U3 ( .A(Logic_Enable), .B(n44), .Y(n24) );
  OAI21X2M U4 ( .A0(n24), .A1(n15), .B0(n20), .Y(n43) );
  OAI21X2M U5 ( .A0(n24), .A1(n14), .B0(n20), .Y(n40) );
  OAI21X2M U6 ( .A0(n24), .A1(n13), .B0(n20), .Y(n37) );
  OAI21X2M U7 ( .A0(n24), .A1(n12), .B0(n20), .Y(n34) );
  OAI21X2M U8 ( .A0(n24), .A1(n11), .B0(n20), .Y(n31) );
  OAI21X2M U9 ( .A0(n24), .A1(n10), .B0(n20), .Y(n28) );
  OAI21X2M U10 ( .A0(n24), .A1(n9), .B0(n20), .Y(n23) );
  NAND3X2M U11 ( .A(ALU_FUN[0]), .B(n44), .C(Logic_Enable), .Y(n20) );
  OAI221X1M U12 ( .A0(A[6]), .A1(n1), .B0(n9), .B1(n20), .C0(n21), .Y(N62) );
  AOI22X1M U13 ( .A0(n22), .A1(n2), .B0(B[6]), .B1(n23), .Y(n21) );
  INVX2M U14 ( .A(B[6]), .Y(n2) );
  OAI21X2M U15 ( .A0(A[6]), .A1(n25), .B0(n1), .Y(n22) );
  OAI221X1M U16 ( .A0(A[1]), .A1(n1), .B0(n20), .B1(n14), .C0(n38), .Y(N57) );
  AOI22X1M U17 ( .A0(n39), .A1(n7), .B0(B[1]), .B1(n40), .Y(n38) );
  INVX2M U18 ( .A(B[1]), .Y(n7) );
  OAI21X2M U19 ( .A0(A[1]), .A1(n25), .B0(n1), .Y(n39) );
  OAI221X1M U20 ( .A0(A[2]), .A1(n1), .B0(n20), .B1(n13), .C0(n35), .Y(N58) );
  AOI22X1M U21 ( .A0(n36), .A1(n6), .B0(B[2]), .B1(n37), .Y(n35) );
  INVX2M U22 ( .A(B[2]), .Y(n6) );
  OAI21X2M U23 ( .A0(A[2]), .A1(n25), .B0(n1), .Y(n36) );
  OAI221X1M U24 ( .A0(A[3]), .A1(n1), .B0(n20), .B1(n12), .C0(n32), .Y(N59) );
  AOI22X1M U25 ( .A0(n33), .A1(n5), .B0(B[3]), .B1(n34), .Y(n32) );
  INVX2M U26 ( .A(B[3]), .Y(n5) );
  OAI21X2M U27 ( .A0(A[3]), .A1(n25), .B0(n1), .Y(n33) );
  OAI221X1M U28 ( .A0(A[4]), .A1(n1), .B0(n20), .B1(n11), .C0(n29), .Y(N60) );
  AOI22X1M U29 ( .A0(n30), .A1(n4), .B0(B[4]), .B1(n31), .Y(n29) );
  INVX2M U30 ( .A(B[4]), .Y(n4) );
  OAI21X2M U31 ( .A0(A[4]), .A1(n25), .B0(n1), .Y(n30) );
  OAI221X1M U32 ( .A0(A[5]), .A1(n1), .B0(n20), .B1(n10), .C0(n26), .Y(N61) );
  AOI22X1M U33 ( .A0(n27), .A1(n3), .B0(B[5]), .B1(n28), .Y(n26) );
  INVX2M U34 ( .A(B[5]), .Y(n3) );
  OAI21X2M U35 ( .A0(A[5]), .A1(n25), .B0(n1), .Y(n27) );
  NAND2X2M U36 ( .A(Logic_Enable), .B(ALU_FUN[1]), .Y(n25) );
  OAI221X1M U37 ( .A0(A[0]), .A1(n1), .B0(n20), .B1(n15), .C0(n41), .Y(N56) );
  AOI22X1M U38 ( .A0(n42), .A1(n8), .B0(B[0]), .B1(n43), .Y(n41) );
  INVX2M U39 ( .A(B[0]), .Y(n8) );
  OAI21X2M U40 ( .A0(A[0]), .A1(n25), .B0(n1), .Y(n42) );
  BUFX2M U41 ( .A(n19), .Y(n1) );
  NAND3BX2M U42 ( .AN(ALU_FUN[0]), .B(ALU_FUN[1]), .C(Logic_Enable), .Y(n19)
         );
  NOR2BX2M U43 ( .AN(Logic_Enable), .B(n16), .Y(N63) );
  XNOR2X2M U44 ( .A(ALU_FUN[1]), .B(n17), .Y(n16) );
  OAI2BB1X2M U45 ( .A0N(ALU_FUN[0]), .A1N(A[7]), .B0(n18), .Y(n17) );
  OAI21X2M U46 ( .A0(ALU_FUN[0]), .A1(A[7]), .B0(B[7]), .Y(n18) );
  INVX2M U47 ( .A(ALU_FUN[1]), .Y(n44) );
  INVX2M U48 ( .A(A[6]), .Y(n9) );
  INVX2M U49 ( .A(A[1]), .Y(n14) );
  INVX2M U50 ( .A(A[0]), .Y(n15) );
  INVX2M U51 ( .A(A[2]), .Y(n13) );
  INVX2M U52 ( .A(A[3]), .Y(n12) );
  INVX2M U53 ( .A(A[4]), .Y(n11) );
  INVX2M U54 ( .A(A[5]), .Y(n10) );
endmodule


module CMP_UNIT_00000008_00000008 ( A, B, ALU_FUN, CLK, RST, CMP_Enable, 
        CMP_OUT, CMP_Flag );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] CMP_OUT;
  input CLK, RST, CMP_Enable;
  output CMP_Flag;
  wire   N18, N19, N20, N23, N24, n8, n9, n15, n16, n17, n18, n19, n20, n21,
         n22, n23, n24, n25, n26, n27, n28, n29, n30, n31, n32, n33, n34, n35,
         n36, n37, n38, n39, n40, n41, n42, n43, n44, n45, n46, n47, n48, n49,
         n50, n51, n52;

  DFFRQX2M \CMP_OUT_reg[1]  ( .D(N24), .CK(CLK), .RN(RST), .Q(CMP_OUT[1]) );
  DFFRQX2M \CMP_OUT_reg[0]  ( .D(N23), .CK(CLK), .RN(RST), .Q(CMP_OUT[0]) );
  DFFRQX2M CMP_Flag_reg ( .D(CMP_Enable), .CK(CLK), .RN(RST), .Q(CMP_Flag) );
  INVX2M U5 ( .A(1'b1), .Y(CMP_OUT[2]) );
  INVX2M U11 ( .A(1'b1), .Y(CMP_OUT[3]) );
  INVX2M U13 ( .A(1'b1), .Y(CMP_OUT[4]) );
  INVX2M U15 ( .A(1'b1), .Y(CMP_OUT[5]) );
  INVX2M U17 ( .A(1'b1), .Y(CMP_OUT[6]) );
  INVX2M U19 ( .A(1'b1), .Y(CMP_OUT[7]) );
  INVX2M U21 ( .A(CMP_Enable), .Y(n50) );
  INVX2M U22 ( .A(A[6]), .Y(n42) );
  NOR3X2M U23 ( .A(n50), .B(n9), .C(n52), .Y(N23) );
  AOI22X1M U24 ( .A0(N18), .A1(n51), .B0(ALU_FUN[1]), .B1(N20), .Y(n9) );
  INVX2M U25 ( .A(B[6]), .Y(n49) );
  NOR3X2M U26 ( .A(n50), .B(n8), .C(n51), .Y(N24) );
  AOI22X1M U27 ( .A0(N19), .A1(n52), .B0(N20), .B1(ALU_FUN[0]), .Y(n8) );
  INVX2M U28 ( .A(n15), .Y(n45) );
  INVX2M U29 ( .A(n26), .Y(n47) );
  INVX2M U30 ( .A(A[1]), .Y(n41) );
  INVX2M U31 ( .A(B[0]), .Y(n44) );
  INVX2M U32 ( .A(B[2]), .Y(n46) );
  INVX2M U33 ( .A(A[7]), .Y(n43) );
  INVX2M U34 ( .A(B[3]), .Y(n48) );
  INVX2M U35 ( .A(ALU_FUN[1]), .Y(n51) );
  INVX2M U36 ( .A(ALU_FUN[0]), .Y(n52) );
  NOR2X1M U37 ( .A(n43), .B(B[7]), .Y(n37) );
  NAND2BX1M U38 ( .AN(B[4]), .B(A[4]), .Y(n30) );
  NAND2BX1M U39 ( .AN(A[4]), .B(B[4]), .Y(n19) );
  CLKNAND2X2M U40 ( .A(n30), .B(n19), .Y(n32) );
  NOR2X1M U41 ( .A(n48), .B(A[3]), .Y(n27) );
  NOR2X1M U42 ( .A(n46), .B(A[2]), .Y(n18) );
  NOR2X1M U43 ( .A(n44), .B(A[0]), .Y(n15) );
  CLKNAND2X2M U44 ( .A(A[2]), .B(n46), .Y(n29) );
  NAND2BX1M U45 ( .AN(n18), .B(n29), .Y(n24) );
  AOI21X1M U46 ( .A0(n15), .A1(n41), .B0(B[1]), .Y(n16) );
  AOI211X1M U47 ( .A0(A[1]), .A1(n45), .B0(n24), .C0(n16), .Y(n17) );
  CLKNAND2X2M U48 ( .A(A[3]), .B(n48), .Y(n28) );
  OAI31X1M U49 ( .A0(n27), .A1(n18), .A2(n17), .B0(n28), .Y(n20) );
  NAND2BX1M U50 ( .AN(A[5]), .B(B[5]), .Y(n35) );
  OAI211X1M U51 ( .A0(n32), .A1(n20), .B0(n19), .C0(n35), .Y(n21) );
  NAND2BX1M U52 ( .AN(B[5]), .B(A[5]), .Y(n31) );
  XNOR2X1M U53 ( .A(A[6]), .B(B[6]), .Y(n34) );
  AOI32X1M U54 ( .A0(n21), .A1(n31), .A2(n34), .B0(B[6]), .B1(n42), .Y(n22) );
  CLKNAND2X2M U55 ( .A(B[7]), .B(n43), .Y(n38) );
  OAI21X1M U56 ( .A0(n37), .A1(n22), .B0(n38), .Y(N20) );
  CLKNAND2X2M U57 ( .A(A[0]), .B(n44), .Y(n25) );
  OA21X1M U58 ( .A0(n25), .A1(n41), .B0(B[1]), .Y(n23) );
  AOI211X1M U59 ( .A0(n25), .A1(n41), .B0(n24), .C0(n23), .Y(n26) );
  AOI31X1M U60 ( .A0(n47), .A1(n29), .A2(n28), .B0(n27), .Y(n33) );
  OAI2B11X1M U61 ( .A1N(n33), .A0(n32), .B0(n31), .C0(n30), .Y(n36) );
  AOI32X1M U62 ( .A0(n36), .A1(n35), .A2(n34), .B0(A[6]), .B1(n49), .Y(n39) );
  AOI2B1X1M U63 ( .A1N(n39), .A0(n38), .B0(n37), .Y(n40) );
  CLKINVX1M U64 ( .A(n40), .Y(N19) );
  NOR2X1M U65 ( .A(N20), .B(N19), .Y(N18) );
endmodule


module SHIFT_UNIT_00000008_00000008 ( A, B, ALU_FUN, CLK, RST, Shift_Enable, 
        Shift_OUT, Shift_Flag );
  input [7:0] A;
  input [7:0] B;
  input [1:0] ALU_FUN;
  output [7:0] Shift_OUT;
  input CLK, RST, Shift_Enable;
  output Shift_Flag;
  wire   N24, N25, N26, N27, N28, N29, N30, N31, n4, n5, n6, n7, n8, n9, n10,
         n11, n12, n13, n14, n15, n16, n17, n18, n19, n20, n21, n1, n2, n3;

  DFFRQX2M Shift_Flag_reg ( .D(Shift_Enable), .CK(CLK), .RN(RST), .Q(
        Shift_Flag) );
  DFFRQX2M \Shift_OUT_reg[7]  ( .D(N31), .CK(CLK), .RN(RST), .Q(Shift_OUT[7])
         );
  DFFRQX2M \Shift_OUT_reg[6]  ( .D(N30), .CK(CLK), .RN(RST), .Q(Shift_OUT[6])
         );
  DFFRQX2M \Shift_OUT_reg[5]  ( .D(N29), .CK(CLK), .RN(RST), .Q(Shift_OUT[5])
         );
  DFFRQX2M \Shift_OUT_reg[4]  ( .D(N28), .CK(CLK), .RN(RST), .Q(Shift_OUT[4])
         );
  DFFRQX2M \Shift_OUT_reg[3]  ( .D(N27), .CK(CLK), .RN(RST), .Q(Shift_OUT[3])
         );
  DFFRQX2M \Shift_OUT_reg[2]  ( .D(N26), .CK(CLK), .RN(RST), .Q(Shift_OUT[2])
         );
  DFFRQX2M \Shift_OUT_reg[1]  ( .D(N25), .CK(CLK), .RN(RST), .Q(Shift_OUT[1])
         );
  DFFRQX2M \Shift_OUT_reg[0]  ( .D(N24), .CK(CLK), .RN(RST), .Q(Shift_OUT[0])
         );
  INVX2M U3 ( .A(Shift_Enable), .Y(n1) );
  NOR2X2M U4 ( .A(n2), .B(n3), .Y(n5) );
  AOI21X2M U5 ( .A0(n19), .A1(n20), .B0(n1), .Y(N25) );
  AOI22X1M U6 ( .A0(A[0]), .A1(n6), .B0(A[2]), .B1(n10), .Y(n19) );
  AOI22X1M U7 ( .A0(B[0]), .A1(n5), .B0(B[2]), .B1(n9), .Y(n20) );
  AOI21X2M U8 ( .A0(n17), .A1(n18), .B0(n1), .Y(N26) );
  AOI22X1M U9 ( .A0(A[1]), .A1(n6), .B0(A[3]), .B1(n10), .Y(n17) );
  AOI22X1M U10 ( .A0(B[1]), .A1(n5), .B0(B[3]), .B1(n9), .Y(n18) );
  AOI21X2M U11 ( .A0(n15), .A1(n16), .B0(n1), .Y(N27) );
  AOI22X1M U12 ( .A0(A[2]), .A1(n6), .B0(A[4]), .B1(n10), .Y(n15) );
  AOI22X1M U13 ( .A0(B[2]), .A1(n5), .B0(B[4]), .B1(n9), .Y(n16) );
  AOI21X2M U14 ( .A0(n13), .A1(n14), .B0(n1), .Y(N28) );
  AOI22X1M U15 ( .A0(A[3]), .A1(n6), .B0(n10), .B1(A[5]), .Y(n13) );
  AOI22X1M U16 ( .A0(B[3]), .A1(n5), .B0(n9), .B1(B[5]), .Y(n14) );
  AOI21X2M U17 ( .A0(n11), .A1(n12), .B0(n1), .Y(N29) );
  AOI22X1M U18 ( .A0(A[4]), .A1(n6), .B0(n10), .B1(A[6]), .Y(n11) );
  AOI22X1M U19 ( .A0(B[4]), .A1(n5), .B0(n9), .B1(B[6]), .Y(n12) );
  AOI21X2M U20 ( .A0(n7), .A1(n8), .B0(n1), .Y(N30) );
  AOI22X1M U21 ( .A0(A[5]), .A1(n6), .B0(A[7]), .B1(n10), .Y(n7) );
  AOI22X1M U22 ( .A0(B[5]), .A1(n5), .B0(B[7]), .B1(n9), .Y(n8) );
  NOR2X2M U23 ( .A(n4), .B(n1), .Y(N31) );
  AOI22X1M U24 ( .A0(B[6]), .A1(n5), .B0(A[6]), .B1(n6), .Y(n4) );
  NOR2X2M U25 ( .A(n21), .B(n1), .Y(N24) );
  AOI22X1M U26 ( .A0(B[1]), .A1(n9), .B0(A[1]), .B1(n10), .Y(n21) );
  NOR2X2M U27 ( .A(ALU_FUN[0]), .B(ALU_FUN[1]), .Y(n10) );
  NOR2X2M U28 ( .A(n2), .B(ALU_FUN[0]), .Y(n9) );
  NOR2X2M U29 ( .A(n3), .B(ALU_FUN[1]), .Y(n6) );
  INVX2M U30 ( .A(ALU_FUN[1]), .Y(n2) );
  INVX2M U31 ( .A(ALU_FUN[0]), .Y(n3) );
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


module ALU_00000008_00000008 ( A, B, ALU_FUN, CLK, RST, ALU_EN, ALU_OUT, 
        OUT_VALID );
  input [7:0] A;
  input [7:0] B;
  input [3:0] ALU_FUN;
  output [7:0] ALU_OUT;
  input CLK, RST, ALU_EN;
  output OUT_VALID;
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

  Decoder D1 ( .ALU_FUN(ALU_FUN[3:2]), .ALU_EN(ALU_EN), .Arith_Enable(
        Arith_Enable_internal), .Logic_Enable(Logic_Enable_internal), 
        .CMP_Enable(CMP_Enable_internal), .Shift_Enable(Shift_Enable_internal)
         );
  ARITHMATIC_UNIT_00000008_00000008 ARU1 ( .A(A), .B(B), .ALU_FUN(ALU_FUN[1:0]), .CLK(CLK), .RST(n1), .Arith_Enable(Arith_Enable_internal), .Arith_OUT(
        Arith_out_internal), .Arith_Flag(Arith_Flag_internal) );
  LOGIC_UNIT_00000008_00000008 LU1 ( .A(A), .B(B), .ALU_FUN(ALU_FUN[1:0]), 
        .CLK(CLK), .RST(n1), .Logic_Enable(Logic_Enable_internal), .Logic_OUT(
        Logic_out_internal), .Logic_Flag(Logic_Flag_internal) );
  CMP_UNIT_00000008_00000008 CMPU1 ( .A(A), .B(B), .ALU_FUN(ALU_FUN[1:0]), 
        .CLK(CLK), .RST(n1), .CMP_Enable(CMP_Enable_internal), .CMP_OUT({
        SYNOPSYS_UNCONNECTED__0, SYNOPSYS_UNCONNECTED__1, 
        SYNOPSYS_UNCONNECTED__2, SYNOPSYS_UNCONNECTED__3, 
        SYNOPSYS_UNCONNECTED__4, SYNOPSYS_UNCONNECTED__5, 
        CMP_out_internal[1:0]}), .CMP_Flag(CMP_Flag_internal) );
  SHIFT_UNIT_00000008_00000008 SHU1 ( .A(A), .B(B), .ALU_FUN(ALU_FUN[1:0]), 
        .CLK(CLK), .RST(n1), .Shift_Enable(Shift_Enable_internal), .Shift_OUT(
        Shift_out_internal), .Shift_Flag(Shift_Flag_internal) );
  ALU_MUX_00000008 ALU_OUT_MUX ( .In0(Arith_out_internal), .In1(
        Logic_out_internal), .In2({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        CMP_out_internal[1:0]}), .In3(Shift_out_internal), .Sel(ALU_FUN[3:2]), 
        .Out(ALU_OUT) );
  ALU_MUX_Output_data_width1 OUT_VALID_MUX ( .In0(Arith_Flag_internal), .In1(
        Logic_Flag_internal), .In2(CMP_Flag_internal), .In3(
        Shift_Flag_internal), .Sel(ALU_FUN[3:2]), .Out(OUT_VALID) );
  INVX2M U1 ( .A(n2), .Y(n1) );
  INVX2M U2 ( .A(RST), .Y(n2) );
endmodule


module Register_file_00000008_00000004 ( WrData, Address, WrEn, RdEn, CLK, RST, 
        RdData, RdData_valid, REG0, REG1, REG2, REG3 );
  input [7:0] WrData;
  input [3:0] Address;
  output [7:0] RdData;
  output [7:0] REG0;
  output [7:0] REG1;
  output [7:0] REG2;
  output [7:0] REG3;
  input WrEn, RdEn, CLK, RST;
  output RdData_valid;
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
         \Regfile[4][0] , N35, N36, N37, N38, N39, N40, N41, N42, n14, n15,
         n16, n17, n18, n19, n20, n21, n22, n23, n24, n25, n26, n27, n28, n29,
         n30, n31, n32, n33, n34, n35, n36, n37, n38, n39, n40, n41, n42, n43,
         n44, n45, n46, n47, n48, n49, n50, n51, n52, n53, n54, n55, n56, n57,
         n58, n59, n60, n61, n62, n63, n64, n65, n66, n67, n68, n69, n70, n71,
         n72, n73, n74, n75, n76, n77, n78, n79, n80, n81, n82, n83, n84, n85,
         n86, n87, n88, n89, n90, n91, n92, n93, n94, n95, n96, n97, n98, n99,
         n100, n101, n102, n103, n104, n105, n106, n107, n108, n109, n110,
         n111, n112, n113, n114, n115, n116, n117, n118, n119, n120, n121,
         n122, n123, n124, n125, n126, n127, n128, n129, n130, n131, n132,
         n133, n134, n135, n136, n137, n138, n139, n140, n141, n142, n143,
         n144, n145, n146, n147, n148, n149, n150, n151, n152, n153, n154,
         n155, n156, n157, n158, n159, n160, n161, n162, n163, n164, n165,
         n166, n167, n168, n169, n170, n171, n172, n173, n174, n175, n176,
         n177, n1, n2, n3, n4, n5, n6, n7, n8, n9, n10, n11, n12, n13, n178,
         n179, n180, n181, n182, n183, n184, n185, n186, n187, n188, n189,
         n190, n191, n192, n193, n194, n195, n196, n197, n198, n199, n200,
         n201, n202, n203, n204, n205, n206, n207, n208, n209, n210, n211,
         n212, n213, n214, n215, n216, n217, n218, n219, n220, n221, n222,
         n223, n224, n225, n226, n227, n228;
  assign N11 = Address[0];
  assign N12 = Address[1];
  assign N13 = Address[2];
  assign N14 = Address[3];

  DFFRQX2M \RdData_reg[7]  ( .D(n177), .CK(CLK), .RN(n203), .Q(RdData[7]) );
  DFFRQX2M \RdData_reg[6]  ( .D(n176), .CK(CLK), .RN(n212), .Q(RdData[6]) );
  DFFRQX2M \RdData_reg[5]  ( .D(n175), .CK(CLK), .RN(n212), .Q(RdData[5]) );
  DFFRQX2M \RdData_reg[4]  ( .D(n174), .CK(CLK), .RN(n211), .Q(RdData[4]) );
  DFFRQX2M \RdData_reg[3]  ( .D(n173), .CK(CLK), .RN(n211), .Q(RdData[3]) );
  DFFRQX2M \RdData_reg[2]  ( .D(n172), .CK(CLK), .RN(n211), .Q(RdData[2]) );
  DFFRQX2M \RdData_reg[1]  ( .D(n171), .CK(CLK), .RN(n211), .Q(RdData[1]) );
  DFFRQX2M \RdData_reg[0]  ( .D(n170), .CK(CLK), .RN(n211), .Q(RdData[0]) );
  DFFRQX2M \Regfile_reg[13][7]  ( .D(n152), .CK(CLK), .RN(n210), .Q(
        \Regfile[13][7] ) );
  DFFRQX2M \Regfile_reg[13][6]  ( .D(n151), .CK(CLK), .RN(n210), .Q(
        \Regfile[13][6] ) );
  DFFRQX2M \Regfile_reg[13][5]  ( .D(n150), .CK(CLK), .RN(n210), .Q(
        \Regfile[13][5] ) );
  DFFRQX2M \Regfile_reg[13][4]  ( .D(n149), .CK(CLK), .RN(n210), .Q(
        \Regfile[13][4] ) );
  DFFRQX2M \Regfile_reg[13][3]  ( .D(n148), .CK(CLK), .RN(n210), .Q(
        \Regfile[13][3] ) );
  DFFRQX2M \Regfile_reg[9][7]  ( .D(n120), .CK(CLK), .RN(n208), .Q(
        \Regfile[9][7] ) );
  DFFRQX2M \Regfile_reg[9][6]  ( .D(n119), .CK(CLK), .RN(n208), .Q(
        \Regfile[9][6] ) );
  DFFRQX2M \Regfile_reg[9][5]  ( .D(n118), .CK(CLK), .RN(n208), .Q(
        \Regfile[9][5] ) );
  DFFRQX2M \Regfile_reg[9][4]  ( .D(n117), .CK(CLK), .RN(n208), .Q(
        \Regfile[9][4] ) );
  DFFRQX2M \Regfile_reg[9][3]  ( .D(n116), .CK(CLK), .RN(n208), .Q(
        \Regfile[9][3] ) );
  DFFRQX2M \Regfile_reg[9][2]  ( .D(n115), .CK(CLK), .RN(n208), .Q(
        \Regfile[9][2] ) );
  DFFRQX2M \Regfile_reg[9][1]  ( .D(n114), .CK(CLK), .RN(n207), .Q(
        \Regfile[9][1] ) );
  DFFRQX2M \Regfile_reg[9][0]  ( .D(n113), .CK(CLK), .RN(n207), .Q(
        \Regfile[9][0] ) );
  DFFRQX2M \Regfile_reg[5][7]  ( .D(n88), .CK(CLK), .RN(n206), .Q(
        \Regfile[5][7] ) );
  DFFRQX2M \Regfile_reg[5][6]  ( .D(n87), .CK(CLK), .RN(n206), .Q(
        \Regfile[5][6] ) );
  DFFRQX2M \Regfile_reg[5][5]  ( .D(n86), .CK(CLK), .RN(n206), .Q(
        \Regfile[5][5] ) );
  DFFRQX2M \Regfile_reg[5][4]  ( .D(n85), .CK(CLK), .RN(n205), .Q(
        \Regfile[5][4] ) );
  DFFRQX2M \Regfile_reg[5][3]  ( .D(n84), .CK(CLK), .RN(n205), .Q(
        \Regfile[5][3] ) );
  DFFRQX2M \Regfile_reg[5][2]  ( .D(n83), .CK(CLK), .RN(n205), .Q(
        \Regfile[5][2] ) );
  DFFRQX2M \Regfile_reg[5][1]  ( .D(n82), .CK(CLK), .RN(n205), .Q(
        \Regfile[5][1] ) );
  DFFRQX2M \Regfile_reg[5][0]  ( .D(n81), .CK(CLK), .RN(n205), .Q(
        \Regfile[5][0] ) );
  DFFRQX2M \Regfile_reg[15][7]  ( .D(n168), .CK(CLK), .RN(n211), .Q(
        \Regfile[15][7] ) );
  DFFRQX2M \Regfile_reg[15][6]  ( .D(n167), .CK(CLK), .RN(n211), .Q(
        \Regfile[15][6] ) );
  DFFRQX2M \Regfile_reg[15][5]  ( .D(n166), .CK(CLK), .RN(n211), .Q(
        \Regfile[15][5] ) );
  DFFRQX2M \Regfile_reg[15][4]  ( .D(n165), .CK(CLK), .RN(n211), .Q(
        \Regfile[15][4] ) );
  DFFRQX2M \Regfile_reg[15][3]  ( .D(n164), .CK(CLK), .RN(n211), .Q(
        \Regfile[15][3] ) );
  DFFRQX2M \Regfile_reg[11][7]  ( .D(n136), .CK(CLK), .RN(n209), .Q(
        \Regfile[11][7] ) );
  DFFRQX2M \Regfile_reg[11][6]  ( .D(n135), .CK(CLK), .RN(n209), .Q(
        \Regfile[11][6] ) );
  DFFRQX2M \Regfile_reg[11][5]  ( .D(n134), .CK(CLK), .RN(n209), .Q(
        \Regfile[11][5] ) );
  DFFRQX2M \Regfile_reg[11][4]  ( .D(n133), .CK(CLK), .RN(n209), .Q(
        \Regfile[11][4] ) );
  DFFRQX2M \Regfile_reg[11][3]  ( .D(n132), .CK(CLK), .RN(n209), .Q(
        \Regfile[11][3] ) );
  DFFRQX2M \Regfile_reg[11][2]  ( .D(n131), .CK(CLK), .RN(n209), .Q(
        \Regfile[11][2] ) );
  DFFRQX2M \Regfile_reg[11][1]  ( .D(n130), .CK(CLK), .RN(n209), .Q(
        \Regfile[11][1] ) );
  DFFRQX2M \Regfile_reg[11][0]  ( .D(n129), .CK(CLK), .RN(n208), .Q(
        \Regfile[11][0] ) );
  DFFRQX2M \Regfile_reg[7][7]  ( .D(n104), .CK(CLK), .RN(n207), .Q(
        \Regfile[7][7] ) );
  DFFRQX2M \Regfile_reg[7][6]  ( .D(n103), .CK(CLK), .RN(n207), .Q(
        \Regfile[7][6] ) );
  DFFRQX2M \Regfile_reg[7][5]  ( .D(n102), .CK(CLK), .RN(n207), .Q(
        \Regfile[7][5] ) );
  DFFRQX2M \Regfile_reg[7][4]  ( .D(n101), .CK(CLK), .RN(n207), .Q(
        \Regfile[7][4] ) );
  DFFRQX2M \Regfile_reg[7][3]  ( .D(n100), .CK(CLK), .RN(n206), .Q(
        \Regfile[7][3] ) );
  DFFRQX2M \Regfile_reg[7][2]  ( .D(n99), .CK(CLK), .RN(n206), .Q(
        \Regfile[7][2] ) );
  DFFRQX2M \Regfile_reg[7][1]  ( .D(n98), .CK(CLK), .RN(n206), .Q(
        \Regfile[7][1] ) );
  DFFRQX2M \Regfile_reg[7][0]  ( .D(n97), .CK(CLK), .RN(n206), .Q(
        \Regfile[7][0] ) );
  DFFRQX2M \Regfile_reg[14][7]  ( .D(n160), .CK(CLK), .RN(n211), .Q(
        \Regfile[14][7] ) );
  DFFRQX2M \Regfile_reg[14][6]  ( .D(n159), .CK(CLK), .RN(n210), .Q(
        \Regfile[14][6] ) );
  DFFRQX2M \Regfile_reg[14][5]  ( .D(n158), .CK(CLK), .RN(n210), .Q(
        \Regfile[14][5] ) );
  DFFRQX2M \Regfile_reg[14][4]  ( .D(n157), .CK(CLK), .RN(n210), .Q(
        \Regfile[14][4] ) );
  DFFRQX2M \Regfile_reg[14][3]  ( .D(n156), .CK(CLK), .RN(n210), .Q(
        \Regfile[14][3] ) );
  DFFRQX2M \Regfile_reg[10][7]  ( .D(n128), .CK(CLK), .RN(n208), .Q(
        \Regfile[10][7] ) );
  DFFRQX2M \Regfile_reg[10][6]  ( .D(n127), .CK(CLK), .RN(n208), .Q(
        \Regfile[10][6] ) );
  DFFRQX2M \Regfile_reg[10][5]  ( .D(n126), .CK(CLK), .RN(n208), .Q(
        \Regfile[10][5] ) );
  DFFRQX2M \Regfile_reg[10][4]  ( .D(n125), .CK(CLK), .RN(n208), .Q(
        \Regfile[10][4] ) );
  DFFRQX2M \Regfile_reg[10][3]  ( .D(n124), .CK(CLK), .RN(n208), .Q(
        \Regfile[10][3] ) );
  DFFRQX2M \Regfile_reg[10][2]  ( .D(n123), .CK(CLK), .RN(n208), .Q(
        \Regfile[10][2] ) );
  DFFRQX2M \Regfile_reg[10][1]  ( .D(n122), .CK(CLK), .RN(n208), .Q(
        \Regfile[10][1] ) );
  DFFRQX2M \Regfile_reg[10][0]  ( .D(n121), .CK(CLK), .RN(n208), .Q(
        \Regfile[10][0] ) );
  DFFRQX2M \Regfile_reg[6][7]  ( .D(n96), .CK(CLK), .RN(n206), .Q(
        \Regfile[6][7] ) );
  DFFRQX2M \Regfile_reg[6][6]  ( .D(n95), .CK(CLK), .RN(n206), .Q(
        \Regfile[6][6] ) );
  DFFRQX2M \Regfile_reg[6][5]  ( .D(n94), .CK(CLK), .RN(n206), .Q(
        \Regfile[6][5] ) );
  DFFRQX2M \Regfile_reg[6][4]  ( .D(n93), .CK(CLK), .RN(n206), .Q(
        \Regfile[6][4] ) );
  DFFRQX2M \Regfile_reg[6][3]  ( .D(n92), .CK(CLK), .RN(n206), .Q(
        \Regfile[6][3] ) );
  DFFRQX2M \Regfile_reg[6][2]  ( .D(n91), .CK(CLK), .RN(n206), .Q(
        \Regfile[6][2] ) );
  DFFRQX2M \Regfile_reg[6][1]  ( .D(n90), .CK(CLK), .RN(n206), .Q(
        \Regfile[6][1] ) );
  DFFRQX2M \Regfile_reg[6][0]  ( .D(n89), .CK(CLK), .RN(n206), .Q(
        \Regfile[6][0] ) );
  DFFRQX2M \Regfile_reg[12][7]  ( .D(n144), .CK(CLK), .RN(n209), .Q(
        \Regfile[12][7] ) );
  DFFRQX2M \Regfile_reg[12][6]  ( .D(n143), .CK(CLK), .RN(n209), .Q(
        \Regfile[12][6] ) );
  DFFRQX2M \Regfile_reg[12][5]  ( .D(n142), .CK(CLK), .RN(n209), .Q(
        \Regfile[12][5] ) );
  DFFRQX2M \Regfile_reg[12][4]  ( .D(n141), .CK(CLK), .RN(n209), .Q(
        \Regfile[12][4] ) );
  DFFRQX2M \Regfile_reg[12][3]  ( .D(n140), .CK(CLK), .RN(n209), .Q(
        \Regfile[12][3] ) );
  DFFRQX2M \Regfile_reg[12][2]  ( .D(n139), .CK(CLK), .RN(n209), .Q(
        \Regfile[12][2] ) );
  DFFRQX2M \Regfile_reg[12][1]  ( .D(n138), .CK(CLK), .RN(n209), .Q(
        \Regfile[12][1] ) );
  DFFRQX2M \Regfile_reg[12][0]  ( .D(n137), .CK(CLK), .RN(n209), .Q(
        \Regfile[12][0] ) );
  DFFRQX2M \Regfile_reg[8][7]  ( .D(n112), .CK(CLK), .RN(n207), .Q(
        \Regfile[8][7] ) );
  DFFRQX2M \Regfile_reg[8][6]  ( .D(n111), .CK(CLK), .RN(n207), .Q(
        \Regfile[8][6] ) );
  DFFRQX2M \Regfile_reg[8][5]  ( .D(n110), .CK(CLK), .RN(n207), .Q(
        \Regfile[8][5] ) );
  DFFRQX2M \Regfile_reg[8][4]  ( .D(n109), .CK(CLK), .RN(n207), .Q(
        \Regfile[8][4] ) );
  DFFRQX2M \Regfile_reg[8][3]  ( .D(n108), .CK(CLK), .RN(n207), .Q(
        \Regfile[8][3] ) );
  DFFRQX2M \Regfile_reg[8][2]  ( .D(n107), .CK(CLK), .RN(n207), .Q(
        \Regfile[8][2] ) );
  DFFRQX2M \Regfile_reg[8][1]  ( .D(n106), .CK(CLK), .RN(n207), .Q(
        \Regfile[8][1] ) );
  DFFRQX2M \Regfile_reg[8][0]  ( .D(n105), .CK(CLK), .RN(n207), .Q(
        \Regfile[8][0] ) );
  DFFRQX2M \Regfile_reg[4][7]  ( .D(n80), .CK(CLK), .RN(n205), .Q(
        \Regfile[4][7] ) );
  DFFRQX2M \Regfile_reg[4][6]  ( .D(n79), .CK(CLK), .RN(n205), .Q(
        \Regfile[4][6] ) );
  DFFRQX2M \Regfile_reg[4][5]  ( .D(n78), .CK(CLK), .RN(n205), .Q(
        \Regfile[4][5] ) );
  DFFRQX2M \Regfile_reg[4][4]  ( .D(n77), .CK(CLK), .RN(n205), .Q(
        \Regfile[4][4] ) );
  DFFRQX2M \Regfile_reg[4][3]  ( .D(n76), .CK(CLK), .RN(n205), .Q(
        \Regfile[4][3] ) );
  DFFRQX2M \Regfile_reg[4][2]  ( .D(n75), .CK(CLK), .RN(n205), .Q(
        \Regfile[4][2] ) );
  DFFRQX2M \Regfile_reg[4][1]  ( .D(n74), .CK(CLK), .RN(n205), .Q(
        \Regfile[4][1] ) );
  DFFRQX2M \Regfile_reg[4][0]  ( .D(n73), .CK(CLK), .RN(n205), .Q(
        \Regfile[4][0] ) );
  DFFRQX2M \Regfile_reg[3][0]  ( .D(n65), .CK(CLK), .RN(n204), .Q(REG3[0]) );
  DFFRQX2M \Regfile_reg[2][1]  ( .D(n58), .CK(CLK), .RN(n204), .Q(REG2[1]) );
  DFFRQX2M \Regfile_reg[3][2]  ( .D(n67), .CK(CLK), .RN(n204), .Q(REG3[2]) );
  DFFRQX2M \Regfile_reg[3][3]  ( .D(n68), .CK(CLK), .RN(n204), .Q(REG3[3]) );
  DFFRQX2M \Regfile_reg[3][4]  ( .D(n69), .CK(CLK), .RN(n204), .Q(REG3[4]) );
  DFFRQX2M \Regfile_reg[3][7]  ( .D(n72), .CK(CLK), .RN(n205), .Q(REG3[7]) );
  DFFRQX2M \Regfile_reg[3][6]  ( .D(n71), .CK(CLK), .RN(n205), .Q(REG3[6]) );
  DFFSQX2M \Regfile_reg[3][5]  ( .D(n70), .CK(CLK), .SN(n203), .Q(REG3[5]) );
  DFFSQX2M \Regfile_reg[2][0]  ( .D(n57), .CK(CLK), .SN(n203), .Q(REG2[0]) );
  DFFRQX2M \Regfile_reg[3][1]  ( .D(n66), .CK(CLK), .RN(n204), .Q(REG3[1]) );
  DFFSQX2M \Regfile_reg[2][7]  ( .D(n64), .CK(CLK), .SN(n203), .Q(REG2[7]) );
  DFFRQX2M \Regfile_reg[2][5]  ( .D(n62), .CK(CLK), .RN(n204), .Q(REG2[5]) );
  DFFRQX2M \Regfile_reg[2][6]  ( .D(n63), .CK(CLK), .RN(n204), .Q(REG2[6]) );
  DFFRQX2M \Regfile_reg[2][3]  ( .D(n60), .CK(CLK), .RN(n204), .Q(REG2[3]) );
  DFFRQX2M \Regfile_reg[2][4]  ( .D(n61), .CK(CLK), .RN(n204), .Q(REG2[4]) );
  DFFRQX2M \Regfile_reg[2][2]  ( .D(n59), .CK(CLK), .RN(n204), .Q(REG2[2]) );
  DFFRQX2M \Regfile_reg[1][1]  ( .D(n50), .CK(CLK), .RN(n203), .Q(REG1[1]) );
  DFFRQX2M \Regfile_reg[1][2]  ( .D(n51), .CK(CLK), .RN(n203), .Q(REG1[2]) );
  DFFRQX2M \Regfile_reg[1][7]  ( .D(n56), .CK(CLK), .RN(n204), .Q(REG1[7]) );
  DFFRQX2M \Regfile_reg[1][5]  ( .D(n54), .CK(CLK), .RN(n204), .Q(REG1[5]) );
  DFFRQX2M \Regfile_reg[1][4]  ( .D(n53), .CK(CLK), .RN(n203), .Q(REG1[4]) );
  DFFRQX2M \Regfile_reg[1][3]  ( .D(n52), .CK(CLK), .RN(n204), .Q(REG1[3]) );
  DFFRQX2M \Regfile_reg[1][6]  ( .D(n55), .CK(CLK), .RN(n204), .Q(REG1[6]) );
  DFFRQX2M \Regfile_reg[1][0]  ( .D(n49), .CK(CLK), .RN(n203), .Q(REG1[0]) );
  DFFRQX2M \Regfile_reg[0][0]  ( .D(n41), .CK(CLK), .RN(n207), .Q(REG0[0]) );
  DFFRQX2M \Regfile_reg[0][1]  ( .D(n42), .CK(CLK), .RN(n203), .Q(REG0[1]) );
  DFFRQX2M \Regfile_reg[0][2]  ( .D(n43), .CK(CLK), .RN(n203), .Q(REG0[2]) );
  DFFRQX2M \Regfile_reg[0][3]  ( .D(n44), .CK(CLK), .RN(n203), .Q(REG0[3]) );
  DFFRQX2M \Regfile_reg[0][4]  ( .D(n45), .CK(CLK), .RN(n203), .Q(REG0[4]) );
  DFFRQX2M \Regfile_reg[0][5]  ( .D(n46), .CK(CLK), .RN(n203), .Q(REG0[5]) );
  DFFRQX2M \Regfile_reg[0][7]  ( .D(n48), .CK(CLK), .RN(n203), .Q(REG0[7]) );
  DFFRQX2M \Regfile_reg[0][6]  ( .D(n47), .CK(CLK), .RN(n203), .Q(REG0[6]) );
  DFFRQX1M RdData_valid_reg ( .D(n169), .CK(CLK), .RN(n211), .Q(RdData_valid)
         );
  DFFRQX1M \Regfile_reg[15][2]  ( .D(n163), .CK(CLK), .RN(n211), .Q(
        \Regfile[15][2] ) );
  DFFRQX1M \Regfile_reg[15][1]  ( .D(n162), .CK(CLK), .RN(n211), .Q(
        \Regfile[15][1] ) );
  DFFRQX1M \Regfile_reg[15][0]  ( .D(n161), .CK(CLK), .RN(n211), .Q(
        \Regfile[15][0] ) );
  DFFRQX1M \Regfile_reg[14][2]  ( .D(n155), .CK(CLK), .RN(n210), .Q(
        \Regfile[14][2] ) );
  DFFRQX1M \Regfile_reg[14][1]  ( .D(n154), .CK(CLK), .RN(n210), .Q(
        \Regfile[14][1] ) );
  DFFRQX1M \Regfile_reg[14][0]  ( .D(n153), .CK(CLK), .RN(n210), .Q(
        \Regfile[14][0] ) );
  DFFRQX1M \Regfile_reg[13][2]  ( .D(n147), .CK(CLK), .RN(n210), .Q(
        \Regfile[13][2] ) );
  DFFRQX1M \Regfile_reg[13][1]  ( .D(n146), .CK(CLK), .RN(n210), .Q(
        \Regfile[13][1] ) );
  DFFRQX1M \Regfile_reg[13][0]  ( .D(n145), .CK(CLK), .RN(n210), .Q(
        \Regfile[13][0] ) );
  NOR2X2M U3 ( .A(n226), .B(N12), .Y(n19) );
  NOR2X2M U4 ( .A(n226), .B(n202), .Y(n23) );
  NOR2X2M U5 ( .A(N12), .B(N13), .Y(n27) );
  NOR2X2M U6 ( .A(n202), .B(N13), .Y(n17) );
  INVX2M U7 ( .A(n201), .Y(n199) );
  INVX2M U8 ( .A(n197), .Y(n198) );
  BUFX2M U9 ( .A(n202), .Y(n197) );
  NAND2X2M U10 ( .A(n19), .B(n20), .Y(n18) );
  NAND2X2M U11 ( .A(n19), .B(n16), .Y(n21) );
  NAND2X2M U12 ( .A(n23), .B(n20), .Y(n22) );
  NAND2X2M U13 ( .A(n23), .B(n16), .Y(n24) );
  NAND2X2M U14 ( .A(n28), .B(n19), .Y(n33) );
  NAND2X2M U15 ( .A(n30), .B(n19), .Y(n34) );
  NAND2X2M U16 ( .A(n28), .B(n23), .Y(n35) );
  NAND2X2M U17 ( .A(n30), .B(n23), .Y(n37) );
  BUFX2M U18 ( .A(n217), .Y(n203) );
  BUFX2M U19 ( .A(n217), .Y(n204) );
  BUFX2M U20 ( .A(n216), .Y(n205) );
  BUFX2M U21 ( .A(n216), .Y(n206) );
  BUFX2M U22 ( .A(n215), .Y(n207) );
  BUFX2M U23 ( .A(n215), .Y(n208) );
  BUFX2M U24 ( .A(n214), .Y(n209) );
  BUFX2M U25 ( .A(n214), .Y(n210) );
  BUFX2M U26 ( .A(n213), .Y(n211) );
  BUFX2M U27 ( .A(n213), .Y(n212) );
  INVX2M U28 ( .A(n201), .Y(n200) );
  NOR2BX2M U29 ( .AN(n40), .B(n200), .Y(n20) );
  NOR2BX2M U30 ( .AN(n40), .B(n201), .Y(n16) );
  NOR2BX2M U31 ( .AN(n36), .B(n200), .Y(n28) );
  NOR2BX2M U32 ( .AN(n36), .B(n201), .Y(n30) );
  NAND2X2M U33 ( .A(n30), .B(n27), .Y(n29) );
  NAND2X2M U34 ( .A(n28), .B(n17), .Y(n31) );
  NAND2X2M U35 ( .A(n30), .B(n17), .Y(n32) );
  NAND2X2M U36 ( .A(n27), .B(n28), .Y(n26) );
  NAND2X2M U37 ( .A(n27), .B(n20), .Y(n38) );
  NAND2X2M U38 ( .A(n27), .B(n16), .Y(n39) );
  NAND2X2M U39 ( .A(n16), .B(n17), .Y(n15) );
  NAND2X2M U40 ( .A(n17), .B(n20), .Y(n14) );
  INVX2M U41 ( .A(n25), .Y(n227) );
  BUFX2M U42 ( .A(RST), .Y(n216) );
  BUFX2M U43 ( .A(RST), .Y(n215) );
  BUFX2M U44 ( .A(RST), .Y(n214) );
  BUFX2M U45 ( .A(RST), .Y(n213) );
  BUFX2M U46 ( .A(RST), .Y(n217) );
  INVX2M U47 ( .A(WrData[0]), .Y(n225) );
  INVX2M U48 ( .A(WrData[1]), .Y(n224) );
  INVX2M U49 ( .A(WrData[2]), .Y(n223) );
  INVX2M U50 ( .A(WrData[3]), .Y(n222) );
  INVX2M U51 ( .A(WrData[4]), .Y(n221) );
  INVX2M U52 ( .A(WrData[5]), .Y(n220) );
  INVX2M U53 ( .A(WrData[6]), .Y(n219) );
  INVX2M U54 ( .A(WrData[7]), .Y(n218) );
  OAI2BB2X1M U55 ( .B0(n15), .B1(n225), .A0N(\Regfile[11][0] ), .A1N(n15), .Y(
        n129) );
  OAI2BB2X1M U56 ( .B0(n15), .B1(n224), .A0N(\Regfile[11][1] ), .A1N(n15), .Y(
        n130) );
  OAI2BB2X1M U57 ( .B0(n15), .B1(n223), .A0N(\Regfile[11][2] ), .A1N(n15), .Y(
        n131) );
  OAI2BB2X1M U58 ( .B0(n14), .B1(n225), .A0N(\Regfile[10][0] ), .A1N(n14), .Y(
        n121) );
  OAI2BB2X1M U59 ( .B0(n14), .B1(n224), .A0N(\Regfile[10][1] ), .A1N(n14), .Y(
        n122) );
  OAI2BB2X1M U60 ( .B0(n14), .B1(n223), .A0N(\Regfile[10][2] ), .A1N(n14), .Y(
        n123) );
  OAI2BB2X1M U61 ( .B0(n14), .B1(n222), .A0N(\Regfile[10][3] ), .A1N(n14), .Y(
        n124) );
  OAI2BB2X1M U62 ( .B0(n14), .B1(n221), .A0N(\Regfile[10][4] ), .A1N(n14), .Y(
        n125) );
  OAI2BB2X1M U63 ( .B0(n14), .B1(n220), .A0N(\Regfile[10][5] ), .A1N(n14), .Y(
        n126) );
  OAI2BB2X1M U64 ( .B0(n14), .B1(n219), .A0N(\Regfile[10][6] ), .A1N(n14), .Y(
        n127) );
  OAI2BB2X1M U65 ( .B0(n14), .B1(n218), .A0N(\Regfile[10][7] ), .A1N(n14), .Y(
        n128) );
  OAI2BB2X1M U66 ( .B0(n224), .B1(n31), .A0N(REG2[1]), .A1N(n31), .Y(n58) );
  OAI2BB2X1M U67 ( .B0(n223), .B1(n31), .A0N(REG2[2]), .A1N(n31), .Y(n59) );
  OAI2BB2X1M U68 ( .B0(n222), .B1(n31), .A0N(REG2[3]), .A1N(n31), .Y(n60) );
  OAI2BB2X1M U69 ( .B0(n221), .B1(n31), .A0N(REG2[4]), .A1N(n31), .Y(n61) );
  OAI2BB2X1M U70 ( .B0(n220), .B1(n31), .A0N(REG2[5]), .A1N(n31), .Y(n62) );
  OAI2BB2X1M U71 ( .B0(n219), .B1(n31), .A0N(REG2[6]), .A1N(n31), .Y(n63) );
  OAI2BB2X1M U72 ( .B0(n225), .B1(n33), .A0N(\Regfile[4][0] ), .A1N(n33), .Y(
        n73) );
  OAI2BB2X1M U73 ( .B0(n224), .B1(n33), .A0N(\Regfile[4][1] ), .A1N(n33), .Y(
        n74) );
  OAI2BB2X1M U74 ( .B0(n223), .B1(n33), .A0N(\Regfile[4][2] ), .A1N(n33), .Y(
        n75) );
  OAI2BB2X1M U75 ( .B0(n222), .B1(n33), .A0N(\Regfile[4][3] ), .A1N(n33), .Y(
        n76) );
  OAI2BB2X1M U76 ( .B0(n221), .B1(n33), .A0N(\Regfile[4][4] ), .A1N(n33), .Y(
        n77) );
  OAI2BB2X1M U77 ( .B0(n220), .B1(n33), .A0N(\Regfile[4][5] ), .A1N(n33), .Y(
        n78) );
  OAI2BB2X1M U78 ( .B0(n219), .B1(n33), .A0N(\Regfile[4][6] ), .A1N(n33), .Y(
        n79) );
  OAI2BB2X1M U79 ( .B0(n218), .B1(n33), .A0N(\Regfile[4][7] ), .A1N(n33), .Y(
        n80) );
  OAI2BB2X1M U80 ( .B0(n225), .B1(n35), .A0N(\Regfile[6][0] ), .A1N(n35), .Y(
        n89) );
  OAI2BB2X1M U81 ( .B0(n224), .B1(n35), .A0N(\Regfile[6][1] ), .A1N(n35), .Y(
        n90) );
  OAI2BB2X1M U82 ( .B0(n223), .B1(n35), .A0N(\Regfile[6][2] ), .A1N(n35), .Y(
        n91) );
  OAI2BB2X1M U83 ( .B0(n222), .B1(n35), .A0N(\Regfile[6][3] ), .A1N(n35), .Y(
        n92) );
  OAI2BB2X1M U84 ( .B0(n221), .B1(n35), .A0N(\Regfile[6][4] ), .A1N(n35), .Y(
        n93) );
  OAI2BB2X1M U85 ( .B0(n220), .B1(n35), .A0N(\Regfile[6][5] ), .A1N(n35), .Y(
        n94) );
  OAI2BB2X1M U86 ( .B0(n219), .B1(n35), .A0N(\Regfile[6][6] ), .A1N(n35), .Y(
        n95) );
  OAI2BB2X1M U87 ( .B0(n218), .B1(n35), .A0N(\Regfile[6][7] ), .A1N(n35), .Y(
        n96) );
  OAI2BB2X1M U88 ( .B0(n225), .B1(n29), .A0N(REG1[0]), .A1N(n29), .Y(n49) );
  OAI2BB2X1M U89 ( .B0(n224), .B1(n29), .A0N(REG1[1]), .A1N(n29), .Y(n50) );
  OAI2BB2X1M U90 ( .B0(n223), .B1(n29), .A0N(REG1[2]), .A1N(n29), .Y(n51) );
  OAI2BB2X1M U91 ( .B0(n222), .B1(n29), .A0N(REG1[3]), .A1N(n29), .Y(n52) );
  OAI2BB2X1M U92 ( .B0(n221), .B1(n29), .A0N(REG1[4]), .A1N(n29), .Y(n53) );
  OAI2BB2X1M U93 ( .B0(n220), .B1(n29), .A0N(REG1[5]), .A1N(n29), .Y(n54) );
  OAI2BB2X1M U94 ( .B0(n219), .B1(n29), .A0N(REG1[6]), .A1N(n29), .Y(n55) );
  OAI2BB2X1M U95 ( .B0(n218), .B1(n29), .A0N(REG1[7]), .A1N(n29), .Y(n56) );
  OAI2BB2X1M U96 ( .B0(n225), .B1(n32), .A0N(REG3[0]), .A1N(n32), .Y(n65) );
  OAI2BB2X1M U97 ( .B0(n224), .B1(n32), .A0N(REG3[1]), .A1N(n32), .Y(n66) );
  OAI2BB2X1M U98 ( .B0(n223), .B1(n32), .A0N(REG3[2]), .A1N(n32), .Y(n67) );
  OAI2BB2X1M U99 ( .B0(n222), .B1(n32), .A0N(REG3[3]), .A1N(n32), .Y(n68) );
  OAI2BB2X1M U100 ( .B0(n221), .B1(n32), .A0N(REG3[4]), .A1N(n32), .Y(n69) );
  OAI2BB2X1M U101 ( .B0(n219), .B1(n32), .A0N(REG3[6]), .A1N(n32), .Y(n71) );
  OAI2BB2X1M U102 ( .B0(n218), .B1(n32), .A0N(REG3[7]), .A1N(n32), .Y(n72) );
  OAI2BB2X1M U103 ( .B0(n225), .B1(n34), .A0N(\Regfile[5][0] ), .A1N(n34), .Y(
        n81) );
  OAI2BB2X1M U104 ( .B0(n224), .B1(n34), .A0N(\Regfile[5][1] ), .A1N(n34), .Y(
        n82) );
  OAI2BB2X1M U105 ( .B0(n223), .B1(n34), .A0N(\Regfile[5][2] ), .A1N(n34), .Y(
        n83) );
  OAI2BB2X1M U106 ( .B0(n222), .B1(n34), .A0N(\Regfile[5][3] ), .A1N(n34), .Y(
        n84) );
  OAI2BB2X1M U107 ( .B0(n221), .B1(n34), .A0N(\Regfile[5][4] ), .A1N(n34), .Y(
        n85) );
  OAI2BB2X1M U108 ( .B0(n220), .B1(n34), .A0N(\Regfile[5][5] ), .A1N(n34), .Y(
        n86) );
  OAI2BB2X1M U109 ( .B0(n219), .B1(n34), .A0N(\Regfile[5][6] ), .A1N(n34), .Y(
        n87) );
  OAI2BB2X1M U110 ( .B0(n218), .B1(n34), .A0N(\Regfile[5][7] ), .A1N(n34), .Y(
        n88) );
  OAI2BB2X1M U111 ( .B0(n225), .B1(n37), .A0N(\Regfile[7][0] ), .A1N(n37), .Y(
        n97) );
  OAI2BB2X1M U112 ( .B0(n224), .B1(n37), .A0N(\Regfile[7][1] ), .A1N(n37), .Y(
        n98) );
  OAI2BB2X1M U113 ( .B0(n223), .B1(n37), .A0N(\Regfile[7][2] ), .A1N(n37), .Y(
        n99) );
  OAI2BB2X1M U114 ( .B0(n222), .B1(n37), .A0N(\Regfile[7][3] ), .A1N(n37), .Y(
        n100) );
  OAI2BB2X1M U115 ( .B0(n221), .B1(n37), .A0N(\Regfile[7][4] ), .A1N(n37), .Y(
        n101) );
  OAI2BB2X1M U116 ( .B0(n220), .B1(n37), .A0N(\Regfile[7][5] ), .A1N(n37), .Y(
        n102) );
  OAI2BB2X1M U117 ( .B0(n219), .B1(n37), .A0N(\Regfile[7][6] ), .A1N(n37), .Y(
        n103) );
  OAI2BB2X1M U118 ( .B0(n218), .B1(n37), .A0N(\Regfile[7][7] ), .A1N(n37), .Y(
        n104) );
  OAI2BB2X1M U119 ( .B0(n222), .B1(n15), .A0N(\Regfile[11][3] ), .A1N(n15), 
        .Y(n132) );
  OAI2BB2X1M U120 ( .B0(n221), .B1(n15), .A0N(\Regfile[11][4] ), .A1N(n15), 
        .Y(n133) );
  OAI2BB2X1M U121 ( .B0(n220), .B1(n15), .A0N(\Regfile[11][5] ), .A1N(n15), 
        .Y(n134) );
  OAI2BB2X1M U122 ( .B0(n219), .B1(n15), .A0N(\Regfile[11][6] ), .A1N(n15), 
        .Y(n135) );
  OAI2BB2X1M U123 ( .B0(n218), .B1(n15), .A0N(\Regfile[11][7] ), .A1N(n15), 
        .Y(n136) );
  OAI2BB2X1M U124 ( .B0(n225), .B1(n18), .A0N(\Regfile[12][0] ), .A1N(n18), 
        .Y(n137) );
  OAI2BB2X1M U125 ( .B0(n224), .B1(n18), .A0N(\Regfile[12][1] ), .A1N(n18), 
        .Y(n138) );
  OAI2BB2X1M U126 ( .B0(n223), .B1(n18), .A0N(\Regfile[12][2] ), .A1N(n18), 
        .Y(n139) );
  OAI2BB2X1M U127 ( .B0(n222), .B1(n18), .A0N(\Regfile[12][3] ), .A1N(n18), 
        .Y(n140) );
  OAI2BB2X1M U128 ( .B0(n221), .B1(n18), .A0N(\Regfile[12][4] ), .A1N(n18), 
        .Y(n141) );
  OAI2BB2X1M U129 ( .B0(n220), .B1(n18), .A0N(\Regfile[12][5] ), .A1N(n18), 
        .Y(n142) );
  OAI2BB2X1M U130 ( .B0(n219), .B1(n18), .A0N(\Regfile[12][6] ), .A1N(n18), 
        .Y(n143) );
  OAI2BB2X1M U131 ( .B0(n218), .B1(n18), .A0N(\Regfile[12][7] ), .A1N(n18), 
        .Y(n144) );
  OAI2BB2X1M U132 ( .B0(n225), .B1(n21), .A0N(\Regfile[13][0] ), .A1N(n21), 
        .Y(n145) );
  OAI2BB2X1M U133 ( .B0(n224), .B1(n21), .A0N(\Regfile[13][1] ), .A1N(n21), 
        .Y(n146) );
  OAI2BB2X1M U134 ( .B0(n223), .B1(n21), .A0N(\Regfile[13][2] ), .A1N(n21), 
        .Y(n147) );
  OAI2BB2X1M U135 ( .B0(n222), .B1(n21), .A0N(\Regfile[13][3] ), .A1N(n21), 
        .Y(n148) );
  OAI2BB2X1M U136 ( .B0(n221), .B1(n21), .A0N(\Regfile[13][4] ), .A1N(n21), 
        .Y(n149) );
  OAI2BB2X1M U137 ( .B0(n220), .B1(n21), .A0N(\Regfile[13][5] ), .A1N(n21), 
        .Y(n150) );
  OAI2BB2X1M U138 ( .B0(n219), .B1(n21), .A0N(\Regfile[13][6] ), .A1N(n21), 
        .Y(n151) );
  OAI2BB2X1M U139 ( .B0(n218), .B1(n21), .A0N(\Regfile[13][7] ), .A1N(n21), 
        .Y(n152) );
  OAI2BB2X1M U140 ( .B0(n225), .B1(n22), .A0N(\Regfile[14][0] ), .A1N(n22), 
        .Y(n153) );
  OAI2BB2X1M U141 ( .B0(n224), .B1(n22), .A0N(\Regfile[14][1] ), .A1N(n22), 
        .Y(n154) );
  OAI2BB2X1M U142 ( .B0(n223), .B1(n22), .A0N(\Regfile[14][2] ), .A1N(n22), 
        .Y(n155) );
  OAI2BB2X1M U143 ( .B0(n222), .B1(n22), .A0N(\Regfile[14][3] ), .A1N(n22), 
        .Y(n156) );
  OAI2BB2X1M U144 ( .B0(n221), .B1(n22), .A0N(\Regfile[14][4] ), .A1N(n22), 
        .Y(n157) );
  OAI2BB2X1M U145 ( .B0(n220), .B1(n22), .A0N(\Regfile[14][5] ), .A1N(n22), 
        .Y(n158) );
  OAI2BB2X1M U146 ( .B0(n219), .B1(n22), .A0N(\Regfile[14][6] ), .A1N(n22), 
        .Y(n159) );
  OAI2BB2X1M U147 ( .B0(n218), .B1(n22), .A0N(\Regfile[14][7] ), .A1N(n22), 
        .Y(n160) );
  OAI2BB2X1M U148 ( .B0(n225), .B1(n24), .A0N(\Regfile[15][0] ), .A1N(n24), 
        .Y(n161) );
  OAI2BB2X1M U149 ( .B0(n224), .B1(n24), .A0N(\Regfile[15][1] ), .A1N(n24), 
        .Y(n162) );
  OAI2BB2X1M U150 ( .B0(n223), .B1(n24), .A0N(\Regfile[15][2] ), .A1N(n24), 
        .Y(n163) );
  OAI2BB2X1M U151 ( .B0(n222), .B1(n24), .A0N(\Regfile[15][3] ), .A1N(n24), 
        .Y(n164) );
  OAI2BB2X1M U152 ( .B0(n221), .B1(n24), .A0N(\Regfile[15][4] ), .A1N(n24), 
        .Y(n165) );
  OAI2BB2X1M U153 ( .B0(n220), .B1(n24), .A0N(\Regfile[15][5] ), .A1N(n24), 
        .Y(n166) );
  OAI2BB2X1M U154 ( .B0(n219), .B1(n24), .A0N(\Regfile[15][6] ), .A1N(n24), 
        .Y(n167) );
  OAI2BB2X1M U155 ( .B0(n218), .B1(n24), .A0N(\Regfile[15][7] ), .A1N(n24), 
        .Y(n168) );
  OAI2BB2X1M U156 ( .B0(n225), .B1(n26), .A0N(REG0[0]), .A1N(n26), .Y(n41) );
  OAI2BB2X1M U157 ( .B0(n224), .B1(n26), .A0N(REG0[1]), .A1N(n26), .Y(n42) );
  OAI2BB2X1M U158 ( .B0(n223), .B1(n26), .A0N(REG0[2]), .A1N(n26), .Y(n43) );
  OAI2BB2X1M U159 ( .B0(n222), .B1(n26), .A0N(REG0[3]), .A1N(n26), .Y(n44) );
  OAI2BB2X1M U160 ( .B0(n221), .B1(n26), .A0N(REG0[4]), .A1N(n26), .Y(n45) );
  OAI2BB2X1M U161 ( .B0(n220), .B1(n26), .A0N(REG0[5]), .A1N(n26), .Y(n46) );
  OAI2BB2X1M U162 ( .B0(n219), .B1(n26), .A0N(REG0[6]), .A1N(n26), .Y(n47) );
  OAI2BB2X1M U163 ( .B0(n218), .B1(n26), .A0N(REG0[7]), .A1N(n26), .Y(n48) );
  OAI2BB2X1M U164 ( .B0(n225), .B1(n38), .A0N(\Regfile[8][0] ), .A1N(n38), .Y(
        n105) );
  OAI2BB2X1M U165 ( .B0(n224), .B1(n38), .A0N(\Regfile[8][1] ), .A1N(n38), .Y(
        n106) );
  OAI2BB2X1M U166 ( .B0(n223), .B1(n38), .A0N(\Regfile[8][2] ), .A1N(n38), .Y(
        n107) );
  OAI2BB2X1M U167 ( .B0(n222), .B1(n38), .A0N(\Regfile[8][3] ), .A1N(n38), .Y(
        n108) );
  OAI2BB2X1M U168 ( .B0(n221), .B1(n38), .A0N(\Regfile[8][4] ), .A1N(n38), .Y(
        n109) );
  OAI2BB2X1M U169 ( .B0(n220), .B1(n38), .A0N(\Regfile[8][5] ), .A1N(n38), .Y(
        n110) );
  OAI2BB2X1M U170 ( .B0(n219), .B1(n38), .A0N(\Regfile[8][6] ), .A1N(n38), .Y(
        n111) );
  OAI2BB2X1M U171 ( .B0(n218), .B1(n38), .A0N(\Regfile[8][7] ), .A1N(n38), .Y(
        n112) );
  OAI2BB2X1M U172 ( .B0(n225), .B1(n39), .A0N(\Regfile[9][0] ), .A1N(n39), .Y(
        n113) );
  OAI2BB2X1M U173 ( .B0(n224), .B1(n39), .A0N(\Regfile[9][1] ), .A1N(n39), .Y(
        n114) );
  OAI2BB2X1M U174 ( .B0(n223), .B1(n39), .A0N(\Regfile[9][2] ), .A1N(n39), .Y(
        n115) );
  OAI2BB2X1M U175 ( .B0(n222), .B1(n39), .A0N(\Regfile[9][3] ), .A1N(n39), .Y(
        n116) );
  OAI2BB2X1M U176 ( .B0(n221), .B1(n39), .A0N(\Regfile[9][4] ), .A1N(n39), .Y(
        n117) );
  OAI2BB2X1M U177 ( .B0(n220), .B1(n39), .A0N(\Regfile[9][5] ), .A1N(n39), .Y(
        n118) );
  OAI2BB2X1M U178 ( .B0(n219), .B1(n39), .A0N(\Regfile[9][6] ), .A1N(n39), .Y(
        n119) );
  OAI2BB2X1M U179 ( .B0(n218), .B1(n39), .A0N(\Regfile[9][7] ), .A1N(n39), .Y(
        n120) );
  OAI2BB2X1M U180 ( .B0(n225), .B1(n31), .A0N(REG2[0]), .A1N(n31), .Y(n57) );
  OAI2BB2X1M U181 ( .B0(n218), .B1(n31), .A0N(REG2[7]), .A1N(n31), .Y(n64) );
  OAI2BB2X1M U182 ( .B0(n220), .B1(n32), .A0N(REG3[5]), .A1N(n32), .Y(n70) );
  AO22X1M U183 ( .A0(N42), .A1(n227), .B0(RdData[0]), .B1(n25), .Y(n170) );
  MX4X1M U184 ( .A(n4), .B(n2), .C(n3), .D(n1), .S0(N14), .S1(N13), .Y(N42) );
  MX4X1M U185 ( .A(REG0[0]), .B(REG1[0]), .C(REG2[0]), .D(REG3[0]), .S0(N11), 
        .S1(N12), .Y(n4) );
  MX4X1M U186 ( .A(\Regfile[8][0] ), .B(\Regfile[9][0] ), .C(\Regfile[10][0] ), 
        .D(\Regfile[11][0] ), .S0(N11), .S1(N12), .Y(n2) );
  AO22X1M U187 ( .A0(N37), .A1(n227), .B0(RdData[5]), .B1(n25), .Y(n175) );
  MX4X1M U188 ( .A(n188), .B(n186), .C(n187), .D(n185), .S0(N14), .S1(N13), 
        .Y(N37) );
  MX4X1M U189 ( .A(REG0[5]), .B(REG1[5]), .C(REG2[5]), .D(REG3[5]), .S0(N11), 
        .S1(N12), .Y(n188) );
  MX4X1M U190 ( .A(\Regfile[8][5] ), .B(\Regfile[9][5] ), .C(\Regfile[10][5] ), 
        .D(\Regfile[11][5] ), .S0(N11), .S1(N12), .Y(n186) );
  AO22X1M U191 ( .A0(N36), .A1(n227), .B0(RdData[6]), .B1(n25), .Y(n176) );
  MX4X1M U192 ( .A(n192), .B(n190), .C(n191), .D(n189), .S0(N14), .S1(N13), 
        .Y(N36) );
  MX4X1M U193 ( .A(REG0[6]), .B(REG1[6]), .C(REG2[6]), .D(REG3[6]), .S0(N11), 
        .S1(N12), .Y(n192) );
  MX4X1M U194 ( .A(\Regfile[8][6] ), .B(\Regfile[9][6] ), .C(\Regfile[10][6] ), 
        .D(\Regfile[11][6] ), .S0(N11), .S1(N12), .Y(n190) );
  AO22X1M U195 ( .A0(N35), .A1(n227), .B0(RdData[7]), .B1(n25), .Y(n177) );
  MX4X1M U196 ( .A(n196), .B(n194), .C(n195), .D(n193), .S0(N14), .S1(N13), 
        .Y(N35) );
  MX4X1M U197 ( .A(REG0[7]), .B(REG1[7]), .C(REG2[7]), .D(REG3[7]), .S0(n200), 
        .S1(N12), .Y(n196) );
  MX4X1M U198 ( .A(\Regfile[8][7] ), .B(\Regfile[9][7] ), .C(\Regfile[10][7] ), 
        .D(\Regfile[11][7] ), .S0(N11), .S1(N12), .Y(n194) );
  MX4X1M U199 ( .A(REG0[1]), .B(REG1[1]), .C(REG2[1]), .D(REG3[1]), .S0(n199), 
        .S1(N12), .Y(n8) );
  MX4X1M U200 ( .A(\Regfile[4][0] ), .B(\Regfile[5][0] ), .C(\Regfile[6][0] ), 
        .D(\Regfile[7][0] ), .S0(n200), .S1(N12), .Y(n3) );
  MX4X1M U201 ( .A(\Regfile[4][1] ), .B(\Regfile[5][1] ), .C(\Regfile[6][1] ), 
        .D(\Regfile[7][1] ), .S0(n199), .S1(N12), .Y(n7) );
  MX4X1M U202 ( .A(\Regfile[4][2] ), .B(\Regfile[5][2] ), .C(\Regfile[6][2] ), 
        .D(\Regfile[7][2] ), .S0(n199), .S1(n198), .Y(n11) );
  MX4X1M U203 ( .A(\Regfile[4][3] ), .B(\Regfile[5][3] ), .C(\Regfile[6][3] ), 
        .D(\Regfile[7][3] ), .S0(n199), .S1(n198), .Y(n179) );
  MX4X1M U204 ( .A(\Regfile[4][4] ), .B(\Regfile[5][4] ), .C(\Regfile[6][4] ), 
        .D(\Regfile[7][4] ), .S0(n199), .S1(n198), .Y(n183) );
  MX4X1M U205 ( .A(\Regfile[4][5] ), .B(\Regfile[5][5] ), .C(\Regfile[6][5] ), 
        .D(\Regfile[7][5] ), .S0(N11), .S1(n198), .Y(n187) );
  MX4X1M U206 ( .A(\Regfile[4][6] ), .B(\Regfile[5][6] ), .C(\Regfile[6][6] ), 
        .D(\Regfile[7][6] ), .S0(N11), .S1(N12), .Y(n191) );
  MX4X1M U207 ( .A(\Regfile[4][7] ), .B(\Regfile[5][7] ), .C(\Regfile[6][7] ), 
        .D(\Regfile[7][7] ), .S0(N11), .S1(N12), .Y(n195) );
  MX4X1M U208 ( .A(\Regfile[12][0] ), .B(\Regfile[13][0] ), .C(
        \Regfile[14][0] ), .D(\Regfile[15][0] ), .S0(n200), .S1(N12), .Y(n1)
         );
  MX4X1M U209 ( .A(\Regfile[12][2] ), .B(\Regfile[13][2] ), .C(
        \Regfile[14][2] ), .D(\Regfile[15][2] ), .S0(n199), .S1(n198), .Y(n9)
         );
  MX4X1M U210 ( .A(\Regfile[12][3] ), .B(\Regfile[13][3] ), .C(
        \Regfile[14][3] ), .D(\Regfile[15][3] ), .S0(n199), .S1(n198), .Y(n13)
         );
  MX4X1M U211 ( .A(\Regfile[12][4] ), .B(\Regfile[13][4] ), .C(
        \Regfile[14][4] ), .D(\Regfile[15][4] ), .S0(n199), .S1(n198), .Y(n181) );
  MX4X1M U212 ( .A(\Regfile[12][5] ), .B(\Regfile[13][5] ), .C(
        \Regfile[14][5] ), .D(\Regfile[15][5] ), .S0(N11), .S1(n198), .Y(n185)
         );
  MX4X1M U213 ( .A(\Regfile[12][6] ), .B(\Regfile[13][6] ), .C(
        \Regfile[14][6] ), .D(\Regfile[15][6] ), .S0(N11), .S1(N12), .Y(n189)
         );
  MX4X1M U214 ( .A(\Regfile[12][7] ), .B(\Regfile[13][7] ), .C(
        \Regfile[14][7] ), .D(\Regfile[15][7] ), .S0(N11), .S1(N12), .Y(n193)
         );
  AO22X1M U215 ( .A0(N41), .A1(n227), .B0(RdData[1]), .B1(n25), .Y(n171) );
  MX4X1M U216 ( .A(n8), .B(n6), .C(n7), .D(n5), .S0(N14), .S1(N13), .Y(N41) );
  MX4X1M U217 ( .A(\Regfile[8][1] ), .B(\Regfile[9][1] ), .C(\Regfile[10][1] ), 
        .D(\Regfile[11][1] ), .S0(N11), .S1(N12), .Y(n6) );
  MX4X1M U218 ( .A(\Regfile[12][1] ), .B(\Regfile[13][1] ), .C(
        \Regfile[14][1] ), .D(\Regfile[15][1] ), .S0(n199), .S1(N12), .Y(n5)
         );
  AO22X1M U219 ( .A0(N40), .A1(n227), .B0(RdData[2]), .B1(n25), .Y(n172) );
  MX4X1M U220 ( .A(n12), .B(n10), .C(n11), .D(n9), .S0(N14), .S1(N13), .Y(N40)
         );
  MX4X1M U221 ( .A(REG0[2]), .B(REG1[2]), .C(REG2[2]), .D(REG3[2]), .S0(n199), 
        .S1(n198), .Y(n12) );
  MX4X1M U222 ( .A(\Regfile[8][2] ), .B(\Regfile[9][2] ), .C(\Regfile[10][2] ), 
        .D(\Regfile[11][2] ), .S0(n199), .S1(n198), .Y(n10) );
  AO22X1M U223 ( .A0(N39), .A1(n227), .B0(RdData[3]), .B1(n25), .Y(n173) );
  MX4X1M U224 ( .A(n180), .B(n178), .C(n179), .D(n13), .S0(N14), .S1(N13), .Y(
        N39) );
  MX4X1M U225 ( .A(REG0[3]), .B(REG1[3]), .C(REG2[3]), .D(REG3[3]), .S0(n199), 
        .S1(n198), .Y(n180) );
  MX4X1M U226 ( .A(\Regfile[8][3] ), .B(\Regfile[9][3] ), .C(\Regfile[10][3] ), 
        .D(\Regfile[11][3] ), .S0(n199), .S1(n198), .Y(n178) );
  AO22X1M U227 ( .A0(N38), .A1(n227), .B0(RdData[4]), .B1(n25), .Y(n174) );
  MX4X1M U228 ( .A(n184), .B(n182), .C(n183), .D(n181), .S0(N14), .S1(N13), 
        .Y(N38) );
  MX4X1M U229 ( .A(REG0[4]), .B(REG1[4]), .C(REG2[4]), .D(REG3[4]), .S0(n200), 
        .S1(n198), .Y(n184) );
  MX4X1M U230 ( .A(\Regfile[8][4] ), .B(\Regfile[9][4] ), .C(\Regfile[10][4] ), 
        .D(\Regfile[11][4] ), .S0(n199), .S1(n198), .Y(n182) );
  INVX2M U231 ( .A(N11), .Y(n201) );
  NAND2X2M U232 ( .A(RdEn), .B(n228), .Y(n25) );
  NOR2X2M U233 ( .A(n228), .B(N14), .Y(n36) );
  INVX2M U234 ( .A(N13), .Y(n226) );
  INVX2M U235 ( .A(WrEn), .Y(n228) );
  OAI2BB1X2M U236 ( .A0N(RdData_valid), .A1N(n228), .B0(n25), .Y(n169) );
  AND2X2M U237 ( .A(N14), .B(WrEn), .Y(n40) );
  INVX2M U238 ( .A(N12), .Y(n202) );
endmodule


module SYS_TOP ( REF_CLK, RST_N, UART_CLK, UART_RX_IN, UART_TX_O, parity_error, 
        framing_error );
  input REF_CLK, RST_N, UART_CLK, UART_RX_IN;
  output UART_TX_O, parity_error, framing_error;
  wire   SYNC_RST_domain_1, SYNC_RST_domain_2, UART_RX_clk_internal,
         UART_TX_clk_internal, OUT_VALID_internal, RX_d_valid_SYNC_internal,
         RdData_valid_internal, Wfull_internal, ALU_EN_internal,
         CLK_EN_internal, WrEN_internal, RdEN_internal, TX_d_valid_internal,
         RX_data_valid_internal, busy_internal, Rempty_internal, Rinc_internal,
         ALU_clk_internal, n1, n2, n3, n4, n5, n6, n7;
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

  RST_SYNC_00000002_0 Reset_synchronizer1 ( .RST(RST_N), .CLK(REF_CLK), 
        .SYNC_RST(SYNC_RST_domain_1) );
  RST_SYNC_00000002_1 Reset_synchronizer2 ( .RST(RST_N), .CLK(UART_CLK), 
        .SYNC_RST(SYNC_RST_domain_2) );
  ClkDiv_0 clock_divider_UART_RX ( .i_ref_clk(UART_CLK), .i_rst_n(n4), 
        .i_clk_en(1'b1), .i_div_ratio({1'b0, 1'b0, 1'b0, 1'b0, 1'b0, 
        RX_clock_div_ratio_internal}), .o_div_clk(UART_RX_clk_internal) );
  ClkDiv_1 clock_divider_UART_TX ( .i_ref_clk(UART_CLK), .i_rst_n(n4), 
        .i_clk_en(1'b1), .i_div_ratio(REG3_internal), .o_div_clk(
        UART_TX_clk_internal) );
  SYS_CTRL_00000008_00000004 System_control ( .ALU_OUT(ALU_OUT_internal), 
        .OUT_VALID(OUT_VALID_internal), .RX_p_data(RX_p_data_SYNC_internal), 
        .RX_d_valid(RX_d_valid_SYNC_internal), .Rd_data(Rd_data_internal), 
        .RdData_valid(RdData_valid_internal), .FIFO_full(Wfull_internal), 
        .CLK(REF_CLK), .RST(n6), .ALU_EN(ALU_EN_internal), .ALU_FUN(
        ALU_FUN_internal), .CLK_EN(CLK_EN_internal), .Address(Address_internal), .WrEN(WrEN_internal), .RdEN(RdEN_internal), .WrData(WrData_internal), 
        .TX_p_data(TX_p_data_internal), .TX_d_valid(TX_d_valid_internal) );
  DATA_SYNC_00000002_00000008 Data_syncrhonizer ( .unsync_bus(
        RX_P_DATA_internal), .bus_enable(RX_data_valid_internal), .CLK(REF_CLK), .RST(n6), .sync_bus(RX_p_data_SYNC_internal), .enable_pulse(
        RX_d_valid_SYNC_internal) );
  UART_RX_00000008 UARTRX ( .CLK(UART_RX_clk_internal), .RST(n4), .RX_IN(
        UART_RX_IN), .prescale(REG2_internal[7:2]), .PAR_EN(REG2_internal[0]), 
        .PAR_TYP(REG2_internal[1]), .RX_P_DATA(RX_P_DATA_internal), 
        .RX_data_valid(RX_data_valid_internal), .parity_error(parity_error), 
        .framing_error(framing_error) );
  UART_TX_00000008 UARTTX ( .CLK(UART_TX_clk_internal), .RST(n4), .P_DATA(
        Rdata_internal), .Data_Valid(n1), .parity_enable(REG2_internal[0]), 
        .parity_type(REG2_internal[1]), .TX_OUT(UART_TX_O), .busy(
        busy_internal) );
  PULSE_GEN Pulse_gen ( .LVL_SIG(busy_internal), .CLK(UART_TX_clk_internal), 
        .RST(n4), .PULSE_SIG(Rinc_internal) );
  ASYNC_FIFO_00000008_00000008_00000004_00000002 FIFO ( .Winc(
        TX_d_valid_internal), .Wrst(n6), .Wclk(REF_CLK), .Rinc(Rinc_internal), 
        .Rrst(n4), .Rclk(UART_TX_clk_internal), .Wrdata(TX_p_data_internal), 
        .Wfull(Wfull_internal), .Rempty(Rempty_internal), .Rdata(
        Rdata_internal) );
  MUX_prescale Prescale_MUX ( .prescale(REG2_internal[7:2]), .OUT(
        RX_clock_div_ratio_internal) );
  CLK_gate clock_gating_ALU ( .CLK_EN(CLK_EN_internal), .CLK(REF_CLK), 
        .GATED_CLK(ALU_clk_internal) );
  ALU_00000008_00000008 ALU1 ( .A(REG0_internal), .B(REG1_internal), .ALU_FUN(
        ALU_FUN_internal), .CLK(ALU_clk_internal), .RST(n6), .ALU_EN(
        ALU_EN_internal), .ALU_OUT(ALU_OUT_internal), .OUT_VALID(
        OUT_VALID_internal) );
  Register_file_00000008_00000004 Regfile ( .WrData(WrData_internal), 
        .Address({Address_internal[3:2], n3, n2}), .WrEn(WrEN_internal), 
        .RdEn(RdEN_internal), .CLK(REF_CLK), .RST(n6), .RdData(
        Rd_data_internal), .RdData_valid(RdData_valid_internal), .REG0(
        REG0_internal), .REG1(REG1_internal), .REG2(REG2_internal), .REG3(
        REG3_internal) );
  INVX2M U3 ( .A(n5), .Y(n4) );
  INVX2M U4 ( .A(n7), .Y(n6) );
  BUFX2M U5 ( .A(Address_internal[0]), .Y(n2) );
  BUFX2M U6 ( .A(Address_internal[1]), .Y(n3) );
  INVX2M U7 ( .A(Rempty_internal), .Y(n1) );
  INVX2M U8 ( .A(SYNC_RST_domain_1), .Y(n7) );
  INVX2M U9 ( .A(SYNC_RST_domain_2), .Y(n5) );
endmodule

