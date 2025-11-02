module memory_p(
    input clk,
    input [3:0] M_stat, M_icode,
    input [63:0] M_valE, M_valA,
    input [3:0]  M_dstE, M_dstM,
    output reg [3:0] m_stat, m_icode,
    output reg [63:0] m_valE, m_valM,
    output reg [3:0] m_dstE, m_dstM
);
    reg [63:0] data_mem [0:1023];
    reg dmem_error;

    always @(*) begin
        m_icode = M_icode;
        m_valE = M_valE;
        m_dstE = M_dstE;
        m_dstM = M_dstM;        
    end

    always @(*) begin
        case(M_icode)

        4'h5: //mrmovq
            if (M_valE>64'd1023)
                begin
                    dmem_error = 1;	//instruction address not valid
                end
            else
                begin 
                    m_valM = data_mem[M_valE]; 
                end

        4'h9: //ret
            if (M_valA>64'd1023)
                begin
                    dmem_error = 1;	//instruction address not valid
                end
            else
                begin 
                    m_valM = data_mem[M_valA]; 
                end

        4'hB: //popq
            if (M_valA>64'd1023)
                begin
                    dmem_error = 1;	//instruction address not valid
                end
            else
                begin 
                    m_valM = data_mem[M_valA]; 
                end
        endcase
    end

    always @(posedge clk) begin
        case(M_icode)
        4'h4, 4'h8, 4'hA: //rmmovq, call, pushq
            if (M_valE>64'd1023)
                begin
                    dmem_error = 1;	//instruction address not valid
                end
            else
                begin 
                    data_mem[M_valE] = M_valA;
                end
        endcase 
    end

    always @(*) begin
        if (dmem_error)begin
            m_stat[0] = 0;
            m_stat[1] = 0;
            m_stat[2] = 0;
            m_stat[3] = 1;
        end
        else m_stat = M_stat;
    end


endmodule