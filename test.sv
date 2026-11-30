module test;
    reg clk=0, reset=1, clear=0, enable=0;
    reg signed [7:0] a=0,b=0;
    wire signed [23:0] accumulator;
    wire signed [7:0] result;
    wire saturated;
    circuit dut(.*);
    always #5 clk=~clk;
    task tick; begin @(posedge clk); #1; end endtask
    task step(input integer x,y,want);
        integer q, out;
        begin
            enable=1; a=x; b=y; tick;
            q=want/16; out=q>127?127:q< -128?-128:q;
            if(accumulator!==want || result!==out || saturated!==(q!=out))
                $fatal(1,"a=%0d b=%0d accum=%0d result=%0d",x,y,accumulator,result);
            $display("MAC %0d %0d %0d %0d %0d",x,y,accumulator,result,saturated);
        end
    endtask
    initial begin
        $dumpfile("trace.vcd"); $dumpvars(0,test);
        tick; reset=0; step(-40,16,-640); step(20,24,-160); step(-8,16,-288); step(0,0,-288);
        clear=1; tick; clear=0; step(24,32,768); step(-24,32,0);
        clear=1; tick; clear=0; step(56,32,1792); step(64,32,3840);
        clear=1; tick; clear=0; step(-7,3,-21); step(-128,127,-16277);
        enable=0; tick; if(accumulator!==-16277) $fatal(1,"hold");
        $display("PASS fixed-point MAC"); $finish;
    end
endmodule
