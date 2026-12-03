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

// Sequencer хранит конфигурацию агента.

class load_sequencer_base extends
    common_sequencer#(load_seq_item_base);

    // Конфигурация агента.

    //  ----------------------- TODO -----------------------
    // | Добавьте поле ~cfg~ типа ~load_agent_cfg_base~ для |
    // | хранения конфигурации агента.                      |
    //  ----------------------- TODO -----------------------

    // TODO: Объявление.

    // Объявление конструктора обязательно, так как
    // конструктор родительского класса содержит аргументы.
    function new(string name, common_component parent);
        super.new(name, parent);
    endfunction

endclass
