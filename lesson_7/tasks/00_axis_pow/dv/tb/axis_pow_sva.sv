// Модуль SVA для AXI-Stream модуля возведения в 5 степень.

//  ---------------------- Важно! ---------------------
// | Для подключение через (.*) в топ-модуле верифика- |
// | ционногот окружения названия портов этого модуля  |
// | должны совпадать с названием переменных (портов   |
// | и внутренних сигналов тестируемого модуля). Все   |
// | порты объявляются как input.                      |
//  ---------------------- Важно! ---------------------

module axis_pow_sva(
    input logic        clk_i,
    input logic        aresetn_i,
    input logic        s_tvalid_i,
    input logic        m_tready_i,
    input logic        ready        [5],
    input logic        tvalid_ff    [5],
    input logic [31:0] tdata_ff     [5],
    input logic [31:0] tdata_tmp_ff [4]
);

    //  --------------------- Важно! ---------------------
    // | После подключения тестируемого модуля в топ-мо-  |
    // | модуле верификационного окружения доступ к его   |
    // | переменным осуществляется через порты данного    |
    // | модуля.                                          |
    //  --------------------- Важно! ---------------------

    // SystemVerilog assertions.

    for (genvar i = 1; i < 5; i++) begin

        property pStageData;
            logic [31:0] data_tmp;
            (ready[i] && tvalid_ff[i-1],
                data_tmp = tdata_ff[i-1] * tdata_tmp_ff[i-1]) |->
                    (tdata_ff[i] === data_tmp);
        endproperty

        apStageData: assert property (
            @(posedge clk_i) disable iff (!aresetn_i) pStageData);

    end

    logic occupied;
    assign occupied = &{
        tvalid_ff[4], tvalid_ff[3], tvalid_ff[2],
        tvalid_ff[1], tvalid_ff[0]
    };

    property pPushOccupied;
        s_tvalid_i && occupied;
    endproperty

    property pPopOccupied;
        occupied && m_tready_i;
    endproperty

    cpPushOccupied: cover property (
        @(posedge clk_i) disable iff (!aresetn_i) pPushOccupied);

    cpPopOccupied: cover property (
        @(posedge clk_i) disable iff (!aresetn_i) pPopOccupied);

endmodule
