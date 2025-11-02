module memory_tb;

  // Inputs
  reg clk;
  reg [3:0] icode;
  reg [63:0] valA, valP, valE;
//  reg [63:0] data_mem[0:1023];

  // Outputs
  wire [63:0] valM;
  wire dmem_error;


  // Instantiate the memory module
  memory memory_inst (
    .clk(clk),
    .icode(icode),
    .valA(valA),
    .valP(valP),
    .valE(valE),
    .valM(valM),
    .dmem_error(dmem_error)
  );

  // Clock generator
  always begin
    #5 clk = ~clk;
  end

  initial begin
    // Initialize inputs
    clk = 0;
    icode = 4'h3; // Example instruction
    valA = 64'h1;
    valP = 64'h3;
    valE = 64'h4;

    // Test case 1: read from memory
    #10;
    icode = 4'hB;	//valM=data_mem[valA] ==56
    valE = 64'h0; 
	 
	 #10;
    icode = 4'h5;	//valM=data_mem[valE] ==32

    // Test case 2: write to memory
    
    
    valA = 64'd10; // Set data to be written
    valE = 64'h0; // Set memory address
	 #10;
	 icode = 4'h4;
	 
	 //check if correct data is written at data_mem[valE]
	 #10;
    icode = 4'h5;	//valM=data_mem[valE] ==10
	 
	 #10;


//    // Test case 3: out of bounds memory access
//    #10;
//    icode = 4'h3;
//    valA = 64'h1234567890ABCDEF; // Set data to be written
//    valE = 64'h400; // Set memory address out of bounds
////    assert (dmem_error == 1);

    $finish; // End simulation
  end
  
initial begin
	$monitor("clk=%d icode=%b valA=%d valP=%d valE=%d --valM=%d\n",clk,icode,valA,valP,valE,valM);
end

endmodule
