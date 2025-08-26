`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 25.08.2025 23:34:31
// Design Name: 
// Module Name: FIFO
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module FIFO #(
    parameter WIDTH = 8,
    parameter DEPTH = 16,
    parameter PTR   = 4          // log2(DEPTH) = 4 for 16
)(
    input  wire             clk,
    input  wire             rst,
    input  wire [WIDTH-1:0] din,
    input  wire             write_en,
    input  wire             read_en,
    output reg  [WIDTH-1:0] dout,
    output wire             full,
    output wire             empty,
    output wire             almost_full,
    output wire             almost_empty
);

    reg [WIDTH-1:0] fifo [0:DEPTH-1];
    reg [PTR-1:0] write_ptr, read_ptr;
    reg [PTR:0]   count;  // can go from 0 to DEPTH

    // Write
    always @(posedge clk) begin
        if (rst) begin
            write_ptr <= 0;
        end else if (write_en && !full) begin
            fifo[write_ptr] <= din;
            write_ptr <= write_ptr + 1;
        end
    end

    // Read
    always @(posedge clk) begin
        if (rst) begin
            read_ptr <= 0;
            dout <= 0;
        end else if (read_en && !empty) begin
            dout <= fifo[read_ptr];
            read_ptr <= read_ptr + 1;
        end
    end

    // Counter
    always @(posedge clk) begin
        if (rst) begin
            count <= 0;
        end else begin
            case ({write_en && !full, read_en && !empty})
                2'b10: count <= count + 1; // write
                2'b01: count <= count - 1; // read
                default: count <= count;   // no change or both read & write
            endcase
        end
    end

    // Flags
    assign empty        = (count == 0);
    assign full         = (count == DEPTH);
    assign almost_full  = (count >= DEPTH-2);
    assign almost_empty = (count <= 2);

endmodule



















/*module FIFO(
    input clk, rst, //synchronous reset
    input [7:0]din,
    input write_en, read_en,
    input [3:0]address,
    output reg [7:0]dout,
    output reg full, empty, almost_full, almost_empty
    );
    
    integer i, j;
    reg [3:0]write_ptr, read_ptr, counter;
    
    parameter width = 8, depth = 16;
    
    reg [width-1:0]fifo[0:depth-1];
    
    //initializations of counters
    always@(posedge clk)
    begin
    if(rst)
    begin
    write_ptr <= 0;
    read_ptr <= 0;
    counter <= 0;
    end
    else
    begin
    counter <= counter + 1;
    //all ptr initialization
    for(i = 0; i < 16; i = i+1)
    begin
    write_ptr <= (fifo[i] == 0) ? write_ptr : write_ptr + 1;
    read_ptr <= (fifo[i] == 0) ? read_ptr : read_ptr + 1;
    end
    end
    end
    
    //write operation
    always@(posedge clk)
    begin
    if(rst)
    begin
    dout <= 0;
    write_ptr <= 0;
    fifo[address] <= 0;
    end
    else
    begin
    fifo[write_ptr] <= din;
    end
    end
    
    //read operation
    always@(*)
    begin
    dout <= fifo[read_ptr];
    end
    
    //full and empty flag
    always@(posedge clk)
    begin
    if(rst)
    begin
    empty <= 1;
    full <=0;
    end
    else
    begin
    if(fifo[address] == 0)
    begin
    empty <= 1;
    end
    else if(fifo[address] == 8'hx)
    begin
    full <= 1;
    end
    end
    end
    
    //almost full flag logic
    always@(posedge clk)
    begin
    if(rst)
    begin
    almost_full <= 0;
    end
    else
    begin
    for(i = 0; i < 16; i = i + 1)
    begin
    if(fifo[i] == 0 && fifo[i] != 8'hx)
    begin
    for(j = fifo[i + 1]; j > fifo[i + 1]; j = j + 1)
    begin
    almost_full <= (fifo[i] == 0 && fifo[j] == 0) ? 1 : 0;
    end
    end
    end
    end
    end
    
    //almost_empty logic
    always@(posedge clk)
    begin
    if(rst)
    begin
    almost_empty <= 0;
    end
    else
    begin
    for(i = 0; i < 16; i = i+1)
    begin
    if(fifo[i] == 8'hx && fifo[i] != 0)
    begin
    for(j = fifo[i + 1]; j > fifo[i + 1]; j = j + 1)
    begin
    almost_empty <= (fifo[i] == 8'hx && fifo[j] == 8'hx) ? 1 : 0;
    end
    end
    end
    end
    end
    
endmodule*/
