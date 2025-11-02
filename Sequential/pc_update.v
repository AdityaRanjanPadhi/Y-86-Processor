module pc_update(
	input clk,
	input [3:0] icode,
	input cnd,
	input [63:0] valC,valM,valP,
	output reg [63:0] PC
);

always @(*)
begin
	if (icode==4'h8) begin //call
		PC = valC;
	end
	else if ((icode==4'h7)&& (cnd)) begin //jxx
		PC = valC;
	end
	else if (icode==4'h9) begin //return
		PC = valM;
	end
	else begin
		PC = valP;
	end

end

endmodule
