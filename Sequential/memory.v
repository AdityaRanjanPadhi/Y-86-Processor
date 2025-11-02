module memory(
	input clk, 
	input [3:0] icode, 
	input [63:0] valA, valP, valE, 
	output reg [63:0] valM, 
	output reg dmem_error
);

reg [63:0] data_mem[0:1023];

initial begin
	// just wrote 2 for testing purposes
	data_mem[0] = 64'd32;
	data_mem[1] = 64'd56;
end
always @(*)
begin
    case(icode)

    4'h5: //mrmovq
    begin valM = data_mem[valE]; end

    4'h9: //ret
    begin valM = data_mem[valA]; end

    4'hB: //popq
    begin valM = data_mem[valA]; end
    
    endcase
end

always @(posedge clk) begin
    case(icode)

    4'h4: //rmmovq
    begin data_mem[valE] = valA; end

    4'h8: //call
    begin data_mem[valE] = valP; end

    4'hA: //pushq
    begin data_mem[valE] = valA; end

    endcase
end

endmodule
//reg [63:0] mem_addr;
//reg [63:0] mem_data;
//
//always @(*) begin
//	// for memory address based on icode
//	if((icode==4'h3)||(icode==4'h5)||(icode==4'h8)||(icode==4'hA))
//	begin
//		mem_addr = valE;
//	end
//	else if((icode==4'h9)||(icode==4'hB))
//	begin
//		mem_addr = valA;
//	end
//
//	// for data to be written to memory based on icode
//	if((icode==4'h4)||(icode==4'hA))
//	begin
//		mem_data = valA;
//	end
//	else if(icode==4'h8)
//	begin
//		mem_data = valP;
//	end
//end
//
//always @(*)
//begin
//	// Setting data memory bit
//	if (mem_addr>1023)
//	begin
//		dmem_error = 1;
//	end
//	
//	else
//	begin
//		// Reading data from memory and storing in valM
//		if((icode==4'hB)||(icode==4'h5)||(icode==4'h9))
//		begin
//			valM <= data_mem[mem_addr];
//		end
//		
//		// Writing data to memory
//		if((icode==4'h4)||(icode==4'h8)||(icode==4'hA))
//		begin
//			data_mem[mem_addr] <= mem_data;
//		end
//	end
//	
//end
//
//endmodule
