// Modified by Christos Nikolaou (SV1EIA) 2026.
// (power-up values added: rst_n is tied high on this board)
module ADF4001_spi_drive(
    input               clk,
    input               rst_n,

    input               wr_en,
    input       [23:0]  wr_data,
    output  reg         wr_done  = 1'b0,
    output  reg         wr_start = 1'b0,

    output  reg         spi_clk = 1'b0,
    output  reg         spi_csn = 1'b1,
    output              spi_sdo
);

reg    [4:0]   bit_cnt = 5'd0;
reg    [23:0]  command = 24'd0;
reg    [2:0]   state   = 3'd0;

localparam     IDLE  = 0,
               START = 1,
               TR    = 2,
               TR_0  = 3,
               DONE  = 4;

assign spi_sdo = command[23];
always @ (posedge clk or negedge rst_n)
begin
    if(!rst_n) begin
        state       <= IDLE;
        spi_csn     <= 0;
        bit_cnt     <= 0;
        wr_done     <= 0;
        spi_clk     <= 0;
    end
    else
        case (state)
            IDLE   :   if (wr_en)
                            begin
                                state   <= START;
                                bit_cnt <= 5'd0;
                                wr_done <= 1'b0;
                                spi_clk <= 0;
                                spi_csn <= 0;
                            end

            START  :    begin
                                state    <= TR;
                                wr_start <= 1'b1;
                                command  <= wr_data;
                                spi_csn  <= 1'b0;
                        end
            TR     :    if (bit_cnt <= 5'd23)
                            begin
                                bit_cnt <= bit_cnt + 5'd1;
                                spi_clk <= 1;
                                state   <= TR_0;
                            end
                        else
                            begin
                                spi_csn <= 1'b0;
                                bit_cnt <= 5'd0;
                                spi_clk <= 0;
                                state   <= DONE;
                            end

            TR_0   :    begin
                            spi_clk <= 0;
                            command <= command << 1;
                            state   <= TR;
                        end

            DONE   :    begin
                            wr_done  <= 1'b1;
                            wr_start <= 1'b0;
                            spi_csn  <= 1'b1;
                            state    <= IDLE;
                        end

            default :   state <= IDLE;
        endcase
end

endmodule
