/***************************************************
 * Copyright © 2026 Sergey Chusov.
 * VFA®, a registered trademark.
 * Russian Federation Registration No. 1282095.
 * Version 1.0.0.
 * Licensed under CC BY-NC-ND 4.0
 * (Attribution-NonCommercial-NoDerivatives).
 * https://creativecommons.org/licenses/by-nc-nd/4.0
 * SPDX-License-Identifier: CC-BY-NC-ND-4.0
 ***************************************************/

// Класс, параметризуемый шириной адреса и данных.
// Параметры определяют размерность полей.
class packet #(DATA_WIDTH = 32, ADDR_WIDTH = 32);
    rand bit [DATA_WIDTH-1:0] data;
    rand bit [ADDR_WIDTH-1:0] addr;
endclass

//  ----------------- Важно! -----------------
// | При проектировании верификационных       |
// | окружений с использованием классов па-   |
// | раметризация применяется в крайних слу-  |
// | чаях (не касается параметризации типом), |
// | так как значительно усложняет процесс    |
// | проектирования и отладки.                |
//  ----------------- Важно! -----------------

//  ----------------- Важно! -----------------
// | Параметры определяют тип класса, то есть |
// | packet#(8, 8) и packet#(16, 16) - раз-   |
// | ные типы. В примере ниже $cast() завер-  |
// | шится с ошибкой.                         |
//  ----------------- Важно! -----------------

module tb_classes;

    packet#( 8,  8) p_8;
    packet#(16, 16) p_16;

    initial begin
        p_8  = new();
        $cast(p_16, p_8);
    end

endmodule
