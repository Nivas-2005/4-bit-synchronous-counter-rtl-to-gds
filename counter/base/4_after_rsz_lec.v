module counter (clk,
    rst,
    count);
 input clk;
 input rst;
 output [3:0] count;

 wire _00_;
 wire _01_;
 wire _02_;
 wire _03_;
 wire _04_;
 wire _05_;
 wire _06_;
 wire _07_;
 wire _08_;
 wire _09_;
 wire _10_;
 wire _11_;
 wire _12_;
 wire _13_;
 wire _14_;
 wire _15_;
 wire _16_;
 wire _17_;
 wire _18_;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net1;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire net6;

 INV_X2 _19_ (.A(net1),
    .ZN(_07_));
 AND2_X1 _20_ (.A1(_07_),
    .A2(net6),
    .ZN(_03_));
 NAND2_X1 _21_ (.A1(net4),
    .A2(_01_),
    .ZN(_08_));
 INV_X1 _22_ (.A(_08_),
    .ZN(_09_));
 NOR2_X1 _23_ (.A1(net4),
    .A2(_01_),
    .ZN(_10_));
 NOR3_X2 _24_ (.A1(_09_),
    .A2(_10_),
    .A3(net1),
    .ZN(_04_));
 NAND3_X2 _25_ (.A1(net4),
    .A2(net3),
    .A3(net2),
    .ZN(_11_));
 INV_X2 _26_ (.A(net5),
    .ZN(_12_));
 NAND2_X2 _27_ (.A1(_11_),
    .A2(_12_),
    .ZN(_13_));
 NAND2_X2 _28_ (.A1(_13_),
    .A2(_07_),
    .ZN(_14_));
 NOR2_X1 _29_ (.A1(_11_),
    .A2(_12_),
    .ZN(_15_));
 NOR2_X2 _30_ (.A1(_14_),
    .A2(_15_),
    .ZN(_05_));
 AND2_X1 _31_ (.A1(_07_),
    .A2(_02_),
    .ZN(_06_));
 HA_X1 _32_ (.A(net2),
    .B(net3),
    .CO(_01_),
    .S(_02_));
 CLKBUF_X2 clkbuf_0_clk (.A(clk),
    .Z(clknet_0_clk));
 CLKBUF_X2 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .Z(clknet_1_0__leaf_clk));
 CLKBUF_X2 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .Z(clknet_1_1__leaf_clk));
 DFF_X1 \count[0]$_SDFF_PP0_  (.D(_03_),
    .CK(clknet_1_1__leaf_clk),
    .Q(net2),
    .QN(_00_));
 DFF_X1 \count[1]$_SDFF_PP0_  (.D(_06_),
    .CK(clknet_1_1__leaf_clk),
    .Q(net3),
    .QN(_16_));
 DFF_X1 \count[2]$_SDFF_PP0_  (.D(_04_),
    .CK(clknet_1_0__leaf_clk),
    .Q(net4),
    .QN(_18_));
 DFF_X1 \count[3]$_SDFF_PP0_  (.D(_05_),
    .CK(clknet_1_0__leaf_clk),
    .Q(net5),
    .QN(_17_));
 BUF_X1 hold6 (.A(_00_),
    .Z(net6));
 BUF_X1 input1 (.A(rst),
    .Z(net1));
 BUF_X1 output2 (.A(net2),
    .Z(count[0]));
 BUF_X1 output3 (.A(net3),
    .Z(count[1]));
 BUF_X1 output4 (.A(net4),
    .Z(count[2]));
 BUF_X1 output5 (.A(net5),
    .Z(count[3]));
endmodule
