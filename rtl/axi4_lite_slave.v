`timescale 1ns/1ps

module axi4_lite_slave #(
    parameter integer DATA_WIDTH = 32,
    parameter integer ADDR_WIDTH = 4
) (
    input  wire                   aclk,
    input  wire                   aresetn,

    input  wire [ADDR_WIDTH-1:0]  awaddr,
    input  wire                   awvalid,
    output reg                    awready,

    input  wire [DATA_WIDTH-1:0]  wdata,
    input  wire [DATA_WIDTH/8-1:0] wstrb,
    input  wire                   wvalid,
    output reg                    wready,

    output reg  [1:0]             bresp,
    output reg                    bvalid,
    input  wire                   bready,

    input  wire [ADDR_WIDTH-1:0]  araddr,
    input  wire                   arvalid,
    output reg                    arready,

    output reg  [DATA_WIDTH-1:0]  rdata,
    output reg  [1:0]             rresp,
    output reg                    rvalid,
    input  wire                   rready
);

    localparam [1:0] RESP_OKAY   = 2'b00;
    localparam [1:0] RESP_SLVERR = 2'b10;

    reg [DATA_WIDTH-1:0] reg0, reg1, reg2, reg3;
    reg [ADDR_WIDTH-1:0] awaddr_latched;
    reg [DATA_WIDTH-1:0] wdata_latched;
    reg [DATA_WIDTH/8-1:0] wstrb_latched;
    reg                  aw_done;
    reg                  w_done;

    function [DATA_WIDTH-1:0] apply_wstrb;
        input [DATA_WIDTH-1:0] old_val;
        input [DATA_WIDTH-1:0] new_val;
        input [DATA_WIDTH/8-1:0] strb;
        integer i;
        begin
            apply_wstrb = old_val;
            for (i = 0; i < DATA_WIDTH/8; i = i + 1) begin
                if (strb[i]) begin
                    apply_wstrb[8*i +: 8] = new_val[8*i +: 8];
                end
            end
        end
    endfunction

    always @(posedge aclk or negedge aresetn) begin
        if (!aresetn) begin
            awready        <= 1'b1;
            wready         <= 1'b1;
            bvalid         <= 1'b0;
            bresp          <= RESP_OKAY;
            awaddr_latched <= {ADDR_WIDTH{1'b0}};
            wdata_latched  <= {DATA_WIDTH{1'b0}};
            wstrb_latched  <= {(DATA_WIDTH/8){1'b0}};
            aw_done        <= 1'b0;
            w_done         <= 1'b0;
            reg0           <= 32'd0;
            reg1           <= 32'd0;
            reg2           <= 32'd0;
            reg3           <= 32'd0;
        end else begin
            if (awvalid && awready) begin
                awaddr_latched <= awaddr;
                aw_done        <= 1'b1;
                awready        <= 1'b0;
            end

            if (wvalid && wready) begin
                wdata_latched  <= wdata;
                wstrb_latched  <= wstrb;
                w_done         <= 1'b1;
                wready         <= 1'b0;
            end

            if (aw_done && w_done && !bvalid) begin
                case (awaddr_latched[3:2])
                    2'b00: begin
                        reg0  <= apply_wstrb(reg0, wdata_latched, wstrb_latched);
                        bresp <= RESP_OKAY;
                    end
                    2'b01: begin
                        reg1  <= apply_wstrb(reg1, wdata_latched, wstrb_latched);
                        bresp <= RESP_OKAY;
                    end
                    2'b10: begin
                        reg2  <= apply_wstrb(reg2, wdata_latched, wstrb_latched);
                        bresp <= RESP_OKAY;
                    end
                    2'b11: begin
                        reg3  <= apply_wstrb(reg3, wdata_latched, wstrb_latched);
                        bresp <= RESP_OKAY;
                    end
                    default: bresp <= RESP_SLVERR;
                endcase
                bvalid  <= 1'b1;
                aw_done <= 1'b0;
                w_done  <= 1'b0;
            end else if (bvalid && bready) begin
                bvalid  <= 1'b0;
                awready <= 1'b1;
                wready  <= 1'b1;
            end
        end
    end

    always @(posedge aclk or negedge aresetn) begin
        if (!aresetn) begin
            arready <= 1'b1;
            rvalid  <= 1'b0;
            rdata   <= {DATA_WIDTH{1'b0}};
            rresp   <= RESP_OKAY;
        end else begin
            if (arvalid && arready) begin
                arready <= 1'b0;
                rvalid  <= 1'b1;
                rresp   <= RESP_OKAY;
                case (araddr[3:2])
                    2'b00: rdata <= reg0;
                    2'b01: rdata <= reg1;
                    2'b10: rdata <= reg2;
                    2'b11: rdata <= reg3;
                    default: begin
                        rdata <= {DATA_WIDTH{1'b0}};
                        rresp <= RESP_SLVERR;
                    end
                endcase
            end else if (rvalid && rready) begin
                rvalid  <= 1'b0;
                arready <= 1'b1;
            end
        end
    end

endmodule
