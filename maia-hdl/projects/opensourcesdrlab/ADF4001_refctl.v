// Copyright (C) 2026 Christos Nikolaou (SV1EIA)
// Reference controller for the ADF4001 PLL (40 MHz VCTCXO / 10 MHz REFIN).
module ADF4001_refctl #(
    parameter [31:0] IDLE_CYC      = 32'd40_000_000,  // 1 s between probes
    parameter [31:0] ACQ_CYC       = 32'd20_000_000,  // 500 ms: lock not reached -> RECHECK
    parameter [31:0] LOCK_OK_CYC   = 32'd80_000,      // 2 ms of lock high -> LOCKED
    parameter [31:0] LOCK_LOST_CYC = 32'd320_000,     // 8 ms of lock low -> RECHECK
    parameter [3:0]  PROBE_BAD_N   = 4'd3,
    parameter [3:0]  RECHECK_WIN   = 4'd3
)(
    input  wire       clk,
    input  wire       force_ext,
    input  wire       force_int,
    input  wire       det_present,
    input  wire       det_window,
    input  wire       det_good,
    input  wire       muxout,
    input  wire       cfg_applied,
    output reg        cp_en    = 1'b0,
    output reg  [1:0] mux_sel  = 2'd2,
    output wire       det_enable,
    output reg        present  = 1'b0,
    output reg        locked   = 1'b0,
    output reg  [1:0] state    = 2'd0
);

    localparam [2:0] IDLE = 3'd0, PROBE = 3'd1, ACQUIRE = 3'd2, LOCKED = 3'd3, RECHECK = 3'd4;
    localparam [1:0] MUX_RDIV = 2'd0, MUX_LOCK = 2'd1, MUX_LOW = 2'd2;

    reg [2:0] st = IDLE;

    (* ASYNC_REG = "TRUE" *) reg [1:0] mux_s = 2'b00;
    always @(posedge clk) mux_s <= {mux_s[0], muxout};
    wire lock_lvl = mux_s[1];

    assign det_enable = (mux_sel == MUX_RDIV) & cfg_applied;

    reg [31:0] t      = 32'd0;
    reg [31:0] t_lock = 32'd0;
    reg [3:0]  win    = 4'd0;

    always @(posedge clk) begin
        locked <= (st == LOCKED);
        case (st)
            IDLE, PROBE: state <= 2'd0;
            ACQUIRE:     state <= 2'd1;
            LOCKED:      state <= 2'd2;
            default:     state <= 2'd3;
        endcase
        case (st)
        IDLE: begin
            cp_en   <= force_ext;
            mux_sel <= MUX_LOW;
            t_lock  <= 32'd0;
            win     <= 4'd0;
            t       <= t + 32'd1;
            if (force_ext)          begin st <= ACQUIRE; t <= 32'd0; end
            else if (t >= IDLE_CYC) begin st <= PROBE;   t <= 32'd0; end
        end
        PROBE: begin
            cp_en   <= force_ext;
            mux_sel <= MUX_RDIV;
            if (force_ext) begin
                st <= ACQUIRE; t <= 32'd0;
            end else if (det_present) begin
                present <= 1'b1;
                if (force_int) begin st <= IDLE;    t <= 32'd0; end
                else           begin st <= ACQUIRE; t <= 32'd0; end
            end else if (det_enable && det_window) begin
                if (det_good) begin
                    win <= 4'd0;
                end else begin
                    win <= win + 4'd1;
                    if (win + 4'd1 >= PROBE_BAD_N) begin
                        present <= 1'b0;
                        st <= IDLE; t <= 32'd0; win <= 4'd0;
                    end
                end
            end
        end
        ACQUIRE: begin
            cp_en   <= 1'b1;
            mux_sel <= MUX_LOCK;
            if (force_int) begin
                st <= IDLE; t <= IDLE_CYC;
            end else if (cfg_applied) begin
                t      <= t + 32'd1;
                t_lock <= lock_lvl ? t_lock + 32'd1 : 32'd0;
                if (t_lock >= LOCK_OK_CYC) begin
                    st <= LOCKED; t <= 32'd0; t_lock <= 32'd0;
                end else if (t >= ACQ_CYC) begin
                    st <= RECHECK; t <= 32'd0; t_lock <= 32'd0; win <= 4'd0;
                end
            end
        end
        LOCKED: begin
            cp_en   <= 1'b1;
            mux_sel <= MUX_LOCK;
            present <= 1'b1;
            if (force_int) begin
                st <= IDLE; t <= IDLE_CYC;
            end else if (cfg_applied) begin
                t_lock <= lock_lvl ? 32'd0 : t_lock + 32'd1;
                if (t_lock >= LOCK_LOST_CYC) begin
                    st <= RECHECK; t_lock <= 32'd0; win <= 4'd0;
                end
            end
        end
        RECHECK: begin
            cp_en   <= 1'b1;
            mux_sel <= MUX_RDIV;
            if (force_int) begin
                st <= IDLE; t <= IDLE_CYC;
            end else if (det_enable && det_window) begin
                win <= win + 4'd1;
                if (det_good) begin
                    present <= 1'b1;
                    st <= ACQUIRE; t <= 32'd0;
                end else if (win + 4'd1 >= RECHECK_WIN) begin
                    present <= 1'b0;
                    if (force_ext) begin st <= ACQUIRE; t <= 32'd0; end
                    else           begin st <= IDLE;    t <= 32'd0; end
                end
            end
        end
        default: st <= IDLE;
        endcase
    end

endmodule
