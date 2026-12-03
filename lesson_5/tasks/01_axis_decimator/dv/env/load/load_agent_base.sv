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

// Класс agent. Содержит sequencer, driver и monitor.
// Агент load имеет только активную конфигурацию,
// так что поле ~is_active~ не участвует в построении
// агента.

class load_agent_base extends common_agent;

    // Конфигурация агента.
    load_agent_cfg_base cfg;

    // Handle компонентов.
    load_sequencer_base sqr;
    load_driver_base    drv;
    load_monitor_base   mon;

    // Объявление конструктора обязательно, так как
    // конструктор родительского класса содержит аргументы.
    function new(string name, common_component parent);
        super.new(name, parent);
    endfunction
        
    // Функция сборки.
    
    //  ---------------------- Важно! -----------------------
    // | Обратите внимание на доступ к базе ресурсов при     |
    // | помощи ~get_full_name()~. Данная функция возвращает |
    // | полное иерархическое имя компонента в верификаци-   |
    // | ционном окружении.                                  |
    //  ---------------------- Важно! -----------------------

    //  ---------------------- Важно! -----------------------
    // | Подход в формировании ключа для базы ресурсов обес- |
    // | печивает максимальную гибкость при переиспользова-  |
    // | нии, т.к. значение ключа зависит от иерархии окру-  |
    // | жения.                                              |
    //  ---------------------- Важно! -----------------------

    //  ---------------------- TODO -----------------------
    // | 1. Получите конфигурацию из базы ресурсов и       |
    // |    выведите ее через ~print_config_info()~.       |
    // | 2. Создайте sequencer, driver и monitor.          |
    // | 3. Передайте всем компонентам конфигурацию, затем |
    // |    вызовите их методы ~build()~.                  |
    // |                                                   |
    // | В качестве примера используйте AXI-Stream agent:  |
    // | common/dv/axis/env/axis_agent_base.sv.            |
    //  ---------------------- TODO -----------------------

    virtual function void build();

        // TODO: Реализация метода.

    endfunction

    // Соединение sequencer и driver.

    //  ----------------------- TODO ------------------------
    // | Соедините driver и sequencer для передачи запросов  |
    // | и ответов. Вызовите методы ~connect()~ компонентов. |
    //  ----------------------- TODO ------------------------

    virtual function void connect();

        // TODO: Реализация метода.

    endfunction

    // Метод запуска.

    //  ----------------------- TODO -----------------------
    // | Параллельно запустите driver, sequencer и monitor. |
    //  ----------------------- TODO -----------------------

    virtual task run();

        // TODO: Реализация метода.

    endtask
    
    // Функция вывода информации о конфигурации.
    // Может быть переопределена наследником.
    virtual function void print_config_info();
        $display($sformatf("%s",
            {  " ---------------------------------------",
             "\n| Load agent was configured with: ",
             "\n ---------------------------------------",
                        cfg.convert2string(),
             "\n----------------------------------------"      
            }));
    endfunction

endclass
