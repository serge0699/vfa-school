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

`include "common_resource_db.sv"

module tb_resource_db;

    `include "checker.svhp"

    initial begin

        wait (sync_q.size() == 1); // Не убирайте данную строку.

        //  ----------------------- TODO ------------------------
        // | Отправьте в базу ресурсов сообщение типа string,    |
        // | в котором будет написано "Hello, Alice!".           |
        // | Ключ для базы ресурсов: "to_alice.hello_from_bob".  |
        //  ----------------------- TODO ------------------------



        //  ----------------------- TODO ------------------------
        // | Получите из базы ресурсов сообщение типа string,   |
        // | ключ для базы ресурсов: "to_bob.hello_from_alice". |
        // | Что в нем написано?                                |
        //  ----------------------- TODO ------------------------



        //  ----------------------- TODO ------------------------
        // | Отправьте в базу ресурсов значение типа int, равное |
        // | 128. Ключ для базы ресурсов: "numbers.my_number".   |
        //  ----------------------- TODO ------------------------



        //  ----------------------- TODO ------------------------
        // | Получите из базы ресурсов сообщение типа int, ключ  |
        // | для базы ресурсов: "numbers.my_new_number". Чему    |
        // | равно значение числа?                               |
        //  ----------------------- TODO ------------------------



        void'(sync_q.pop_front()); // Не убирайте данную строку.
        
    end

endmodule
