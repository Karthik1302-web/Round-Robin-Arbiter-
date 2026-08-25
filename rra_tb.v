module rra_tb;
    reg clk,rst;
    reg [3:0]req;
    wire [3:0]grant;

RoundRobin dut(.clk(clk), .rst(rst), .req(req), .grant(grant));

always #5 clk=~clk;

initial begin
    $monitor($time,"current_state=%b next_state=%b req=%b grant=%b", dut.current_state, dut.next_state, req, grant);
    $dumpfile("rra.vcd");
    $dumpvars(0,rra_tb);
    rst=0;
    #3 rst=1;
    #5 rst=0;
    
    // Test cases for the single request at a time 
    #30 req=4'b0001;
    #10 req=4'b0010;
    #10 req=4'b0100;
    #10 req=4'b1000;

    // When all the requesters are requesting at the same time 
    #10 req=4'b1111;

    // When nobody is requesting
    #80 req=4'b0000;
    
    // when alternate requesters are requesting at the same time 
    #20 req=4'b1100;
    #40 req=4'b0011;
    #20 req=4'b1010;
    #50 $finish;
end
initial begin
    // Intializing the clock 
    clk=0;
end
endmodule