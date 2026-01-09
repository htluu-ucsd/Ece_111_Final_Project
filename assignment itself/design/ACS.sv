module ACS		                        // add-compare-select
(  input       path_0_valid,
   input       path_1_valid,
   input [1:0] path_0_bmc,	            // branch metric computation
   input [1:0] path_1_bmc,				
   input [7:0] path_0_pmc,				// path metric computation
   input [7:0] path_1_pmc,

   output logic        selection,
   output logic        valid_o,
   output      [7:0] path_cost);  

   logic  [7:0] path_cost_0;			   // branch metric + path metric
   logic  [7:0] path_cost_1;
   logic [7:0] result;

/* Fill in the guts per ACS instructions
*/
    always_comb begin
        path_cost_0 = path_0_pmc + {6'd0, path_0_bmc};
        path_cost_1 = path_1_pmc + {6'd0, path_1_bmc};

        valid_o = path_0_valid | path_1_valid;

        if (path_0_valid && path_1_valid) begin
            if (path_cost_0 > path_cost_1) begin
               selection = 1;
               result = path_cost_1;
            end else begin
               selection = 0;
               result = path_cost_0;
            end
            // selection = path_cost_0 > path_cost_1;
            // result = (path_cost_0 > path_cost_1) ? path_cost_1 : path_cost_0;
        end 
        else if (path_1_valid) begin
            selection = 1;
            result = path_cost_1;
        end
        else if (path_0_valid) begin
            selection = 0;
            result = path_cost_0;
        end
        else begin
            selection = 0;
            result = 0;
        end
    end

    assign path_cost = result;

endmodule
