`timescale 1ns/1ps

module tb_axi4_lite_slave;
    reg         aclk = 0;
    reg         aresetn = 0;

    reg  [3:0]  awaddr = 0;
    reg         awvalid = 0;
    wire        awready;

    reg  [31:0] wdata = 0;
    reg  [3:0]  wstrb = 4'hF;
    reg         wvalid = 0;
    wire        wready;

    wire [1:0]  bresp;
    wire        bvalid;
    reg         bready = 0;

    reg  [3:0]  araddr = 0;
    reg         arvalid = 0;
    wire        arready;

    wire [31:0] rdata;
    wire [1:0]  rresp;
    wire        rvalid;
    reg         rready = 0;

    axi4_lite_slave dut (
        .aclk(aclk), .aresetn(aresetn),
        .awaddr(awaddr), .awvalid(awvalid), .awready(awready),
        .wdata(wdata), .wstrb(wstrb), .wvalid(wvalid), .wready(wready),
        .bresp(bresp), .bvalid(bvalid), .bready(bready),
        .araddr(araddr), .arvalid(arvalid), .arready(arready),
        .rdata(rdata), .rresp(rresp), .rvalid(rvalid), .rready(rready)
    );

    always #5 aclk = ~aclk;

    task axi_write(input [3:0] addr, input [31:0] data, input [3:0] strb);
        begin
            @(posedge aclk);
            awaddr <= addr; awvalid <= 1'b1;
            wdata  <= data; wstrb <= strb; wvalid <= 1'b1;
            bready <= 1'b1;
            wait (awready && wready);
            @(posedge aclk);
            awvalid <= 1'b0;
            wvalid  <= 1'b0;
            wait (bvalid);
            if (bresp !== 2'b00) $fatal(1, "Write BRESP error at addr %h", addr);
            @(posedge aclk);
            bready <= 1'b0;
        end
    endtask

    task axi_read(input [3:0] addr, input [31:0] expected);
        begin
            @(posedge aclk);
            araddr <= addr; arvalid <= 1'b1; rready <= 1'b1;
            wait (arready);
            @(posedge aclk);
            arvalid <= 1'b0;
            wait (rvalid);
            if (rresp !== 2'b00 || rdata !== expected) begin
                $fatal(1, "Read mismatch at addr %h: got %h (resp %b), exp %h", addr, rdata, rresp, expected);
            end
            $display("READ addr=0x%h data=0x%h PASS", addr, rdata);
            @(posedge aclk);
            rready <= 1'b0;
        end
    endtask

    initial begin
        $dumpfile("tb/axi_wave.vcd");
        $dumpvars(0, tb_axi4_lite_slave);

        repeat (3) @(posedge aclk);
        aresetn = 1'b1;

        axi_write(4'h0, 32'hA5A5_1234, 4'hF);
        axi_write(4'h4, 32'hDEAD_BEEF, 4'hF);
        axi_write(4'h4, 32'h0000_FF00, 4'h2);

        axi_read(4'h0, 32'hA5A5_1234);
        axi_read(4'h4, 32'hDEAD_FFEF);

        $display("AXI4_LITE_SIM_DONE");
        #20 $finish;
    end
endmodule
