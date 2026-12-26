module axi4_lite_slave (aclk,
    aresetn,
    arready,
    arvalid,
    awready,
    awvalid,
    bready,
    bvalid,
    rready,
    rvalid,
    wready,
    wvalid,
    araddr,
    awaddr,
    bresp,
    rdata,
    rresp,
    wdata,
    wstrb);
 input aclk;
 input aresetn;
 output arready;
 input arvalid;
 output awready;
 input awvalid;
 input bready;
 output bvalid;
 input rready;
 output rvalid;
 output wready;
 input wvalid;
 input [3:0] araddr;
 input [3:0] awaddr;
 output [1:0] bresp;
 output [31:0] rdata;
 output [1:0] rresp;
 input [31:0] wdata;
 input [3:0] wstrb;

 wire _000_;
 wire _001_;
 wire _003_;
 wire _005_;
 wire _012_;
 wire _013_;
 wire _015_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire _101_;
 wire _102_;
 wire _103_;
 wire _104_;
 wire _105_;
 wire _106_;
 wire _107_;
 wire _108_;
 wire _109_;
 wire _110_;
 wire _111_;
 wire _112_;
 wire _113_;
 wire _114_;
 wire _115_;
 wire _116_;
 wire _117_;
 wire _118_;
 wire _119_;
 wire _120_;
 wire _121_;
 wire _122_;
 wire _123_;
 wire _124_;
 wire _125_;
 wire _126_;
 wire _127_;
 wire _128_;
 wire _129_;
 wire _130_;
 wire _131_;
 wire _132_;
 wire _133_;
 wire _134_;
 wire _135_;
 wire _136_;
 wire _137_;
 wire _138_;
 wire _139_;
 wire _140_;
 wire _141_;
 wire _142_;
 wire _143_;
 wire _144_;
 wire _145_;
 wire _146_;
 wire _147_;
 wire _148_;
 wire _149_;
 wire _150_;
 wire _151_;
 wire _152_;
 wire _153_;
 wire aw_done;
 wire w_done;
 wire clknet_0_aclk;
 wire clknet_4_0_0_aclk;
 wire clknet_4_1_0_aclk;
 wire clknet_4_2_0_aclk;
 wire clknet_4_3_0_aclk;
 wire clknet_4_4_0_aclk;
 wire clknet_4_5_0_aclk;
 wire clknet_4_6_0_aclk;
 wire clknet_4_7_0_aclk;
 wire clknet_4_8_0_aclk;
 wire clknet_4_9_0_aclk;
 wire clknet_4_10_0_aclk;
 wire clknet_4_11_0_aclk;
 wire clknet_4_12_0_aclk;
 wire clknet_4_13_0_aclk;
 wire clknet_4_14_0_aclk;
 wire clknet_4_15_0_aclk;
 wire [3:0] _002_;
 wire [1:0] _004_;
 wire [31:0] _006_;
 wire [31:0] _007_;
 wire [31:0] _008_;
 wire [31:0] _009_;
 wire [31:0] _010_;
 wire [1:0] _011_;
 wire [31:0] _014_;
 wire [3:0] _016_;
 wire [3:0] awaddr_latched;
 wire [31:0] reg0;
 wire [31:0] reg1;
 wire [31:0] reg2;
 wire [31:0] reg3;
 wire [31:0] wdata_latched;
 wire [3:0] wstrb_latched;

 sky130_fd_sc_hd__clkinv_1 _154_ (.A(wready),
    .Y(_017_));
 sky130_fd_sc_hd__clkinv_1 _155_ (.A(awready),
    .Y(_018_));
 sky130_fd_sc_hd__clkinv_1 _156_ (.A(rvalid),
    .Y(_019_));
 sky130_fd_sc_hd__and3b_1 _157_ (.A_N(bvalid),
    .B(w_done),
    .C(aw_done),
    .X(_020_));
 sky130_fd_sc_hd__nand2_1 _158_ (.A(awready),
    .B(awvalid),
    .Y(_021_));
 sky130_fd_sc_hd__a21oi_1 _159_ (.A1(awready),
    .A2(awvalid),
    .B1(aw_done),
    .Y(_022_));
 sky130_fd_sc_hd__nor2_1 _160_ (.A(_020_),
    .B(_022_),
    .Y(_001_));
 sky130_fd_sc_hd__nand2_1 _161_ (.A(wready),
    .B(wvalid),
    .Y(_023_));
 sky130_fd_sc_hd__a21oi_1 _162_ (.A1(wready),
    .A2(wvalid),
    .B1(w_done),
    .Y(_024_));
 sky130_fd_sc_hd__nor2_1 _163_ (.A(_020_),
    .B(_024_),
    .Y(_013_));
 sky130_fd_sc_hd__mux2_1 _164_ (.A0(awaddr[2]),
    .A1(awaddr_latched[2]),
    .S(_021_),
    .X(_002_[2]));
 sky130_fd_sc_hd__mux2_1 _165_ (.A0(awaddr[3]),
    .A1(awaddr_latched[3]),
    .S(_021_),
    .X(_002_[3]));
 sky130_fd_sc_hd__mux2_1 _166_ (.A0(wstrb[0]),
    .A1(wstrb_latched[0]),
    .S(_023_),
    .X(_016_[0]));
 sky130_fd_sc_hd__mux2_1 _167_ (.A0(wstrb[1]),
    .A1(wstrb_latched[1]),
    .S(_023_),
    .X(_016_[1]));
 sky130_fd_sc_hd__mux2_1 _168_ (.A0(wstrb[2]),
    .A1(wstrb_latched[2]),
    .S(_023_),
    .X(_016_[2]));
 sky130_fd_sc_hd__mux2_1 _169_ (.A0(wstrb[3]),
    .A1(wstrb_latched[3]),
    .S(_023_),
    .X(_016_[3]));
 sky130_fd_sc_hd__mux2_1 _170_ (.A0(wdata[0]),
    .A1(wdata_latched[0]),
    .S(_023_),
    .X(_014_[0]));
 sky130_fd_sc_hd__mux2_1 _171_ (.A0(wdata[1]),
    .A1(wdata_latched[1]),
    .S(_023_),
    .X(_014_[1]));
 sky130_fd_sc_hd__mux2_1 _172_ (.A0(wdata[2]),
    .A1(wdata_latched[2]),
    .S(_023_),
    .X(_014_[2]));
 sky130_fd_sc_hd__mux2_1 _173_ (.A0(wdata[3]),
    .A1(wdata_latched[3]),
    .S(_023_),
    .X(_014_[3]));
 sky130_fd_sc_hd__mux2_1 _174_ (.A0(wdata[4]),
    .A1(wdata_latched[4]),
    .S(_023_),
    .X(_014_[4]));
 sky130_fd_sc_hd__mux2_1 _175_ (.A0(wdata[5]),
    .A1(wdata_latched[5]),
    .S(_023_),
    .X(_014_[5]));
 sky130_fd_sc_hd__mux2_1 _176_ (.A0(wdata[6]),
    .A1(wdata_latched[6]),
    .S(_023_),
    .X(_014_[6]));
 sky130_fd_sc_hd__mux2_1 _177_ (.A0(wdata[7]),
    .A1(wdata_latched[7]),
    .S(_023_),
    .X(_014_[7]));
 sky130_fd_sc_hd__mux2_1 _178_ (.A0(wdata[8]),
    .A1(wdata_latched[8]),
    .S(_023_),
    .X(_014_[8]));
 sky130_fd_sc_hd__mux2_1 _179_ (.A0(wdata[9]),
    .A1(wdata_latched[9]),
    .S(_023_),
    .X(_014_[9]));
 sky130_fd_sc_hd__mux2_1 _180_ (.A0(wdata[10]),
    .A1(wdata_latched[10]),
    .S(_023_),
    .X(_014_[10]));
 sky130_fd_sc_hd__mux2_1 _181_ (.A0(wdata[11]),
    .A1(wdata_latched[11]),
    .S(_023_),
    .X(_014_[11]));
 sky130_fd_sc_hd__mux2_1 _182_ (.A0(wdata[12]),
    .A1(wdata_latched[12]),
    .S(_023_),
    .X(_014_[12]));
 sky130_fd_sc_hd__mux2_1 _183_ (.A0(wdata[13]),
    .A1(wdata_latched[13]),
    .S(_023_),
    .X(_014_[13]));
 sky130_fd_sc_hd__mux2_1 _184_ (.A0(wdata[14]),
    .A1(wdata_latched[14]),
    .S(_023_),
    .X(_014_[14]));
 sky130_fd_sc_hd__mux2_1 _185_ (.A0(wdata[15]),
    .A1(wdata_latched[15]),
    .S(_023_),
    .X(_014_[15]));
 sky130_fd_sc_hd__mux2_1 _186_ (.A0(wdata[16]),
    .A1(wdata_latched[16]),
    .S(_023_),
    .X(_014_[16]));
 sky130_fd_sc_hd__mux2_1 _187_ (.A0(wdata[17]),
    .A1(wdata_latched[17]),
    .S(_023_),
    .X(_014_[17]));
 sky130_fd_sc_hd__mux2_1 _188_ (.A0(wdata[18]),
    .A1(wdata_latched[18]),
    .S(_023_),
    .X(_014_[18]));
 sky130_fd_sc_hd__mux2_1 _189_ (.A0(wdata[19]),
    .A1(wdata_latched[19]),
    .S(_023_),
    .X(_014_[19]));
 sky130_fd_sc_hd__mux2_1 _190_ (.A0(wdata[20]),
    .A1(wdata_latched[20]),
    .S(_023_),
    .X(_014_[20]));
 sky130_fd_sc_hd__mux2_1 _191_ (.A0(wdata[21]),
    .A1(wdata_latched[21]),
    .S(_023_),
    .X(_014_[21]));
 sky130_fd_sc_hd__mux2_1 _192_ (.A0(wdata[22]),
    .A1(wdata_latched[22]),
    .S(_023_),
    .X(_014_[22]));
 sky130_fd_sc_hd__mux2_1 _193_ (.A0(wdata[23]),
    .A1(wdata_latched[23]),
    .S(_023_),
    .X(_014_[23]));
 sky130_fd_sc_hd__mux2_1 _194_ (.A0(wdata[24]),
    .A1(wdata_latched[24]),
    .S(_023_),
    .X(_014_[24]));
 sky130_fd_sc_hd__mux2_1 _195_ (.A0(wdata[25]),
    .A1(wdata_latched[25]),
    .S(_023_),
    .X(_014_[25]));
 sky130_fd_sc_hd__mux2_1 _196_ (.A0(wdata[26]),
    .A1(wdata_latched[26]),
    .S(_023_),
    .X(_014_[26]));
 sky130_fd_sc_hd__mux2_1 _197_ (.A0(wdata[27]),
    .A1(wdata_latched[27]),
    .S(_023_),
    .X(_014_[27]));
 sky130_fd_sc_hd__mux2_1 _198_ (.A0(wdata[28]),
    .A1(wdata_latched[28]),
    .S(_023_),
    .X(_014_[28]));
 sky130_fd_sc_hd__mux2_1 _199_ (.A0(wdata[29]),
    .A1(wdata_latched[29]),
    .S(_023_),
    .X(_014_[29]));
 sky130_fd_sc_hd__mux2_1 _200_ (.A0(wdata[30]),
    .A1(wdata_latched[30]),
    .S(_023_),
    .X(_014_[30]));
 sky130_fd_sc_hd__mux2_1 _201_ (.A0(wdata[31]),
    .A1(wdata_latched[31]),
    .S(_023_),
    .X(_014_[31]));
 sky130_fd_sc_hd__nand2_1 _202_ (.A(awaddr_latched[2]),
    .B(awaddr_latched[3]),
    .Y(_025_));
 sky130_fd_sc_hd__nand4b_1 _203_ (.A_N(bvalid),
    .B(w_done),
    .C(wstrb_latched[0]),
    .D(aw_done),
    .Y(_026_));
 sky130_fd_sc_hd__nor2_1 _204_ (.A(_025_),
    .B(_026_),
    .Y(_027_));
 sky130_fd_sc_hd__mux2_1 _205_ (.A0(reg3[0]),
    .A1(wdata_latched[0]),
    .S(_027_),
    .X(_010_[0]));
 sky130_fd_sc_hd__mux2_1 _206_ (.A0(reg3[1]),
    .A1(wdata_latched[1]),
    .S(_027_),
    .X(_010_[1]));
 sky130_fd_sc_hd__mux2_1 _207_ (.A0(reg3[2]),
    .A1(wdata_latched[2]),
    .S(_027_),
    .X(_010_[2]));
 sky130_fd_sc_hd__mux2_1 _208_ (.A0(reg3[3]),
    .A1(wdata_latched[3]),
    .S(_027_),
    .X(_010_[3]));
 sky130_fd_sc_hd__mux2_1 _209_ (.A0(reg3[4]),
    .A1(wdata_latched[4]),
    .S(_027_),
    .X(_010_[4]));
 sky130_fd_sc_hd__mux2_1 _210_ (.A0(reg3[5]),
    .A1(wdata_latched[5]),
    .S(_027_),
    .X(_010_[5]));
 sky130_fd_sc_hd__mux2_1 _211_ (.A0(reg3[6]),
    .A1(wdata_latched[6]),
    .S(_027_),
    .X(_010_[6]));
 sky130_fd_sc_hd__mux2_1 _212_ (.A0(reg3[7]),
    .A1(wdata_latched[7]),
    .S(_027_),
    .X(_010_[7]));
 sky130_fd_sc_hd__nand4b_1 _213_ (.A_N(bvalid),
    .B(w_done),
    .C(wstrb_latched[1]),
    .D(aw_done),
    .Y(_028_));
 sky130_fd_sc_hd__nor2_1 _214_ (.A(_025_),
    .B(_028_),
    .Y(_029_));
 sky130_fd_sc_hd__mux2_1 _215_ (.A0(reg3[8]),
    .A1(wdata_latched[8]),
    .S(_029_),
    .X(_010_[8]));
 sky130_fd_sc_hd__mux2_1 _216_ (.A0(reg3[9]),
    .A1(wdata_latched[9]),
    .S(_029_),
    .X(_010_[9]));
 sky130_fd_sc_hd__mux2_1 _217_ (.A0(reg3[10]),
    .A1(wdata_latched[10]),
    .S(_029_),
    .X(_010_[10]));
 sky130_fd_sc_hd__mux2_1 _218_ (.A0(reg3[11]),
    .A1(wdata_latched[11]),
    .S(_029_),
    .X(_010_[11]));
 sky130_fd_sc_hd__mux2_1 _219_ (.A0(reg3[12]),
    .A1(wdata_latched[12]),
    .S(_029_),
    .X(_010_[12]));
 sky130_fd_sc_hd__mux2_1 _220_ (.A0(reg3[13]),
    .A1(wdata_latched[13]),
    .S(_029_),
    .X(_010_[13]));
 sky130_fd_sc_hd__mux2_1 _221_ (.A0(reg3[14]),
    .A1(wdata_latched[14]),
    .S(_029_),
    .X(_010_[14]));
 sky130_fd_sc_hd__mux2_1 _222_ (.A0(reg3[15]),
    .A1(wdata_latched[15]),
    .S(_029_),
    .X(_010_[15]));
 sky130_fd_sc_hd__nand4b_1 _223_ (.A_N(bvalid),
    .B(w_done),
    .C(wstrb_latched[2]),
    .D(aw_done),
    .Y(_030_));
 sky130_fd_sc_hd__nor2_1 _224_ (.A(_025_),
    .B(_030_),
    .Y(_031_));
 sky130_fd_sc_hd__mux2_1 _225_ (.A0(reg3[16]),
    .A1(wdata_latched[16]),
    .S(_031_),
    .X(_010_[16]));
 sky130_fd_sc_hd__mux2_1 _226_ (.A0(reg3[17]),
    .A1(wdata_latched[17]),
    .S(_031_),
    .X(_010_[17]));
 sky130_fd_sc_hd__mux2_1 _227_ (.A0(reg3[18]),
    .A1(wdata_latched[18]),
    .S(_031_),
    .X(_010_[18]));
 sky130_fd_sc_hd__mux2_1 _228_ (.A0(reg3[19]),
    .A1(wdata_latched[19]),
    .S(_031_),
    .X(_010_[19]));
 sky130_fd_sc_hd__mux2_1 _229_ (.A0(reg3[20]),
    .A1(wdata_latched[20]),
    .S(_031_),
    .X(_010_[20]));
 sky130_fd_sc_hd__mux2_1 _230_ (.A0(reg3[21]),
    .A1(wdata_latched[21]),
    .S(_031_),
    .X(_010_[21]));
 sky130_fd_sc_hd__mux2_1 _231_ (.A0(reg3[22]),
    .A1(wdata_latched[22]),
    .S(_031_),
    .X(_010_[22]));
 sky130_fd_sc_hd__mux2_1 _232_ (.A0(reg3[23]),
    .A1(wdata_latched[23]),
    .S(_031_),
    .X(_010_[23]));
 sky130_fd_sc_hd__nand4b_1 _233_ (.A_N(bvalid),
    .B(w_done),
    .C(wstrb_latched[3]),
    .D(aw_done),
    .Y(_032_));
 sky130_fd_sc_hd__nor2_1 _234_ (.A(_025_),
    .B(_032_),
    .Y(_033_));
 sky130_fd_sc_hd__mux2_1 _235_ (.A0(reg3[24]),
    .A1(wdata_latched[24]),
    .S(_033_),
    .X(_010_[24]));
 sky130_fd_sc_hd__mux2_1 _236_ (.A0(reg3[25]),
    .A1(wdata_latched[25]),
    .S(_033_),
    .X(_010_[25]));
 sky130_fd_sc_hd__mux2_1 _237_ (.A0(reg3[26]),
    .A1(wdata_latched[26]),
    .S(_033_),
    .X(_010_[26]));
 sky130_fd_sc_hd__mux2_1 _238_ (.A0(reg3[27]),
    .A1(wdata_latched[27]),
    .S(_033_),
    .X(_010_[27]));
 sky130_fd_sc_hd__mux2_1 _239_ (.A0(reg3[28]),
    .A1(wdata_latched[28]),
    .S(_033_),
    .X(_010_[28]));
 sky130_fd_sc_hd__mux2_1 _240_ (.A0(reg3[29]),
    .A1(wdata_latched[29]),
    .S(_033_),
    .X(_010_[29]));
 sky130_fd_sc_hd__mux2_1 _241_ (.A0(reg3[30]),
    .A1(wdata_latched[30]),
    .S(_033_),
    .X(_010_[30]));
 sky130_fd_sc_hd__mux2_1 _242_ (.A0(reg3[31]),
    .A1(wdata_latched[31]),
    .S(_033_),
    .X(_010_[31]));
 sky130_fd_sc_hd__nand2b_1 _243_ (.A_N(awaddr_latched[2]),
    .B(awaddr_latched[3]),
    .Y(_034_));
 sky130_fd_sc_hd__nor2_1 _244_ (.A(_026_),
    .B(_034_),
    .Y(_035_));
 sky130_fd_sc_hd__mux2_1 _245_ (.A0(reg2[0]),
    .A1(wdata_latched[0]),
    .S(_035_),
    .X(_009_[0]));
 sky130_fd_sc_hd__mux2_1 _246_ (.A0(reg2[1]),
    .A1(wdata_latched[1]),
    .S(_035_),
    .X(_009_[1]));
 sky130_fd_sc_hd__mux2_1 _247_ (.A0(reg2[2]),
    .A1(wdata_latched[2]),
    .S(_035_),
    .X(_009_[2]));
 sky130_fd_sc_hd__mux2_1 _248_ (.A0(reg2[3]),
    .A1(wdata_latched[3]),
    .S(_035_),
    .X(_009_[3]));
 sky130_fd_sc_hd__mux2_1 _249_ (.A0(reg2[4]),
    .A1(wdata_latched[4]),
    .S(_035_),
    .X(_009_[4]));
 sky130_fd_sc_hd__mux2_1 _250_ (.A0(reg2[5]),
    .A1(wdata_latched[5]),
    .S(_035_),
    .X(_009_[5]));
 sky130_fd_sc_hd__mux2_1 _251_ (.A0(reg2[6]),
    .A1(wdata_latched[6]),
    .S(_035_),
    .X(_009_[6]));
 sky130_fd_sc_hd__mux2_1 _252_ (.A0(reg2[7]),
    .A1(wdata_latched[7]),
    .S(_035_),
    .X(_009_[7]));
 sky130_fd_sc_hd__nor2_1 _253_ (.A(_028_),
    .B(_034_),
    .Y(_036_));
 sky130_fd_sc_hd__mux2_1 _254_ (.A0(reg2[8]),
    .A1(wdata_latched[8]),
    .S(_036_),
    .X(_009_[8]));
 sky130_fd_sc_hd__mux2_1 _255_ (.A0(reg2[9]),
    .A1(wdata_latched[9]),
    .S(_036_),
    .X(_009_[9]));
 sky130_fd_sc_hd__mux2_1 _256_ (.A0(reg2[10]),
    .A1(wdata_latched[10]),
    .S(_036_),
    .X(_009_[10]));
 sky130_fd_sc_hd__mux2_1 _257_ (.A0(reg2[11]),
    .A1(wdata_latched[11]),
    .S(_036_),
    .X(_009_[11]));
 sky130_fd_sc_hd__mux2_1 _258_ (.A0(reg2[12]),
    .A1(wdata_latched[12]),
    .S(_036_),
    .X(_009_[12]));
 sky130_fd_sc_hd__mux2_1 _259_ (.A0(reg2[13]),
    .A1(wdata_latched[13]),
    .S(_036_),
    .X(_009_[13]));
 sky130_fd_sc_hd__mux2_1 _260_ (.A0(reg2[14]),
    .A1(wdata_latched[14]),
    .S(_036_),
    .X(_009_[14]));
 sky130_fd_sc_hd__mux2_1 _261_ (.A0(reg2[15]),
    .A1(wdata_latched[15]),
    .S(_036_),
    .X(_009_[15]));
 sky130_fd_sc_hd__nor2_1 _262_ (.A(_030_),
    .B(_034_),
    .Y(_037_));
 sky130_fd_sc_hd__mux2_1 _263_ (.A0(reg2[16]),
    .A1(wdata_latched[16]),
    .S(_037_),
    .X(_009_[16]));
 sky130_fd_sc_hd__mux2_1 _264_ (.A0(reg2[17]),
    .A1(wdata_latched[17]),
    .S(_037_),
    .X(_009_[17]));
 sky130_fd_sc_hd__mux2_1 _265_ (.A0(reg2[18]),
    .A1(wdata_latched[18]),
    .S(_037_),
    .X(_009_[18]));
 sky130_fd_sc_hd__mux2_1 _266_ (.A0(reg2[19]),
    .A1(wdata_latched[19]),
    .S(_037_),
    .X(_009_[19]));
 sky130_fd_sc_hd__mux2_1 _267_ (.A0(reg2[20]),
    .A1(wdata_latched[20]),
    .S(_037_),
    .X(_009_[20]));
 sky130_fd_sc_hd__mux2_1 _268_ (.A0(reg2[21]),
    .A1(wdata_latched[21]),
    .S(_037_),
    .X(_009_[21]));
 sky130_fd_sc_hd__mux2_1 _269_ (.A0(reg2[22]),
    .A1(wdata_latched[22]),
    .S(_037_),
    .X(_009_[22]));
 sky130_fd_sc_hd__mux2_1 _270_ (.A0(reg2[23]),
    .A1(wdata_latched[23]),
    .S(_037_),
    .X(_009_[23]));
 sky130_fd_sc_hd__nor2_1 _271_ (.A(_032_),
    .B(_034_),
    .Y(_038_));
 sky130_fd_sc_hd__mux2_1 _272_ (.A0(reg2[24]),
    .A1(wdata_latched[24]),
    .S(_038_),
    .X(_009_[24]));
 sky130_fd_sc_hd__mux2_1 _273_ (.A0(reg2[25]),
    .A1(wdata_latched[25]),
    .S(_038_),
    .X(_009_[25]));
 sky130_fd_sc_hd__mux2_1 _274_ (.A0(reg2[26]),
    .A1(wdata_latched[26]),
    .S(_038_),
    .X(_009_[26]));
 sky130_fd_sc_hd__mux2_1 _275_ (.A0(reg2[27]),
    .A1(wdata_latched[27]),
    .S(_038_),
    .X(_009_[27]));
 sky130_fd_sc_hd__mux2_1 _276_ (.A0(reg2[28]),
    .A1(wdata_latched[28]),
    .S(_038_),
    .X(_009_[28]));
 sky130_fd_sc_hd__mux2_1 _277_ (.A0(reg2[29]),
    .A1(wdata_latched[29]),
    .S(_038_),
    .X(_009_[29]));
 sky130_fd_sc_hd__mux2_1 _278_ (.A0(reg2[30]),
    .A1(wdata_latched[30]),
    .S(_038_),
    .X(_009_[30]));
 sky130_fd_sc_hd__mux2_1 _279_ (.A0(reg2[31]),
    .A1(wdata_latched[31]),
    .S(_038_),
    .X(_009_[31]));
 sky130_fd_sc_hd__nand2b_1 _280_ (.A_N(awaddr_latched[3]),
    .B(awaddr_latched[2]),
    .Y(_039_));
 sky130_fd_sc_hd__nor2_1 _281_ (.A(_026_),
    .B(_039_),
    .Y(_040_));
 sky130_fd_sc_hd__mux2_1 _282_ (.A0(reg1[0]),
    .A1(wdata_latched[0]),
    .S(_040_),
    .X(_008_[0]));
 sky130_fd_sc_hd__mux2_1 _283_ (.A0(reg1[1]),
    .A1(wdata_latched[1]),
    .S(_040_),
    .X(_008_[1]));
 sky130_fd_sc_hd__mux2_1 _284_ (.A0(reg1[2]),
    .A1(wdata_latched[2]),
    .S(_040_),
    .X(_008_[2]));
 sky130_fd_sc_hd__mux2_1 _285_ (.A0(reg1[3]),
    .A1(wdata_latched[3]),
    .S(_040_),
    .X(_008_[3]));
 sky130_fd_sc_hd__mux2_1 _286_ (.A0(reg1[4]),
    .A1(wdata_latched[4]),
    .S(_040_),
    .X(_008_[4]));
 sky130_fd_sc_hd__mux2_1 _287_ (.A0(reg1[5]),
    .A1(wdata_latched[5]),
    .S(_040_),
    .X(_008_[5]));
 sky130_fd_sc_hd__mux2_1 _288_ (.A0(reg1[6]),
    .A1(wdata_latched[6]),
    .S(_040_),
    .X(_008_[6]));
 sky130_fd_sc_hd__mux2_1 _289_ (.A0(reg1[7]),
    .A1(wdata_latched[7]),
    .S(_040_),
    .X(_008_[7]));
 sky130_fd_sc_hd__nor2_1 _290_ (.A(_028_),
    .B(_039_),
    .Y(_041_));
 sky130_fd_sc_hd__mux2_1 _291_ (.A0(reg1[8]),
    .A1(wdata_latched[8]),
    .S(_041_),
    .X(_008_[8]));
 sky130_fd_sc_hd__mux2_1 _292_ (.A0(reg1[9]),
    .A1(wdata_latched[9]),
    .S(_041_),
    .X(_008_[9]));
 sky130_fd_sc_hd__mux2_1 _293_ (.A0(reg1[10]),
    .A1(wdata_latched[10]),
    .S(_041_),
    .X(_008_[10]));
 sky130_fd_sc_hd__mux2_1 _294_ (.A0(reg1[11]),
    .A1(wdata_latched[11]),
    .S(_041_),
    .X(_008_[11]));
 sky130_fd_sc_hd__mux2_1 _295_ (.A0(reg1[12]),
    .A1(wdata_latched[12]),
    .S(_041_),
    .X(_008_[12]));
 sky130_fd_sc_hd__mux2_1 _296_ (.A0(reg1[13]),
    .A1(wdata_latched[13]),
    .S(_041_),
    .X(_008_[13]));
 sky130_fd_sc_hd__mux2_1 _297_ (.A0(reg1[14]),
    .A1(wdata_latched[14]),
    .S(_041_),
    .X(_008_[14]));
 sky130_fd_sc_hd__mux2_1 _298_ (.A0(reg1[15]),
    .A1(wdata_latched[15]),
    .S(_041_),
    .X(_008_[15]));
 sky130_fd_sc_hd__nor2_1 _299_ (.A(_030_),
    .B(_039_),
    .Y(_042_));
 sky130_fd_sc_hd__mux2_1 _300_ (.A0(reg1[16]),
    .A1(wdata_latched[16]),
    .S(_042_),
    .X(_008_[16]));
 sky130_fd_sc_hd__mux2_1 _301_ (.A0(reg1[17]),
    .A1(wdata_latched[17]),
    .S(_042_),
    .X(_008_[17]));
 sky130_fd_sc_hd__mux2_1 _302_ (.A0(reg1[18]),
    .A1(wdata_latched[18]),
    .S(_042_),
    .X(_008_[18]));
 sky130_fd_sc_hd__mux2_1 _303_ (.A0(reg1[19]),
    .A1(wdata_latched[19]),
    .S(_042_),
    .X(_008_[19]));
 sky130_fd_sc_hd__mux2_1 _304_ (.A0(reg1[20]),
    .A1(wdata_latched[20]),
    .S(_042_),
    .X(_008_[20]));
 sky130_fd_sc_hd__mux2_1 _305_ (.A0(reg1[21]),
    .A1(wdata_latched[21]),
    .S(_042_),
    .X(_008_[21]));
 sky130_fd_sc_hd__mux2_1 _306_ (.A0(reg1[22]),
    .A1(wdata_latched[22]),
    .S(_042_),
    .X(_008_[22]));
 sky130_fd_sc_hd__mux2_1 _307_ (.A0(reg1[23]),
    .A1(wdata_latched[23]),
    .S(_042_),
    .X(_008_[23]));
 sky130_fd_sc_hd__nor2_1 _308_ (.A(_032_),
    .B(_039_),
    .Y(_043_));
 sky130_fd_sc_hd__mux2_1 _309_ (.A0(reg1[24]),
    .A1(wdata_latched[24]),
    .S(_043_),
    .X(_008_[24]));
 sky130_fd_sc_hd__mux2_1 _310_ (.A0(reg1[25]),
    .A1(wdata_latched[25]),
    .S(_043_),
    .X(_008_[25]));
 sky130_fd_sc_hd__mux2_1 _311_ (.A0(reg1[26]),
    .A1(wdata_latched[26]),
    .S(_043_),
    .X(_008_[26]));
 sky130_fd_sc_hd__mux2_1 _312_ (.A0(reg1[27]),
    .A1(wdata_latched[27]),
    .S(_043_),
    .X(_008_[27]));
 sky130_fd_sc_hd__mux2_1 _313_ (.A0(reg1[28]),
    .A1(wdata_latched[28]),
    .S(_043_),
    .X(_008_[28]));
 sky130_fd_sc_hd__mux2_1 _314_ (.A0(reg1[29]),
    .A1(wdata_latched[29]),
    .S(_043_),
    .X(_008_[29]));
 sky130_fd_sc_hd__mux2_1 _315_ (.A0(reg1[30]),
    .A1(wdata_latched[30]),
    .S(_043_),
    .X(_008_[30]));
 sky130_fd_sc_hd__mux2_1 _316_ (.A0(reg1[31]),
    .A1(wdata_latched[31]),
    .S(_043_),
    .X(_008_[31]));
 sky130_fd_sc_hd__nor2_1 _317_ (.A(awaddr_latched[2]),
    .B(awaddr_latched[3]),
    .Y(_044_));
 sky130_fd_sc_hd__nand3_1 _318_ (.A(wstrb_latched[0]),
    .B(_020_),
    .C(_044_),
    .Y(_045_));
 sky130_fd_sc_hd__mux2_1 _319_ (.A0(wdata_latched[0]),
    .A1(reg0[0]),
    .S(_045_),
    .X(_007_[0]));
 sky130_fd_sc_hd__mux2_1 _320_ (.A0(wdata_latched[1]),
    .A1(reg0[1]),
    .S(_045_),
    .X(_007_[1]));
 sky130_fd_sc_hd__mux2_1 _321_ (.A0(wdata_latched[2]),
    .A1(reg0[2]),
    .S(_045_),
    .X(_007_[2]));
 sky130_fd_sc_hd__mux2_1 _322_ (.A0(wdata_latched[3]),
    .A1(reg0[3]),
    .S(_045_),
    .X(_007_[3]));
 sky130_fd_sc_hd__mux2_1 _323_ (.A0(wdata_latched[4]),
    .A1(reg0[4]),
    .S(_045_),
    .X(_007_[4]));
 sky130_fd_sc_hd__mux2_1 _324_ (.A0(wdata_latched[5]),
    .A1(reg0[5]),
    .S(_045_),
    .X(_007_[5]));
 sky130_fd_sc_hd__mux2_1 _325_ (.A0(wdata_latched[6]),
    .A1(reg0[6]),
    .S(_045_),
    .X(_007_[6]));
 sky130_fd_sc_hd__mux2_1 _326_ (.A0(wdata_latched[7]),
    .A1(reg0[7]),
    .S(_045_),
    .X(_007_[7]));
 sky130_fd_sc_hd__nand3_1 _327_ (.A(wstrb_latched[1]),
    .B(_020_),
    .C(_044_),
    .Y(_046_));
 sky130_fd_sc_hd__mux2_1 _328_ (.A0(wdata_latched[8]),
    .A1(reg0[8]),
    .S(_046_),
    .X(_007_[8]));
 sky130_fd_sc_hd__mux2_1 _329_ (.A0(wdata_latched[9]),
    .A1(reg0[9]),
    .S(_046_),
    .X(_007_[9]));
 sky130_fd_sc_hd__mux2_1 _330_ (.A0(wdata_latched[10]),
    .A1(reg0[10]),
    .S(_046_),
    .X(_007_[10]));
 sky130_fd_sc_hd__mux2_1 _331_ (.A0(wdata_latched[11]),
    .A1(reg0[11]),
    .S(_046_),
    .X(_007_[11]));
 sky130_fd_sc_hd__mux2_1 _332_ (.A0(wdata_latched[12]),
    .A1(reg0[12]),
    .S(_046_),
    .X(_007_[12]));
 sky130_fd_sc_hd__mux2_1 _333_ (.A0(wdata_latched[13]),
    .A1(reg0[13]),
    .S(_046_),
    .X(_007_[13]));
 sky130_fd_sc_hd__mux2_1 _334_ (.A0(wdata_latched[14]),
    .A1(reg0[14]),
    .S(_046_),
    .X(_007_[14]));
 sky130_fd_sc_hd__mux2_1 _335_ (.A0(wdata_latched[15]),
    .A1(reg0[15]),
    .S(_046_),
    .X(_007_[15]));
 sky130_fd_sc_hd__nand3_1 _336_ (.A(wstrb_latched[2]),
    .B(_020_),
    .C(_044_),
    .Y(_047_));
 sky130_fd_sc_hd__mux2_1 _337_ (.A0(wdata_latched[16]),
    .A1(reg0[16]),
    .S(_047_),
    .X(_007_[16]));
 sky130_fd_sc_hd__mux2_1 _338_ (.A0(wdata_latched[17]),
    .A1(reg0[17]),
    .S(_047_),
    .X(_007_[17]));
 sky130_fd_sc_hd__mux2_1 _339_ (.A0(wdata_latched[18]),
    .A1(reg0[18]),
    .S(_047_),
    .X(_007_[18]));
 sky130_fd_sc_hd__mux2_1 _340_ (.A0(wdata_latched[19]),
    .A1(reg0[19]),
    .S(_047_),
    .X(_007_[19]));
 sky130_fd_sc_hd__mux2_1 _341_ (.A0(wdata_latched[20]),
    .A1(reg0[20]),
    .S(_047_),
    .X(_007_[20]));
 sky130_fd_sc_hd__mux2_1 _342_ (.A0(wdata_latched[21]),
    .A1(reg0[21]),
    .S(_047_),
    .X(_007_[21]));
 sky130_fd_sc_hd__mux2_1 _343_ (.A0(wdata_latched[22]),
    .A1(reg0[22]),
    .S(_047_),
    .X(_007_[22]));
 sky130_fd_sc_hd__mux2_1 _344_ (.A0(wdata_latched[23]),
    .A1(reg0[23]),
    .S(_047_),
    .X(_007_[23]));
 sky130_fd_sc_hd__nand3_1 _345_ (.A(wstrb_latched[3]),
    .B(_020_),
    .C(_044_),
    .Y(_048_));
 sky130_fd_sc_hd__mux2_1 _346_ (.A0(wdata_latched[24]),
    .A1(reg0[24]),
    .S(_048_),
    .X(_007_[24]));
 sky130_fd_sc_hd__mux2_1 _347_ (.A0(wdata_latched[25]),
    .A1(reg0[25]),
    .S(_048_),
    .X(_007_[25]));
 sky130_fd_sc_hd__mux2_1 _348_ (.A0(wdata_latched[26]),
    .A1(reg0[26]),
    .S(_048_),
    .X(_007_[26]));
 sky130_fd_sc_hd__mux2_1 _349_ (.A0(wdata_latched[27]),
    .A1(reg0[27]),
    .S(_048_),
    .X(_007_[27]));
 sky130_fd_sc_hd__mux2_1 _350_ (.A0(wdata_latched[28]),
    .A1(reg0[28]),
    .S(_048_),
    .X(_007_[28]));
 sky130_fd_sc_hd__mux2_1 _351_ (.A0(wdata_latched[29]),
    .A1(reg0[29]),
    .S(_048_),
    .X(_007_[29]));
 sky130_fd_sc_hd__mux2_1 _352_ (.A0(wdata_latched[30]),
    .A1(reg0[30]),
    .S(_048_),
    .X(_007_[30]));
 sky130_fd_sc_hd__mux2_1 _353_ (.A0(wdata_latched[31]),
    .A1(reg0[31]),
    .S(_048_),
    .X(_007_[31]));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _354_ (.A(bresp[0]),
    .SLEEP(_020_),
    .X(_004_[0]));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _355_ (.A(bresp[1]),
    .SLEEP(_020_),
    .X(_004_[1]));
 sky130_fd_sc_hd__nand2_1 _356_ (.A(bvalid),
    .B(bready),
    .Y(_049_));
 sky130_fd_sc_hd__o21ai_0 _357_ (.A1(_017_),
    .A2(wvalid),
    .B1(_049_),
    .Y(_015_));
 sky130_fd_sc_hd__o21ai_0 _358_ (.A1(_018_),
    .A2(awvalid),
    .B1(_049_),
    .Y(_003_));
 sky130_fd_sc_hd__and2_0 _359_ (.A(arready),
    .B(arvalid),
    .X(_050_));
 sky130_fd_sc_hd__nand2_1 _360_ (.A(arready),
    .B(arvalid),
    .Y(_051_));
 sky130_fd_sc_hd__and2_0 _361_ (.A(rresp[0]),
    .B(_051_),
    .X(_011_[0]));
 sky130_fd_sc_hd__and2_0 _362_ (.A(rresp[1]),
    .B(_051_),
    .X(_011_[1]));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _363_ (.A(araddr[3]),
    .SLEEP(araddr[2]),
    .X(_052_));
 sky130_fd_sc_hd__nor2_1 _364_ (.A(araddr[2]),
    .B(araddr[3]),
    .Y(_053_));
 sky130_fd_sc_hd__and2_0 _365_ (.A(araddr[2]),
    .B(araddr[3]),
    .X(_054_));
 sky130_fd_sc_hd__lpflow_isobufsrc_1 _366_ (.A(araddr[2]),
    .SLEEP(araddr[3]),
    .X(_055_));
 sky130_fd_sc_hd__a22oi_1 _367_ (.A1(reg0[0]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[0]),
    .Y(_056_));
 sky130_fd_sc_hd__a221oi_1 _368_ (.A1(reg2[0]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[0]),
    .Y(_057_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _369_ (.A(rdata[0]),
    .B(_050_),
    .Y(_058_));
 sky130_fd_sc_hd__a21oi_1 _370_ (.A1(_056_),
    .A2(_057_),
    .B1(_058_),
    .Y(_006_[0]));
 sky130_fd_sc_hd__nor2_1 _371_ (.A(rdata[1]),
    .B(_050_),
    .Y(_059_));
 sky130_fd_sc_hd__a21oi_1 _372_ (.A1(reg2[1]),
    .A2(_052_),
    .B1(_051_),
    .Y(_060_));
 sky130_fd_sc_hd__a222oi_1 _373_ (.A2(_054_),
    .B1(_055_),
    .B2(reg1[1]),
    .C1(reg0[1]),
    .C2(_053_),
    .Y(_061_),
    .A1(reg3[1]));
 sky130_fd_sc_hd__a21oi_1 _374_ (.A1(_060_),
    .A2(_061_),
    .B1(_059_),
    .Y(_006_[1]));
 sky130_fd_sc_hd__nor2_1 _375_ (.A(rdata[2]),
    .B(_050_),
    .Y(_062_));
 sky130_fd_sc_hd__a21oi_1 _376_ (.A1(reg2[2]),
    .A2(_052_),
    .B1(_051_),
    .Y(_063_));
 sky130_fd_sc_hd__a222oi_1 _377_ (.A2(_054_),
    .B1(_055_),
    .B2(reg1[2]),
    .C1(reg0[2]),
    .C2(_053_),
    .Y(_064_),
    .A1(reg3[2]));
 sky130_fd_sc_hd__a21oi_1 _378_ (.A1(_063_),
    .A2(_064_),
    .B1(_062_),
    .Y(_006_[2]));
 sky130_fd_sc_hd__a22oi_1 _379_ (.A1(reg0[3]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[3]),
    .Y(_065_));
 sky130_fd_sc_hd__a221oi_1 _380_ (.A1(reg2[3]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[3]),
    .Y(_066_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _381_ (.A(rdata[3]),
    .B(_050_),
    .Y(_067_));
 sky130_fd_sc_hd__a21oi_1 _382_ (.A1(_065_),
    .A2(_066_),
    .B1(_067_),
    .Y(_006_[3]));
 sky130_fd_sc_hd__a22oi_1 _383_ (.A1(reg0[4]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[4]),
    .Y(_068_));
 sky130_fd_sc_hd__a221oi_1 _384_ (.A1(reg2[4]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[4]),
    .Y(_069_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _385_ (.A(rdata[4]),
    .B(_050_),
    .Y(_070_));
 sky130_fd_sc_hd__a21oi_1 _386_ (.A1(_068_),
    .A2(_069_),
    .B1(_070_),
    .Y(_006_[4]));
 sky130_fd_sc_hd__nor2_1 _387_ (.A(rdata[5]),
    .B(_050_),
    .Y(_071_));
 sky130_fd_sc_hd__a21oi_1 _388_ (.A1(reg2[5]),
    .A2(_052_),
    .B1(_051_),
    .Y(_072_));
 sky130_fd_sc_hd__a222oi_1 _389_ (.A2(_054_),
    .B1(_055_),
    .B2(reg1[5]),
    .C1(reg0[5]),
    .C2(_053_),
    .Y(_073_),
    .A1(reg3[5]));
 sky130_fd_sc_hd__a21oi_1 _390_ (.A1(_072_),
    .A2(_073_),
    .B1(_071_),
    .Y(_006_[5]));
 sky130_fd_sc_hd__nor2_1 _391_ (.A(rdata[6]),
    .B(_050_),
    .Y(_074_));
 sky130_fd_sc_hd__a21oi_1 _392_ (.A1(reg2[6]),
    .A2(_052_),
    .B1(_051_),
    .Y(_075_));
 sky130_fd_sc_hd__a222oi_1 _393_ (.A2(_054_),
    .B1(_055_),
    .B2(reg1[6]),
    .C1(reg0[6]),
    .C2(_053_),
    .Y(_076_),
    .A1(reg3[6]));
 sky130_fd_sc_hd__a21oi_1 _394_ (.A1(_075_),
    .A2(_076_),
    .B1(_074_),
    .Y(_006_[6]));
 sky130_fd_sc_hd__a22oi_1 _395_ (.A1(reg0[7]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[7]),
    .Y(_077_));
 sky130_fd_sc_hd__a221oi_1 _396_ (.A1(reg2[7]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[7]),
    .Y(_078_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _397_ (.A(rdata[7]),
    .B(_050_),
    .Y(_079_));
 sky130_fd_sc_hd__a21oi_1 _398_ (.A1(_077_),
    .A2(_078_),
    .B1(_079_),
    .Y(_006_[7]));
 sky130_fd_sc_hd__a22oi_1 _399_ (.A1(reg2[8]),
    .A2(_052_),
    .B1(_053_),
    .B2(reg0[8]),
    .Y(_080_));
 sky130_fd_sc_hd__a22oi_1 _400_ (.A1(reg3[8]),
    .A2(_054_),
    .B1(_055_),
    .B2(reg1[8]),
    .Y(_081_));
 sky130_fd_sc_hd__nor2_1 _401_ (.A(rdata[8]),
    .B(_050_),
    .Y(_082_));
 sky130_fd_sc_hd__a31oi_1 _402_ (.A1(_050_),
    .A2(_080_),
    .A3(_081_),
    .B1(_082_),
    .Y(_006_[8]));
 sky130_fd_sc_hd__a22oi_1 _403_ (.A1(reg0[9]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[9]),
    .Y(_083_));
 sky130_fd_sc_hd__a221oi_1 _404_ (.A1(reg2[9]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[9]),
    .Y(_084_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _405_ (.A(rdata[9]),
    .B(_050_),
    .Y(_085_));
 sky130_fd_sc_hd__a21oi_1 _406_ (.A1(_083_),
    .A2(_084_),
    .B1(_085_),
    .Y(_006_[9]));
 sky130_fd_sc_hd__a22oi_1 _407_ (.A1(reg0[10]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[10]),
    .Y(_086_));
 sky130_fd_sc_hd__a221oi_1 _408_ (.A1(reg2[10]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[10]),
    .Y(_087_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _409_ (.A(rdata[10]),
    .B(_050_),
    .Y(_088_));
 sky130_fd_sc_hd__a21oi_1 _410_ (.A1(_086_),
    .A2(_087_),
    .B1(_088_),
    .Y(_006_[10]));
 sky130_fd_sc_hd__a22oi_1 _411_ (.A1(reg0[11]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[11]),
    .Y(_089_));
 sky130_fd_sc_hd__a221oi_1 _412_ (.A1(reg2[11]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[11]),
    .Y(_090_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _413_ (.A(rdata[11]),
    .B(_050_),
    .Y(_091_));
 sky130_fd_sc_hd__a21oi_1 _414_ (.A1(_089_),
    .A2(_090_),
    .B1(_091_),
    .Y(_006_[11]));
 sky130_fd_sc_hd__a22oi_1 _415_ (.A1(reg2[12]),
    .A2(_052_),
    .B1(_053_),
    .B2(reg0[12]),
    .Y(_092_));
 sky130_fd_sc_hd__a22oi_1 _416_ (.A1(reg3[12]),
    .A2(_054_),
    .B1(_055_),
    .B2(reg1[12]),
    .Y(_093_));
 sky130_fd_sc_hd__nor2_1 _417_ (.A(rdata[12]),
    .B(_050_),
    .Y(_094_));
 sky130_fd_sc_hd__a31oi_1 _418_ (.A1(_050_),
    .A2(_092_),
    .A3(_093_),
    .B1(_094_),
    .Y(_006_[12]));
 sky130_fd_sc_hd__a22oi_1 _419_ (.A1(reg0[13]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[13]),
    .Y(_095_));
 sky130_fd_sc_hd__a221oi_1 _420_ (.A1(reg2[13]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[13]),
    .Y(_096_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _421_ (.A(rdata[13]),
    .B(_050_),
    .Y(_097_));
 sky130_fd_sc_hd__a21oi_1 _422_ (.A1(_095_),
    .A2(_096_),
    .B1(_097_),
    .Y(_006_[13]));
 sky130_fd_sc_hd__a22oi_1 _423_ (.A1(reg0[14]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[14]),
    .Y(_098_));
 sky130_fd_sc_hd__a221oi_1 _424_ (.A1(reg2[14]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[14]),
    .Y(_099_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _425_ (.A(rdata[14]),
    .B(_050_),
    .Y(_100_));
 sky130_fd_sc_hd__a21oi_1 _426_ (.A1(_098_),
    .A2(_099_),
    .B1(_100_),
    .Y(_006_[14]));
 sky130_fd_sc_hd__nor2_1 _427_ (.A(rdata[15]),
    .B(_050_),
    .Y(_101_));
 sky130_fd_sc_hd__a21oi_1 _428_ (.A1(reg2[15]),
    .A2(_052_),
    .B1(_051_),
    .Y(_102_));
 sky130_fd_sc_hd__a222oi_1 _429_ (.A2(_054_),
    .B1(_055_),
    .B2(reg1[15]),
    .C1(reg0[15]),
    .C2(_053_),
    .Y(_103_),
    .A1(reg3[15]));
 sky130_fd_sc_hd__a21oi_1 _430_ (.A1(_102_),
    .A2(_103_),
    .B1(_101_),
    .Y(_006_[15]));
 sky130_fd_sc_hd__a22oi_1 _431_ (.A1(reg0[16]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[16]),
    .Y(_104_));
 sky130_fd_sc_hd__a221oi_1 _432_ (.A1(reg2[16]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[16]),
    .Y(_105_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _433_ (.A(rdata[16]),
    .B(_050_),
    .Y(_106_));
 sky130_fd_sc_hd__a21oi_1 _434_ (.A1(_104_),
    .A2(_105_),
    .B1(_106_),
    .Y(_006_[16]));
 sky130_fd_sc_hd__a22oi_1 _435_ (.A1(reg0[17]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[17]),
    .Y(_107_));
 sky130_fd_sc_hd__a221oi_1 _436_ (.A1(reg2[17]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[17]),
    .Y(_108_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _437_ (.A(rdata[17]),
    .B(_050_),
    .Y(_109_));
 sky130_fd_sc_hd__a21oi_1 _438_ (.A1(_107_),
    .A2(_108_),
    .B1(_109_),
    .Y(_006_[17]));
 sky130_fd_sc_hd__a22oi_1 _439_ (.A1(reg0[18]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[18]),
    .Y(_110_));
 sky130_fd_sc_hd__a221oi_1 _440_ (.A1(reg2[18]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[18]),
    .Y(_111_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _441_ (.A(rdata[18]),
    .B(_050_),
    .Y(_112_));
 sky130_fd_sc_hd__a21oi_1 _442_ (.A1(_110_),
    .A2(_111_),
    .B1(_112_),
    .Y(_006_[18]));
 sky130_fd_sc_hd__a22oi_1 _443_ (.A1(reg0[19]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[19]),
    .Y(_113_));
 sky130_fd_sc_hd__a221oi_1 _444_ (.A1(reg2[19]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[19]),
    .Y(_114_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _445_ (.A(rdata[19]),
    .B(_050_),
    .Y(_115_));
 sky130_fd_sc_hd__a21oi_1 _446_ (.A1(_113_),
    .A2(_114_),
    .B1(_115_),
    .Y(_006_[19]));
 sky130_fd_sc_hd__a22oi_1 _447_ (.A1(reg0[20]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[20]),
    .Y(_116_));
 sky130_fd_sc_hd__a221oi_1 _448_ (.A1(reg2[20]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[20]),
    .Y(_117_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _449_ (.A(rdata[20]),
    .B(_050_),
    .Y(_118_));
 sky130_fd_sc_hd__a21oi_1 _450_ (.A1(_116_),
    .A2(_117_),
    .B1(_118_),
    .Y(_006_[20]));
 sky130_fd_sc_hd__a22oi_1 _451_ (.A1(reg0[21]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[21]),
    .Y(_119_));
 sky130_fd_sc_hd__a221oi_1 _452_ (.A1(reg2[21]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[21]),
    .Y(_120_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _453_ (.A(rdata[21]),
    .B(_050_),
    .Y(_121_));
 sky130_fd_sc_hd__a21oi_1 _454_ (.A1(_119_),
    .A2(_120_),
    .B1(_121_),
    .Y(_006_[21]));
 sky130_fd_sc_hd__a22oi_1 _455_ (.A1(reg0[22]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[22]),
    .Y(_122_));
 sky130_fd_sc_hd__a221oi_1 _456_ (.A1(reg2[22]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[22]),
    .Y(_123_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _457_ (.A(rdata[22]),
    .B(_050_),
    .Y(_124_));
 sky130_fd_sc_hd__a21oi_1 _458_ (.A1(_122_),
    .A2(_123_),
    .B1(_124_),
    .Y(_006_[22]));
 sky130_fd_sc_hd__nor2_1 _459_ (.A(rdata[23]),
    .B(_050_),
    .Y(_125_));
 sky130_fd_sc_hd__a21oi_1 _460_ (.A1(reg2[23]),
    .A2(_052_),
    .B1(_051_),
    .Y(_126_));
 sky130_fd_sc_hd__a222oi_1 _461_ (.A2(_054_),
    .B1(_055_),
    .B2(reg1[23]),
    .C1(reg0[23]),
    .C2(_053_),
    .Y(_127_),
    .A1(reg3[23]));
 sky130_fd_sc_hd__a21oi_1 _462_ (.A1(_126_),
    .A2(_127_),
    .B1(_125_),
    .Y(_006_[23]));
 sky130_fd_sc_hd__a22oi_1 _463_ (.A1(reg2[24]),
    .A2(_052_),
    .B1(_054_),
    .B2(reg3[24]),
    .Y(_128_));
 sky130_fd_sc_hd__a22oi_1 _464_ (.A1(reg0[24]),
    .A2(_053_),
    .B1(_055_),
    .B2(reg1[24]),
    .Y(_129_));
 sky130_fd_sc_hd__nor2_1 _465_ (.A(rdata[24]),
    .B(_050_),
    .Y(_130_));
 sky130_fd_sc_hd__a31oi_1 _466_ (.A1(_050_),
    .A2(_128_),
    .A3(_129_),
    .B1(_130_),
    .Y(_006_[24]));
 sky130_fd_sc_hd__a22oi_1 _467_ (.A1(reg0[25]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[25]),
    .Y(_131_));
 sky130_fd_sc_hd__a221oi_1 _468_ (.A1(reg2[25]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[25]),
    .Y(_132_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _469_ (.A(rdata[25]),
    .B(_050_),
    .Y(_133_));
 sky130_fd_sc_hd__a21oi_1 _470_ (.A1(_131_),
    .A2(_132_),
    .B1(_133_),
    .Y(_006_[25]));
 sky130_fd_sc_hd__a22oi_1 _471_ (.A1(reg0[26]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[26]),
    .Y(_134_));
 sky130_fd_sc_hd__a221oi_1 _472_ (.A1(reg2[26]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[26]),
    .Y(_135_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _473_ (.A(rdata[26]),
    .B(_050_),
    .Y(_136_));
 sky130_fd_sc_hd__a21oi_1 _474_ (.A1(_134_),
    .A2(_135_),
    .B1(_136_),
    .Y(_006_[26]));
 sky130_fd_sc_hd__a22oi_1 _475_ (.A1(reg2[27]),
    .A2(_052_),
    .B1(_054_),
    .B2(reg3[27]),
    .Y(_137_));
 sky130_fd_sc_hd__a22oi_1 _476_ (.A1(reg0[27]),
    .A2(_053_),
    .B1(_055_),
    .B2(reg1[27]),
    .Y(_138_));
 sky130_fd_sc_hd__nor2_1 _477_ (.A(rdata[27]),
    .B(_050_),
    .Y(_139_));
 sky130_fd_sc_hd__a31oi_1 _478_ (.A1(_050_),
    .A2(_137_),
    .A3(_138_),
    .B1(_139_),
    .Y(_006_[27]));
 sky130_fd_sc_hd__a22oi_1 _479_ (.A1(reg0[28]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[28]),
    .Y(_140_));
 sky130_fd_sc_hd__a221oi_1 _480_ (.A1(reg2[28]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[28]),
    .Y(_141_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _481_ (.A(rdata[28]),
    .B(_050_),
    .Y(_142_));
 sky130_fd_sc_hd__a21oi_1 _482_ (.A1(_140_),
    .A2(_141_),
    .B1(_142_),
    .Y(_006_[28]));
 sky130_fd_sc_hd__a22oi_1 _483_ (.A1(reg0[29]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[29]),
    .Y(_143_));
 sky130_fd_sc_hd__a221oi_1 _484_ (.A1(reg2[29]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[29]),
    .Y(_144_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _485_ (.A(rdata[29]),
    .B(_050_),
    .Y(_145_));
 sky130_fd_sc_hd__a21oi_1 _486_ (.A1(_143_),
    .A2(_144_),
    .B1(_145_),
    .Y(_006_[29]));
 sky130_fd_sc_hd__nor2_1 _487_ (.A(rdata[30]),
    .B(_050_),
    .Y(_146_));
 sky130_fd_sc_hd__a21oi_1 _488_ (.A1(reg2[30]),
    .A2(_052_),
    .B1(_051_),
    .Y(_147_));
 sky130_fd_sc_hd__a222oi_1 _489_ (.A2(_054_),
    .B1(_055_),
    .B2(reg1[30]),
    .C1(reg0[30]),
    .C2(_053_),
    .Y(_148_),
    .A1(reg3[30]));
 sky130_fd_sc_hd__a21oi_1 _490_ (.A1(_147_),
    .A2(_148_),
    .B1(_146_),
    .Y(_006_[30]));
 sky130_fd_sc_hd__a22oi_1 _491_ (.A1(reg0[31]),
    .A2(_053_),
    .B1(_054_),
    .B2(reg3[31]),
    .Y(_149_));
 sky130_fd_sc_hd__a221oi_1 _492_ (.A1(reg2[31]),
    .A2(_052_),
    .B1(_055_),
    .B2(reg1[31]),
    .Y(_150_),
    .C1(_051_));
 sky130_fd_sc_hd__nor2_1 _493_ (.A(rdata[31]),
    .B(_050_),
    .Y(_151_));
 sky130_fd_sc_hd__a21oi_1 _494_ (.A1(_149_),
    .A2(_150_),
    .B1(_151_),
    .Y(_006_[31]));
 sky130_fd_sc_hd__a21oi_1 _495_ (.A1(rready),
    .A2(rvalid),
    .B1(arready),
    .Y(_152_));
 sky130_fd_sc_hd__nor2_1 _496_ (.A(_050_),
    .B(_152_),
    .Y(_000_));
 sky130_fd_sc_hd__a21oi_1 _497_ (.A1(aw_done),
    .A2(w_done),
    .B1(bvalid),
    .Y(_153_));
 sky130_fd_sc_hd__a21oi_1 _498_ (.A1(bvalid),
    .A2(bready),
    .B1(_153_),
    .Y(_005_));
 sky130_fd_sc_hd__o21ai_0 _499_ (.A1(rready),
    .A2(_019_),
    .B1(_051_),
    .Y(_012_));
 sky130_fd_sc_hd__dfstp_2 _500_ (.CLK(clknet_4_8_0_aclk),
    .D(_000_),
    .SET_B(aresetn),
    .Q(arready));
 sky130_fd_sc_hd__dfrtp_1 _501_ (.CLK(clknet_4_13_0_aclk),
    .D(_006_[0]),
    .RESET_B(aresetn),
    .Q(rdata[0]));
 sky130_fd_sc_hd__dfrtp_1 _502_ (.CLK(clknet_4_14_0_aclk),
    .D(_006_[1]),
    .RESET_B(aresetn),
    .Q(rdata[1]));
 sky130_fd_sc_hd__dfrtp_1 _503_ (.CLK(clknet_4_14_0_aclk),
    .D(_006_[2]),
    .RESET_B(aresetn),
    .Q(rdata[2]));
 sky130_fd_sc_hd__dfrtp_1 _504_ (.CLK(clknet_4_7_0_aclk),
    .D(_006_[3]),
    .RESET_B(aresetn),
    .Q(rdata[3]));
 sky130_fd_sc_hd__dfrtp_1 _505_ (.CLK(clknet_4_15_0_aclk),
    .D(_006_[4]),
    .RESET_B(aresetn),
    .Q(rdata[4]));
 sky130_fd_sc_hd__dfrtp_1 _506_ (.CLK(clknet_4_11_0_aclk),
    .D(_006_[5]),
    .RESET_B(aresetn),
    .Q(rdata[5]));
 sky130_fd_sc_hd__dfrtp_1 _507_ (.CLK(clknet_4_15_0_aclk),
    .D(_006_[6]),
    .RESET_B(aresetn),
    .Q(rdata[6]));
 sky130_fd_sc_hd__dfrtp_1 _508_ (.CLK(clknet_4_6_0_aclk),
    .D(_006_[7]),
    .RESET_B(aresetn),
    .Q(rdata[7]));
 sky130_fd_sc_hd__dfrtp_1 _509_ (.CLK(clknet_4_9_0_aclk),
    .D(_006_[8]),
    .RESET_B(aresetn),
    .Q(rdata[8]));
 sky130_fd_sc_hd__dfrtp_1 _510_ (.CLK(clknet_4_11_0_aclk),
    .D(_006_[9]),
    .RESET_B(aresetn),
    .Q(rdata[9]));
 sky130_fd_sc_hd__dfrtp_1 _511_ (.CLK(clknet_4_12_0_aclk),
    .D(_006_[10]),
    .RESET_B(aresetn),
    .Q(rdata[10]));
 sky130_fd_sc_hd__dfrtp_1 _512_ (.CLK(clknet_4_10_0_aclk),
    .D(_006_[11]),
    .RESET_B(aresetn),
    .Q(rdata[11]));
 sky130_fd_sc_hd__dfrtp_1 _513_ (.CLK(clknet_4_14_0_aclk),
    .D(_006_[12]),
    .RESET_B(aresetn),
    .Q(rdata[12]));
 sky130_fd_sc_hd__dfrtp_1 _514_ (.CLK(clknet_4_10_0_aclk),
    .D(_006_[13]),
    .RESET_B(aresetn),
    .Q(rdata[13]));
 sky130_fd_sc_hd__dfrtp_1 _515_ (.CLK(clknet_4_6_0_aclk),
    .D(_006_[14]),
    .RESET_B(aresetn),
    .Q(rdata[14]));
 sky130_fd_sc_hd__dfrtp_1 _516_ (.CLK(clknet_4_8_0_aclk),
    .D(_006_[15]),
    .RESET_B(aresetn),
    .Q(rdata[15]));
 sky130_fd_sc_hd__dfrtp_1 _517_ (.CLK(clknet_4_4_0_aclk),
    .D(_006_[16]),
    .RESET_B(aresetn),
    .Q(rdata[16]));
 sky130_fd_sc_hd__dfrtp_1 _518_ (.CLK(clknet_4_4_0_aclk),
    .D(_006_[17]),
    .RESET_B(aresetn),
    .Q(rdata[17]));
 sky130_fd_sc_hd__dfrtp_1 _519_ (.CLK(clknet_4_7_0_aclk),
    .D(_006_[18]),
    .RESET_B(aresetn),
    .Q(rdata[18]));
 sky130_fd_sc_hd__dfrtp_1 _520_ (.CLK(clknet_4_7_0_aclk),
    .D(_006_[19]),
    .RESET_B(aresetn),
    .Q(rdata[19]));
 sky130_fd_sc_hd__dfrtp_1 _521_ (.CLK(clknet_4_13_0_aclk),
    .D(_006_[20]),
    .RESET_B(aresetn),
    .Q(rdata[20]));
 sky130_fd_sc_hd__dfrtp_1 _522_ (.CLK(clknet_4_5_0_aclk),
    .D(_006_[21]),
    .RESET_B(aresetn),
    .Q(rdata[21]));
 sky130_fd_sc_hd__dfrtp_1 _523_ (.CLK(clknet_4_5_0_aclk),
    .D(_006_[22]),
    .RESET_B(aresetn),
    .Q(rdata[22]));
 sky130_fd_sc_hd__dfrtp_1 _524_ (.CLK(clknet_4_4_0_aclk),
    .D(_006_[23]),
    .RESET_B(aresetn),
    .Q(rdata[23]));
 sky130_fd_sc_hd__dfrtp_1 _525_ (.CLK(clknet_4_1_0_aclk),
    .D(_006_[24]),
    .RESET_B(aresetn),
    .Q(rdata[24]));
 sky130_fd_sc_hd__dfrtp_1 _526_ (.CLK(clknet_4_6_0_aclk),
    .D(_006_[25]),
    .RESET_B(aresetn),
    .Q(rdata[25]));
 sky130_fd_sc_hd__dfrtp_1 _527_ (.CLK(clknet_4_0_0_aclk),
    .D(_006_[26]),
    .RESET_B(aresetn),
    .Q(rdata[26]));
 sky130_fd_sc_hd__dfrtp_1 _528_ (.CLK(clknet_4_3_0_aclk),
    .D(_006_[27]),
    .RESET_B(aresetn),
    .Q(rdata[27]));
 sky130_fd_sc_hd__dfrtp_1 _529_ (.CLK(clknet_4_0_0_aclk),
    .D(_006_[28]),
    .RESET_B(aresetn),
    .Q(rdata[28]));
 sky130_fd_sc_hd__dfrtp_1 _530_ (.CLK(clknet_4_2_0_aclk),
    .D(_006_[29]),
    .RESET_B(aresetn),
    .Q(rdata[29]));
 sky130_fd_sc_hd__dfrtp_1 _531_ (.CLK(clknet_4_6_0_aclk),
    .D(_006_[30]),
    .RESET_B(aresetn),
    .Q(rdata[30]));
 sky130_fd_sc_hd__dfrtp_1 _532_ (.CLK(clknet_4_0_0_aclk),
    .D(_006_[31]),
    .RESET_B(aresetn),
    .Q(rdata[31]));
 sky130_fd_sc_hd__dfrtp_1 _533_ (.CLK(clknet_4_0_0_aclk),
    .D(_011_[0]),
    .RESET_B(aresetn),
    .Q(rresp[0]));
 sky130_fd_sc_hd__dfrtp_1 _534_ (.CLK(clknet_4_10_0_aclk),
    .D(_011_[1]),
    .RESET_B(aresetn),
    .Q(rresp[1]));
 sky130_fd_sc_hd__dfrtp_1 _535_ (.CLK(clknet_4_8_0_aclk),
    .D(_012_),
    .RESET_B(aresetn),
    .Q(rvalid));
 sky130_fd_sc_hd__dfstp_2 _536_ (.CLK(clknet_4_2_0_aclk),
    .D(_003_),
    .SET_B(aresetn),
    .Q(awready));
 sky130_fd_sc_hd__dfstp_2 _537_ (.CLK(clknet_4_2_0_aclk),
    .D(_015_),
    .SET_B(aresetn),
    .Q(wready));
 sky130_fd_sc_hd__dfrtp_1 _538_ (.CLK(clknet_4_2_0_aclk),
    .D(_004_[0]),
    .RESET_B(aresetn),
    .Q(bresp[0]));
 sky130_fd_sc_hd__dfrtp_1 _539_ (.CLK(clknet_4_8_0_aclk),
    .D(_004_[1]),
    .RESET_B(aresetn),
    .Q(bresp[1]));
 sky130_fd_sc_hd__dfrtp_1 _540_ (.CLK(clknet_4_2_0_aclk),
    .D(_005_),
    .RESET_B(aresetn),
    .Q(bvalid));
 sky130_fd_sc_hd__dfrtp_1 _541_ (.CLK(clknet_4_13_0_aclk),
    .D(_007_[0]),
    .RESET_B(aresetn),
    .Q(reg0[0]));
 sky130_fd_sc_hd__dfrtp_1 _542_ (.CLK(clknet_4_14_0_aclk),
    .D(_007_[1]),
    .RESET_B(aresetn),
    .Q(reg0[1]));
 sky130_fd_sc_hd__dfrtp_1 _543_ (.CLK(clknet_4_15_0_aclk),
    .D(_007_[2]),
    .RESET_B(aresetn),
    .Q(reg0[2]));
 sky130_fd_sc_hd__dfrtp_1 _544_ (.CLK(clknet_4_7_0_aclk),
    .D(_007_[3]),
    .RESET_B(aresetn),
    .Q(reg0[3]));
 sky130_fd_sc_hd__dfrtp_1 _545_ (.CLK(clknet_4_15_0_aclk),
    .D(_007_[4]),
    .RESET_B(aresetn),
    .Q(reg0[4]));
 sky130_fd_sc_hd__dfrtp_1 _546_ (.CLK(clknet_4_11_0_aclk),
    .D(_007_[5]),
    .RESET_B(aresetn),
    .Q(reg0[5]));
 sky130_fd_sc_hd__dfrtp_1 _547_ (.CLK(clknet_4_15_0_aclk),
    .D(_007_[6]),
    .RESET_B(aresetn),
    .Q(reg0[6]));
 sky130_fd_sc_hd__dfrtp_1 _548_ (.CLK(clknet_4_12_0_aclk),
    .D(_007_[7]),
    .RESET_B(aresetn),
    .Q(reg0[7]));
 sky130_fd_sc_hd__dfrtp_1 _549_ (.CLK(clknet_4_9_0_aclk),
    .D(_007_[8]),
    .RESET_B(aresetn),
    .Q(reg0[8]));
 sky130_fd_sc_hd__dfrtp_1 _550_ (.CLK(clknet_4_11_0_aclk),
    .D(_007_[9]),
    .RESET_B(aresetn),
    .Q(reg0[9]));
 sky130_fd_sc_hd__dfrtp_1 _551_ (.CLK(clknet_4_12_0_aclk),
    .D(_007_[10]),
    .RESET_B(aresetn),
    .Q(reg0[10]));
 sky130_fd_sc_hd__dfrtp_1 _552_ (.CLK(clknet_4_10_0_aclk),
    .D(_007_[11]),
    .RESET_B(aresetn),
    .Q(reg0[11]));
 sky130_fd_sc_hd__dfrtp_1 _553_ (.CLK(clknet_4_11_0_aclk),
    .D(_007_[12]),
    .RESET_B(aresetn),
    .Q(reg0[12]));
 sky130_fd_sc_hd__dfrtp_1 _554_ (.CLK(clknet_4_10_0_aclk),
    .D(_007_[13]),
    .RESET_B(aresetn),
    .Q(reg0[13]));
 sky130_fd_sc_hd__dfrtp_1 _555_ (.CLK(clknet_4_9_0_aclk),
    .D(_007_[14]),
    .RESET_B(aresetn),
    .Q(reg0[14]));
 sky130_fd_sc_hd__dfrtp_1 _556_ (.CLK(clknet_4_8_0_aclk),
    .D(_007_[15]),
    .RESET_B(aresetn),
    .Q(reg0[15]));
 sky130_fd_sc_hd__dfrtp_1 _557_ (.CLK(clknet_4_4_0_aclk),
    .D(_007_[16]),
    .RESET_B(aresetn),
    .Q(reg0[16]));
 sky130_fd_sc_hd__dfrtp_1 _558_ (.CLK(clknet_4_4_0_aclk),
    .D(_007_[17]),
    .RESET_B(aresetn),
    .Q(reg0[17]));
 sky130_fd_sc_hd__dfrtp_1 _559_ (.CLK(clknet_4_7_0_aclk),
    .D(_007_[18]),
    .RESET_B(aresetn),
    .Q(reg0[18]));
 sky130_fd_sc_hd__dfrtp_1 _560_ (.CLK(clknet_4_7_0_aclk),
    .D(_007_[19]),
    .RESET_B(aresetn),
    .Q(reg0[19]));
 sky130_fd_sc_hd__dfrtp_1 _561_ (.CLK(clknet_4_7_0_aclk),
    .D(_007_[20]),
    .RESET_B(aresetn),
    .Q(reg0[20]));
 sky130_fd_sc_hd__dfrtp_1 _562_ (.CLK(clknet_4_5_0_aclk),
    .D(_007_[21]),
    .RESET_B(aresetn),
    .Q(reg0[21]));
 sky130_fd_sc_hd__dfrtp_1 _563_ (.CLK(clknet_4_5_0_aclk),
    .D(_007_[22]),
    .RESET_B(aresetn),
    .Q(reg0[22]));
 sky130_fd_sc_hd__dfrtp_1 _564_ (.CLK(clknet_4_4_0_aclk),
    .D(_007_[23]),
    .RESET_B(aresetn),
    .Q(reg0[23]));
 sky130_fd_sc_hd__dfrtp_1 _565_ (.CLK(clknet_4_1_0_aclk),
    .D(_007_[24]),
    .RESET_B(aresetn),
    .Q(reg0[24]));
 sky130_fd_sc_hd__dfrtp_1 _566_ (.CLK(clknet_4_1_0_aclk),
    .D(_007_[25]),
    .RESET_B(aresetn),
    .Q(reg0[25]));
 sky130_fd_sc_hd__dfrtp_1 _567_ (.CLK(clknet_4_0_0_aclk),
    .D(_007_[26]),
    .RESET_B(aresetn),
    .Q(reg0[26]));
 sky130_fd_sc_hd__dfrtp_1 _568_ (.CLK(clknet_4_3_0_aclk),
    .D(_007_[27]),
    .RESET_B(aresetn),
    .Q(reg0[27]));
 sky130_fd_sc_hd__dfrtp_1 _569_ (.CLK(clknet_4_0_0_aclk),
    .D(_007_[28]),
    .RESET_B(aresetn),
    .Q(reg0[28]));
 sky130_fd_sc_hd__dfrtp_1 _570_ (.CLK(clknet_4_0_0_aclk),
    .D(_007_[29]),
    .RESET_B(aresetn),
    .Q(reg0[29]));
 sky130_fd_sc_hd__dfrtp_1 _571_ (.CLK(clknet_4_3_0_aclk),
    .D(_007_[30]),
    .RESET_B(aresetn),
    .Q(reg0[30]));
 sky130_fd_sc_hd__dfrtp_1 _572_ (.CLK(clknet_4_1_0_aclk),
    .D(_007_[31]),
    .RESET_B(aresetn),
    .Q(reg0[31]));
 sky130_fd_sc_hd__dfrtp_1 _573_ (.CLK(clknet_4_13_0_aclk),
    .D(_008_[0]),
    .RESET_B(aresetn),
    .Q(reg1[0]));
 sky130_fd_sc_hd__dfrtp_1 _574_ (.CLK(clknet_4_15_0_aclk),
    .D(_008_[1]),
    .RESET_B(aresetn),
    .Q(reg1[1]));
 sky130_fd_sc_hd__dfrtp_1 _575_ (.CLK(clknet_4_15_0_aclk),
    .D(_008_[2]),
    .RESET_B(aresetn),
    .Q(reg1[2]));
 sky130_fd_sc_hd__dfrtp_1 _576_ (.CLK(clknet_4_13_0_aclk),
    .D(_008_[3]),
    .RESET_B(aresetn),
    .Q(reg1[3]));
 sky130_fd_sc_hd__dfrtp_1 _577_ (.CLK(clknet_4_15_0_aclk),
    .D(_008_[4]),
    .RESET_B(aresetn),
    .Q(reg1[4]));
 sky130_fd_sc_hd__dfrtp_1 _578_ (.CLK(clknet_4_11_0_aclk),
    .D(_008_[5]),
    .RESET_B(aresetn),
    .Q(reg1[5]));
 sky130_fd_sc_hd__dfrtp_1 _579_ (.CLK(clknet_4_13_0_aclk),
    .D(_008_[6]),
    .RESET_B(aresetn),
    .Q(reg1[6]));
 sky130_fd_sc_hd__dfrtp_1 _580_ (.CLK(clknet_4_12_0_aclk),
    .D(_008_[7]),
    .RESET_B(aresetn),
    .Q(reg1[7]));
 sky130_fd_sc_hd__dfrtp_1 _581_ (.CLK(clknet_4_8_0_aclk),
    .D(_008_[8]),
    .RESET_B(aresetn),
    .Q(reg1[8]));
 sky130_fd_sc_hd__dfrtp_1 _582_ (.CLK(clknet_4_11_0_aclk),
    .D(_008_[9]),
    .RESET_B(aresetn),
    .Q(reg1[9]));
 sky130_fd_sc_hd__dfrtp_1 _583_ (.CLK(clknet_4_12_0_aclk),
    .D(_008_[10]),
    .RESET_B(aresetn),
    .Q(reg1[10]));
 sky130_fd_sc_hd__dfrtp_1 _584_ (.CLK(clknet_4_11_0_aclk),
    .D(_008_[11]),
    .RESET_B(aresetn),
    .Q(reg1[11]));
 sky130_fd_sc_hd__dfrtp_1 _585_ (.CLK(clknet_4_11_0_aclk),
    .D(_008_[12]),
    .RESET_B(aresetn),
    .Q(reg1[12]));
 sky130_fd_sc_hd__dfrtp_1 _586_ (.CLK(clknet_4_11_0_aclk),
    .D(_008_[13]),
    .RESET_B(aresetn),
    .Q(reg1[13]));
 sky130_fd_sc_hd__dfrtp_1 _587_ (.CLK(clknet_4_9_0_aclk),
    .D(_008_[14]),
    .RESET_B(aresetn),
    .Q(reg1[14]));
 sky130_fd_sc_hd__dfrtp_1 _588_ (.CLK(clknet_4_8_0_aclk),
    .D(_008_[15]),
    .RESET_B(aresetn),
    .Q(reg1[15]));
 sky130_fd_sc_hd__dfrtp_1 _589_ (.CLK(clknet_4_4_0_aclk),
    .D(_008_[16]),
    .RESET_B(aresetn),
    .Q(reg1[16]));
 sky130_fd_sc_hd__dfrtp_1 _590_ (.CLK(clknet_4_1_0_aclk),
    .D(_008_[17]),
    .RESET_B(aresetn),
    .Q(reg1[17]));
 sky130_fd_sc_hd__dfrtp_1 _591_ (.CLK(clknet_4_6_0_aclk),
    .D(_008_[18]),
    .RESET_B(aresetn),
    .Q(reg1[18]));
 sky130_fd_sc_hd__dfrtp_1 _592_ (.CLK(clknet_4_7_0_aclk),
    .D(_008_[19]),
    .RESET_B(aresetn),
    .Q(reg1[19]));
 sky130_fd_sc_hd__dfrtp_1 _593_ (.CLK(clknet_4_13_0_aclk),
    .D(_008_[20]),
    .RESET_B(aresetn),
    .Q(reg1[20]));
 sky130_fd_sc_hd__dfrtp_1 _594_ (.CLK(clknet_4_5_0_aclk),
    .D(_008_[21]),
    .RESET_B(aresetn),
    .Q(reg1[21]));
 sky130_fd_sc_hd__dfrtp_1 _595_ (.CLK(clknet_4_5_0_aclk),
    .D(_008_[22]),
    .RESET_B(aresetn),
    .Q(reg1[22]));
 sky130_fd_sc_hd__dfrtp_1 _596_ (.CLK(clknet_4_6_0_aclk),
    .D(_008_[23]),
    .RESET_B(aresetn),
    .Q(reg1[23]));
 sky130_fd_sc_hd__dfrtp_1 _597_ (.CLK(clknet_4_1_0_aclk),
    .D(_008_[24]),
    .RESET_B(aresetn),
    .Q(reg1[24]));
 sky130_fd_sc_hd__dfrtp_1 _598_ (.CLK(clknet_4_3_0_aclk),
    .D(_008_[25]),
    .RESET_B(aresetn),
    .Q(reg1[25]));
 sky130_fd_sc_hd__dfrtp_1 _599_ (.CLK(clknet_4_0_0_aclk),
    .D(_008_[26]),
    .RESET_B(aresetn),
    .Q(reg1[26]));
 sky130_fd_sc_hd__dfrtp_1 _600_ (.CLK(clknet_4_2_0_aclk),
    .D(_008_[27]),
    .RESET_B(aresetn),
    .Q(reg1[27]));
 sky130_fd_sc_hd__dfrtp_1 _601_ (.CLK(clknet_4_0_0_aclk),
    .D(_008_[28]),
    .RESET_B(aresetn),
    .Q(reg1[28]));
 sky130_fd_sc_hd__dfrtp_1 _602_ (.CLK(clknet_4_2_0_aclk),
    .D(_008_[29]),
    .RESET_B(aresetn),
    .Q(reg1[29]));
 sky130_fd_sc_hd__dfrtp_1 _603_ (.CLK(clknet_4_3_0_aclk),
    .D(_008_[30]),
    .RESET_B(aresetn),
    .Q(reg1[30]));
 sky130_fd_sc_hd__dfrtp_1 _604_ (.CLK(clknet_4_0_0_aclk),
    .D(_008_[31]),
    .RESET_B(aresetn),
    .Q(reg1[31]));
 sky130_fd_sc_hd__dfrtp_1 _605_ (.CLK(clknet_4_13_0_aclk),
    .D(_009_[0]),
    .RESET_B(aresetn),
    .Q(reg2[0]));
 sky130_fd_sc_hd__dfrtp_1 _606_ (.CLK(clknet_4_14_0_aclk),
    .D(_009_[1]),
    .RESET_B(aresetn),
    .Q(reg2[1]));
 sky130_fd_sc_hd__dfrtp_1 _607_ (.CLK(clknet_4_14_0_aclk),
    .D(_009_[2]),
    .RESET_B(aresetn),
    .Q(reg2[2]));
 sky130_fd_sc_hd__dfrtp_1 _608_ (.CLK(clknet_4_13_0_aclk),
    .D(_009_[3]),
    .RESET_B(aresetn),
    .Q(reg2[3]));
 sky130_fd_sc_hd__dfrtp_1 _609_ (.CLK(clknet_4_15_0_aclk),
    .D(_009_[4]),
    .RESET_B(aresetn),
    .Q(reg2[4]));
 sky130_fd_sc_hd__dfrtp_1 _610_ (.CLK(clknet_4_14_0_aclk),
    .D(_009_[5]),
    .RESET_B(aresetn),
    .Q(reg2[5]));
 sky130_fd_sc_hd__dfrtp_1 _611_ (.CLK(clknet_4_15_0_aclk),
    .D(_009_[6]),
    .RESET_B(aresetn),
    .Q(reg2[6]));
 sky130_fd_sc_hd__dfrtp_1 _612_ (.CLK(clknet_4_12_0_aclk),
    .D(_009_[7]),
    .RESET_B(aresetn),
    .Q(reg2[7]));
 sky130_fd_sc_hd__dfrtp_1 _613_ (.CLK(clknet_4_9_0_aclk),
    .D(_009_[8]),
    .RESET_B(aresetn),
    .Q(reg2[8]));
 sky130_fd_sc_hd__dfrtp_1 _614_ (.CLK(clknet_4_11_0_aclk),
    .D(_009_[9]),
    .RESET_B(aresetn),
    .Q(reg2[9]));
 sky130_fd_sc_hd__dfrtp_1 _615_ (.CLK(clknet_4_12_0_aclk),
    .D(_009_[10]),
    .RESET_B(aresetn),
    .Q(reg2[10]));
 sky130_fd_sc_hd__dfrtp_1 _616_ (.CLK(clknet_4_11_0_aclk),
    .D(_009_[11]),
    .RESET_B(aresetn),
    .Q(reg2[11]));
 sky130_fd_sc_hd__dfrtp_1 _617_ (.CLK(clknet_4_14_0_aclk),
    .D(_009_[12]),
    .RESET_B(aresetn),
    .Q(reg2[12]));
 sky130_fd_sc_hd__dfrtp_1 _618_ (.CLK(clknet_4_10_0_aclk),
    .D(_009_[13]),
    .RESET_B(aresetn),
    .Q(reg2[13]));
 sky130_fd_sc_hd__dfrtp_1 _619_ (.CLK(clknet_4_12_0_aclk),
    .D(_009_[14]),
    .RESET_B(aresetn),
    .Q(reg2[14]));
 sky130_fd_sc_hd__dfrtp_1 _620_ (.CLK(clknet_4_9_0_aclk),
    .D(_009_[15]),
    .RESET_B(aresetn),
    .Q(reg2[15]));
 sky130_fd_sc_hd__dfrtp_1 _621_ (.CLK(clknet_4_4_0_aclk),
    .D(_009_[16]),
    .RESET_B(aresetn),
    .Q(reg2[16]));
 sky130_fd_sc_hd__dfrtp_1 _622_ (.CLK(clknet_4_1_0_aclk),
    .D(_009_[17]),
    .RESET_B(aresetn),
    .Q(reg2[17]));
 sky130_fd_sc_hd__dfrtp_1 _623_ (.CLK(clknet_4_7_0_aclk),
    .D(_009_[18]),
    .RESET_B(aresetn),
    .Q(reg2[18]));
 sky130_fd_sc_hd__dfrtp_1 _624_ (.CLK(clknet_4_7_0_aclk),
    .D(_009_[19]),
    .RESET_B(aresetn),
    .Q(reg2[19]));
 sky130_fd_sc_hd__dfrtp_1 _625_ (.CLK(clknet_4_7_0_aclk),
    .D(_009_[20]),
    .RESET_B(aresetn),
    .Q(reg2[20]));
 sky130_fd_sc_hd__dfrtp_1 _626_ (.CLK(clknet_4_5_0_aclk),
    .D(_009_[21]),
    .RESET_B(aresetn),
    .Q(reg2[21]));
 sky130_fd_sc_hd__dfrtp_1 _627_ (.CLK(clknet_4_5_0_aclk),
    .D(_009_[22]),
    .RESET_B(aresetn),
    .Q(reg2[22]));
 sky130_fd_sc_hd__dfrtp_1 _628_ (.CLK(clknet_4_5_0_aclk),
    .D(_009_[23]),
    .RESET_B(aresetn),
    .Q(reg2[23]));
 sky130_fd_sc_hd__dfrtp_1 _629_ (.CLK(clknet_4_1_0_aclk),
    .D(_009_[24]),
    .RESET_B(aresetn),
    .Q(reg2[24]));
 sky130_fd_sc_hd__dfrtp_1 _630_ (.CLK(clknet_4_1_0_aclk),
    .D(_009_[25]),
    .RESET_B(aresetn),
    .Q(reg2[25]));
 sky130_fd_sc_hd__dfrtp_1 _631_ (.CLK(clknet_4_0_0_aclk),
    .D(_009_[26]),
    .RESET_B(aresetn),
    .Q(reg2[26]));
 sky130_fd_sc_hd__dfrtp_1 _632_ (.CLK(clknet_4_3_0_aclk),
    .D(_009_[27]),
    .RESET_B(aresetn),
    .Q(reg2[27]));
 sky130_fd_sc_hd__dfrtp_1 _633_ (.CLK(clknet_4_1_0_aclk),
    .D(_009_[28]),
    .RESET_B(aresetn),
    .Q(reg2[28]));
 sky130_fd_sc_hd__dfrtp_1 _634_ (.CLK(clknet_4_2_0_aclk),
    .D(_009_[29]),
    .RESET_B(aresetn),
    .Q(reg2[29]));
 sky130_fd_sc_hd__dfrtp_1 _635_ (.CLK(clknet_4_6_0_aclk),
    .D(_009_[30]),
    .RESET_B(aresetn),
    .Q(reg2[30]));
 sky130_fd_sc_hd__dfrtp_1 _636_ (.CLK(clknet_4_1_0_aclk),
    .D(_009_[31]),
    .RESET_B(aresetn),
    .Q(reg2[31]));
 sky130_fd_sc_hd__dfrtp_1 _637_ (.CLK(clknet_4_13_0_aclk),
    .D(_010_[0]),
    .RESET_B(aresetn),
    .Q(reg3[0]));
 sky130_fd_sc_hd__dfrtp_1 _638_ (.CLK(clknet_4_14_0_aclk),
    .D(_010_[1]),
    .RESET_B(aresetn),
    .Q(reg3[1]));
 sky130_fd_sc_hd__dfrtp_1 _639_ (.CLK(clknet_4_15_0_aclk),
    .D(_010_[2]),
    .RESET_B(aresetn),
    .Q(reg3[2]));
 sky130_fd_sc_hd__dfrtp_1 _640_ (.CLK(clknet_4_13_0_aclk),
    .D(_010_[3]),
    .RESET_B(aresetn),
    .Q(reg3[3]));
 sky130_fd_sc_hd__dfrtp_1 _641_ (.CLK(clknet_4_15_0_aclk),
    .D(_010_[4]),
    .RESET_B(aresetn),
    .Q(reg3[4]));
 sky130_fd_sc_hd__dfrtp_1 _642_ (.CLK(clknet_4_14_0_aclk),
    .D(_010_[5]),
    .RESET_B(aresetn),
    .Q(reg3[5]));
 sky130_fd_sc_hd__dfrtp_1 _643_ (.CLK(clknet_4_15_0_aclk),
    .D(_010_[6]),
    .RESET_B(aresetn),
    .Q(reg3[6]));
 sky130_fd_sc_hd__dfrtp_1 _644_ (.CLK(clknet_4_12_0_aclk),
    .D(_010_[7]),
    .RESET_B(aresetn),
    .Q(reg3[7]));
 sky130_fd_sc_hd__dfrtp_1 _645_ (.CLK(clknet_4_8_0_aclk),
    .D(_010_[8]),
    .RESET_B(aresetn),
    .Q(reg3[8]));
 sky130_fd_sc_hd__dfrtp_1 _646_ (.CLK(clknet_4_11_0_aclk),
    .D(_010_[9]),
    .RESET_B(aresetn),
    .Q(reg3[9]));
 sky130_fd_sc_hd__dfrtp_1 _647_ (.CLK(clknet_4_9_0_aclk),
    .D(_010_[10]),
    .RESET_B(aresetn),
    .Q(reg3[10]));
 sky130_fd_sc_hd__dfrtp_1 _648_ (.CLK(clknet_4_10_0_aclk),
    .D(_010_[11]),
    .RESET_B(aresetn),
    .Q(reg3[11]));
 sky130_fd_sc_hd__dfrtp_1 _649_ (.CLK(clknet_4_11_0_aclk),
    .D(_010_[12]),
    .RESET_B(aresetn),
    .Q(reg3[12]));
 sky130_fd_sc_hd__dfrtp_1 _650_ (.CLK(clknet_4_10_0_aclk),
    .D(_010_[13]),
    .RESET_B(aresetn),
    .Q(reg3[13]));
 sky130_fd_sc_hd__dfrtp_1 _651_ (.CLK(clknet_4_9_0_aclk),
    .D(_010_[14]),
    .RESET_B(aresetn),
    .Q(reg3[14]));
 sky130_fd_sc_hd__dfrtp_1 _652_ (.CLK(clknet_4_10_0_aclk),
    .D(_010_[15]),
    .RESET_B(aresetn),
    .Q(reg3[15]));
 sky130_fd_sc_hd__dfrtp_1 _653_ (.CLK(clknet_4_4_0_aclk),
    .D(_010_[16]),
    .RESET_B(aresetn),
    .Q(reg3[16]));
 sky130_fd_sc_hd__dfrtp_1 _654_ (.CLK(clknet_4_4_0_aclk),
    .D(_010_[17]),
    .RESET_B(aresetn),
    .Q(reg3[17]));
 sky130_fd_sc_hd__dfrtp_1 _655_ (.CLK(clknet_4_6_0_aclk),
    .D(_010_[18]),
    .RESET_B(aresetn),
    .Q(reg3[18]));
 sky130_fd_sc_hd__dfrtp_1 _656_ (.CLK(clknet_4_7_0_aclk),
    .D(_010_[19]),
    .RESET_B(aresetn),
    .Q(reg3[19]));
 sky130_fd_sc_hd__dfrtp_1 _657_ (.CLK(clknet_4_7_0_aclk),
    .D(_010_[20]),
    .RESET_B(aresetn),
    .Q(reg3[20]));
 sky130_fd_sc_hd__dfrtp_1 _658_ (.CLK(clknet_4_5_0_aclk),
    .D(_010_[21]),
    .RESET_B(aresetn),
    .Q(reg3[21]));
 sky130_fd_sc_hd__dfrtp_1 _659_ (.CLK(clknet_4_5_0_aclk),
    .D(_010_[22]),
    .RESET_B(aresetn),
    .Q(reg3[22]));
 sky130_fd_sc_hd__dfrtp_1 _660_ (.CLK(clknet_4_7_0_aclk),
    .D(_010_[23]),
    .RESET_B(aresetn),
    .Q(reg3[23]));
 sky130_fd_sc_hd__dfrtp_1 _661_ (.CLK(clknet_4_1_0_aclk),
    .D(_010_[24]),
    .RESET_B(aresetn),
    .Q(reg3[24]));
 sky130_fd_sc_hd__dfrtp_1 _662_ (.CLK(clknet_4_1_0_aclk),
    .D(_010_[25]),
    .RESET_B(aresetn),
    .Q(reg3[25]));
 sky130_fd_sc_hd__dfrtp_1 _663_ (.CLK(clknet_4_0_0_aclk),
    .D(_010_[26]),
    .RESET_B(aresetn),
    .Q(reg3[26]));
 sky130_fd_sc_hd__dfrtp_1 _664_ (.CLK(clknet_4_3_0_aclk),
    .D(_010_[27]),
    .RESET_B(aresetn),
    .Q(reg3[27]));
 sky130_fd_sc_hd__dfrtp_1 _665_ (.CLK(clknet_4_0_0_aclk),
    .D(_010_[28]),
    .RESET_B(aresetn),
    .Q(reg3[28]));
 sky130_fd_sc_hd__dfrtp_1 _666_ (.CLK(clknet_4_0_0_aclk),
    .D(_010_[29]),
    .RESET_B(aresetn),
    .Q(reg3[29]));
 sky130_fd_sc_hd__dfrtp_1 _667_ (.CLK(clknet_4_6_0_aclk),
    .D(_010_[30]),
    .RESET_B(aresetn),
    .Q(reg3[30]));
 sky130_fd_sc_hd__dfrtp_1 _668_ (.CLK(clknet_4_0_0_aclk),
    .D(_010_[31]),
    .RESET_B(aresetn),
    .Q(reg3[31]));
 sky130_fd_sc_hd__dfrtp_1 _669_ (.CLK(clknet_4_8_0_aclk),
    .D(_002_[2]),
    .RESET_B(aresetn),
    .Q(awaddr_latched[2]));
 sky130_fd_sc_hd__dfrtp_1 _670_ (.CLK(clknet_4_2_0_aclk),
    .D(_002_[3]),
    .RESET_B(aresetn),
    .Q(awaddr_latched[3]));
 sky130_fd_sc_hd__dfrtp_1 _671_ (.CLK(clknet_4_13_0_aclk),
    .D(_014_[0]),
    .RESET_B(aresetn),
    .Q(wdata_latched[0]));
 sky130_fd_sc_hd__dfrtp_1 _672_ (.CLK(clknet_4_14_0_aclk),
    .D(_014_[1]),
    .RESET_B(aresetn),
    .Q(wdata_latched[1]));
 sky130_fd_sc_hd__dfrtp_1 _673_ (.CLK(clknet_4_14_0_aclk),
    .D(_014_[2]),
    .RESET_B(aresetn),
    .Q(wdata_latched[2]));
 sky130_fd_sc_hd__dfrtp_1 _674_ (.CLK(clknet_4_7_0_aclk),
    .D(_014_[3]),
    .RESET_B(aresetn),
    .Q(wdata_latched[3]));
 sky130_fd_sc_hd__dfrtp_1 _675_ (.CLK(clknet_4_15_0_aclk),
    .D(_014_[4]),
    .RESET_B(aresetn),
    .Q(wdata_latched[4]));
 sky130_fd_sc_hd__dfrtp_1 _676_ (.CLK(clknet_4_11_0_aclk),
    .D(_014_[5]),
    .RESET_B(aresetn),
    .Q(wdata_latched[5]));
 sky130_fd_sc_hd__dfrtp_1 _677_ (.CLK(clknet_4_13_0_aclk),
    .D(_014_[6]),
    .RESET_B(aresetn),
    .Q(wdata_latched[6]));
 sky130_fd_sc_hd__dfrtp_1 _678_ (.CLK(clknet_4_6_0_aclk),
    .D(_014_[7]),
    .RESET_B(aresetn),
    .Q(wdata_latched[7]));
 sky130_fd_sc_hd__dfrtp_1 _679_ (.CLK(clknet_4_8_0_aclk),
    .D(_014_[8]),
    .RESET_B(aresetn),
    .Q(wdata_latched[8]));
 sky130_fd_sc_hd__dfrtp_1 _680_ (.CLK(clknet_4_10_0_aclk),
    .D(_014_[9]),
    .RESET_B(aresetn),
    .Q(wdata_latched[9]));
 sky130_fd_sc_hd__dfrtp_1 _681_ (.CLK(clknet_4_9_0_aclk),
    .D(_014_[10]),
    .RESET_B(aresetn),
    .Q(wdata_latched[10]));
 sky130_fd_sc_hd__dfrtp_1 _682_ (.CLK(clknet_4_10_0_aclk),
    .D(_014_[11]),
    .RESET_B(aresetn),
    .Q(wdata_latched[11]));
 sky130_fd_sc_hd__dfrtp_1 _683_ (.CLK(clknet_4_0_0_aclk),
    .D(_014_[12]),
    .RESET_B(aresetn),
    .Q(wdata_latched[12]));
 sky130_fd_sc_hd__dfrtp_1 _684_ (.CLK(clknet_4_10_0_aclk),
    .D(_014_[13]),
    .RESET_B(aresetn),
    .Q(wdata_latched[13]));
 sky130_fd_sc_hd__dfrtp_1 _685_ (.CLK(clknet_4_3_0_aclk),
    .D(_014_[14]),
    .RESET_B(aresetn),
    .Q(wdata_latched[14]));
 sky130_fd_sc_hd__dfrtp_1 _686_ (.CLK(clknet_4_8_0_aclk),
    .D(_014_[15]),
    .RESET_B(aresetn),
    .Q(wdata_latched[15]));
 sky130_fd_sc_hd__dfrtp_1 _687_ (.CLK(clknet_4_12_0_aclk),
    .D(_014_[16]),
    .RESET_B(aresetn),
    .Q(wdata_latched[16]));
 sky130_fd_sc_hd__dfrtp_1 _688_ (.CLK(clknet_4_1_0_aclk),
    .D(_014_[17]),
    .RESET_B(aresetn),
    .Q(wdata_latched[17]));
 sky130_fd_sc_hd__dfrtp_1 _689_ (.CLK(clknet_4_6_0_aclk),
    .D(_014_[18]),
    .RESET_B(aresetn),
    .Q(wdata_latched[18]));
 sky130_fd_sc_hd__dfrtp_1 _690_ (.CLK(clknet_4_15_0_aclk),
    .D(_014_[19]),
    .RESET_B(aresetn),
    .Q(wdata_latched[19]));
 sky130_fd_sc_hd__dfrtp_1 _691_ (.CLK(clknet_4_15_0_aclk),
    .D(_014_[20]),
    .RESET_B(aresetn),
    .Q(wdata_latched[20]));
 sky130_fd_sc_hd__dfrtp_1 _692_ (.CLK(clknet_4_5_0_aclk),
    .D(_014_[21]),
    .RESET_B(aresetn),
    .Q(wdata_latched[21]));
 sky130_fd_sc_hd__dfrtp_1 _693_ (.CLK(clknet_4_5_0_aclk),
    .D(_014_[22]),
    .RESET_B(aresetn),
    .Q(wdata_latched[22]));
 sky130_fd_sc_hd__dfrtp_1 _694_ (.CLK(clknet_4_15_0_aclk),
    .D(_014_[23]),
    .RESET_B(aresetn),
    .Q(wdata_latched[23]));
 sky130_fd_sc_hd__dfrtp_1 _695_ (.CLK(clknet_4_0_0_aclk),
    .D(_014_[24]),
    .RESET_B(aresetn),
    .Q(wdata_latched[24]));
 sky130_fd_sc_hd__dfrtp_1 _696_ (.CLK(clknet_4_3_0_aclk),
    .D(_014_[25]),
    .RESET_B(aresetn),
    .Q(wdata_latched[25]));
 sky130_fd_sc_hd__dfrtp_1 _697_ (.CLK(clknet_4_0_0_aclk),
    .D(_014_[26]),
    .RESET_B(aresetn),
    .Q(wdata_latched[26]));
 sky130_fd_sc_hd__dfrtp_1 _698_ (.CLK(clknet_4_10_0_aclk),
    .D(_014_[27]),
    .RESET_B(aresetn),
    .Q(wdata_latched[27]));
 sky130_fd_sc_hd__dfrtp_1 _699_ (.CLK(clknet_4_10_0_aclk),
    .D(_014_[28]),
    .RESET_B(aresetn),
    .Q(wdata_latched[28]));
 sky130_fd_sc_hd__dfrtp_1 _700_ (.CLK(clknet_4_2_0_aclk),
    .D(_014_[29]),
    .RESET_B(aresetn),
    .Q(wdata_latched[29]));
 sky130_fd_sc_hd__dfrtp_1 _701_ (.CLK(clknet_4_10_0_aclk),
    .D(_014_[30]),
    .RESET_B(aresetn),
    .Q(wdata_latched[30]));
 sky130_fd_sc_hd__dfrtp_1 _702_ (.CLK(clknet_4_0_0_aclk),
    .D(_014_[31]),
    .RESET_B(aresetn),
    .Q(wdata_latched[31]));
 sky130_fd_sc_hd__dfrtp_1 _703_ (.CLK(clknet_4_2_0_aclk),
    .D(_016_[0]),
    .RESET_B(aresetn),
    .Q(wstrb_latched[0]));
 sky130_fd_sc_hd__dfrtp_1 _704_ (.CLK(clknet_4_8_0_aclk),
    .D(_016_[1]),
    .RESET_B(aresetn),
    .Q(wstrb_latched[1]));
 sky130_fd_sc_hd__dfrtp_1 _705_ (.CLK(clknet_4_0_0_aclk),
    .D(_016_[2]),
    .RESET_B(aresetn),
    .Q(wstrb_latched[2]));
 sky130_fd_sc_hd__dfrtp_1 _706_ (.CLK(clknet_4_0_0_aclk),
    .D(_016_[3]),
    .RESET_B(aresetn),
    .Q(wstrb_latched[3]));
 sky130_fd_sc_hd__dfrtp_1 _707_ (.CLK(clknet_4_2_0_aclk),
    .D(_001_),
    .RESET_B(aresetn),
    .Q(aw_done));
 sky130_fd_sc_hd__dfrtp_1 _708_ (.CLK(clknet_4_2_0_aclk),
    .D(_013_),
    .RESET_B(aresetn),
    .Q(w_done));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_0_aclk (.A(aclk),
    .X(clknet_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_0_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_0_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_10_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_10_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_11_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_11_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_12_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_12_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_13_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_13_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_14_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_14_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_15_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_15_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_1_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_1_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_2_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_2_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_3_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_3_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_4_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_4_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_5_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_5_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_6_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_6_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_7_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_7_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_8_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_8_0_aclk));
 sky130_fd_sc_hd__clkbuf_4 clkbuf_4_9_0_aclk (.A(clknet_0_aclk),
    .X(clknet_4_9_0_aclk));
 sky130_fd_sc_hd__inv_6 clkload0 (.A(clknet_4_1_0_aclk));
 sky130_fd_sc_hd__inv_6 clkload1 (.A(clknet_4_2_0_aclk));
 sky130_fd_sc_hd__clkinv_4 clkload10 (.A(clknet_4_11_0_aclk));
 sky130_fd_sc_hd__clkinv_8 clkload11 (.A(clknet_4_12_0_aclk));
 sky130_fd_sc_hd__inv_6 clkload12 (.A(clknet_4_13_0_aclk));
 sky130_fd_sc_hd__inv_8 clkload13 (.A(clknet_4_14_0_aclk));
 sky130_fd_sc_hd__bufinv_16 clkload14 (.A(clknet_4_15_0_aclk));
 sky130_fd_sc_hd__clkinv_8 clkload2 (.A(clknet_4_3_0_aclk));
 sky130_fd_sc_hd__clkinv_8 clkload3 (.A(clknet_4_4_0_aclk));
 sky130_fd_sc_hd__inv_6 clkload4 (.A(clknet_4_5_0_aclk));
 sky130_fd_sc_hd__inv_8 clkload5 (.A(clknet_4_6_0_aclk));
 sky130_fd_sc_hd__clkinv_4 clkload6 (.A(clknet_4_7_0_aclk));
 sky130_fd_sc_hd__inv_8 clkload7 (.A(clknet_4_8_0_aclk));
 sky130_fd_sc_hd__clkinv_8 clkload8 (.A(clknet_4_9_0_aclk));
 sky130_fd_sc_hd__clkinv_4 clkload9 (.A(clknet_4_10_0_aclk));
endmodule
