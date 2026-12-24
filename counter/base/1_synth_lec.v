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

 INV_X2 _19_ (.A(rst),
    .ZN(_07_));
 AND2_X1 _20_ (.A1(_07_),
    .A2(_00_),
    .ZN(_03_));
 NAND2_X1 _21_ (.A1(count[2]),
    .A2(_01_),
    .ZN(_08_));
 INV_X1 _22_ (.A(_08_),
    .ZN(_09_));
 NOR2_X1 _23_ (.A1(count[2]),
    .A2(_01_),
    .ZN(_10_));
 NOR3_X2 _24_ (.A1(_09_),
    .A2(_10_),
    .A3(rst),
    .ZN(_04_));
 NAND3_X2 _25_ (.A1(count[2]),
    .A2(count[1]),
    .A3(count[0]),
    .ZN(_11_));
 INV_X2 _26_ (.A(count[3]),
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
 HA_X1 _32_ (.A(count[0]),
    .B(count[1]),
    .CO(_01_),
    .S(_02_));
 DFF_X1 \count[0]$_SDFF_PP0_  (.D(_03_),
    .CK(clk),
    .Q(count[0]),
    .QN(_00_));
 DFF_X1 \count[1]$_SDFF_PP0_  (.D(_06_),
    .CK(clk),
    .Q(count[1]),
    .QN(_16_));
 DFF_X1 \count[2]$_SDFF_PP0_  (.D(_04_),
    .CK(clk),
    .Q(count[2]),
    .QN(_18_));
 DFF_X1 \count[3]$_SDFF_PP0_  (.D(_05_),
    .CK(clk),
    .Q(count[3]),
    .QN(_17_));
endmodule
