`timescale 1ns / 100ps



module cordic_test();

    reg Clk, Rst, Start;
    reg signed [15:0] Angle_in;
    wire signed [15:0] Cos_out, Sin_out;
    wire Done;
    
    integer file_handle;
    integer loop_idx;
    real real_angle, real_cos, real_sin;


    CORDIC uut (
        .Clk(Clk), 
        .Rst(Rst), 
        .Start(Start), 
        .Xbus(Angle_in), 
        .Done(Done), 
        .Cos(Cos_out), 
        .Sin(Sin_out)
    );

 
    initial begin
        Clk = 0;
        forever #5 Clk = ~Clk; // ???? 10ns
    end


    initial begin

        file_handle = $fopen("implemented_values.txt", "w");
        

        Rst = 1;
        Start = 0;
        Angle_in = 0;
        #20;
        Rst = 0;
        #20;

        $display("Starting Simulation...");


        for (loop_idx = -24500; loop_idx < 24500; loop_idx = loop_idx + 1000) begin
            

            Angle_in = loop_idx[15:0]; 
            

            @(posedge Clk);
            Start = 1;
            @(posedge Clk);
            Start = 0;


            wait(Done);
            

            real_angle = $itor(Angle_in) / 16384.0;
            real_cos = $itor(Cos_out) / 16384.0;
            real_sin = $itor(Sin_out) / 16384.0;

            $display("Angle: %f -> Cos: %f, Sin: %f", real_angle, real_cos, real_sin);
            $fwrite(file_handle, "%f,%f,%f\n", real_angle, real_cos, real_sin);
            
            @(posedge Clk);
        end

        $fclose(file_handle);
        $display("Simulation Finished. Results saved to implemented_values.txt");
        $stop;
    end

endmodule