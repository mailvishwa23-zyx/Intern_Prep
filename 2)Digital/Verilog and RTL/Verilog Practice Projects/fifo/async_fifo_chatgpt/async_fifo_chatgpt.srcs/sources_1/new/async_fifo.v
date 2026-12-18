// =============================================================
// Asynchronous FIFO (dual-clock FIFO)
// =============================================================
module async_fifo #(
    parameter DATA_WIDTH = 8,       // Width of data
    parameter ADDR_WIDTH = 4        // Depth = 2^ADDR_WIDTH
)(
    input  wire                  wr_clk,    // Write clock
    input  wire                  rd_clk,    // Read clock
    input  wire                  rst_n,     // Active low reset

    input  wire                  wr_en,     // Write enable
    input  wire [DATA_WIDTH-1:0] wr_data,   // Data to write
    output wire                  full,      // FIFO full

    input  wire                  rd_en,     // Read enable
    output reg  [DATA_WIDTH-1:0] rd_data,   // Data out
    output wire                  empty      // FIFO empty
);

    localparam DEPTH = (1 << ADDR_WIDTH);

    // ------------------------
    // FIFO Memory
    // ------------------------
    reg [DATA_WIDTH-1:0] mem [0:DEPTH-1];

    // ------------------------
    // Write Pointer (binary + Gray)
    // ------------------------
    reg [ADDR_WIDTH:0] wr_ptr_bin, wr_ptr_gray;
    reg [ADDR_WIDTH:0] wr_ptr_gray_sync1, wr_ptr_gray_sync2; // sync to rd_clk

    // ------------------------
    // Read Pointer (binary + Gray)
    // ------------------------
    reg [ADDR_WIDTH:0] rd_ptr_bin, rd_ptr_gray;
    reg [ADDR_WIDTH:0] rd_ptr_gray_sync1, rd_ptr_gray_sync2; // sync to wr_clk

    // =============================================================
    // Write Side Logic
    // =============================================================
    always @(posedge wr_clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_ptr_bin  <= 0;
            wr_ptr_gray <= 0;
        end else if (wr_en && !full) begin
            mem[wr_ptr_bin[ADDR_WIDTH-1:0]] <= wr_data;
            wr_ptr_bin  <= wr_ptr_bin + 1;
            wr_ptr_gray <= (wr_ptr_bin >> 1) ^ wr_ptr_bin; // bin -> gray
        end
    end

    // Synchronize read pointer into write clock domain
    always @(posedge wr_clk or negedge rst_n) begin
        if (!rst_n) begin
            rd_ptr_gray_sync1 <= 0;
            rd_ptr_gray_sync2 <= 0;
        end else begin
            rd_ptr_gray_sync1 <= rd_ptr_gray;
            rd_ptr_gray_sync2 <= rd_ptr_gray_sync1;
        end
    end

    // Full condition
    assign full = (wr_ptr_gray == {~rd_ptr_gray_sync2[ADDR_WIDTH:ADDR_WIDTH-1],
                                   rd_ptr_gray_sync2[ADDR_WIDTH-2:0]});

    // =============================================================
    // Read Side Logic
    // =============================================================
    always @(posedge rd_clk or negedge rst_n) begin
        if (!rst_n) begin
            rd_ptr_bin  <= 0;
            rd_ptr_gray <= 0;
            rd_data     <= 0;
        end else if (rd_en && !empty) begin
            rd_data     <= mem[rd_ptr_bin[ADDR_WIDTH-1:0]];
            rd_ptr_bin  <= rd_ptr_bin + 1;
            rd_ptr_gray <= (rd_ptr_bin >> 1) ^ rd_ptr_bin; // bin -> gray
        end
    end

    // Synchronize write pointer into read clock domain
    always @(posedge rd_clk or negedge rst_n) begin
        if (!rst_n) begin
            wr_ptr_gray_sync1 <= 0;
            wr_ptr_gray_sync2 <= 0;
        end else begin
            wr_ptr_gray_sync1 <= wr_ptr_gray;
            wr_ptr_gray_sync2 <= wr_ptr_gray_sync1;
        end
    end

    // Empty condition
    assign empty = (rd_ptr_gray == wr_ptr_gray_sync2);

endmodule
