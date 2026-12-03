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

// Интерфейс AXI-Stream. Реализована поддержка сигналов
// TVALID, TREADY, TDATA, TID, TLAST.

//  --------------------- Важно! --------------------
// | Во избежание параметризации интерфейса ширина   |
// | шин фиксируется в максимально возможном значе-  |
// | нии. Такой подход называется maximum footprint. |
//  --------------------- Важно! --------------------

//  --------------------- Важно! --------------------
// | Ширина данных могла быть "захардкожена" числом. |
// | В некоторых guides именно такой подход и ис-    |
// | пользуется. Автор же советует создавать define  |
// | для подобных констант, чтобы можно было переоп- |
// | ределить его из командной строки в крайнем слу- |
// | чае. Единственное замечание - выбирайте доста-  |
// | точно уникальное имя define (например, добав-   |
// | ляйте префикс в виде имени модуля, для которо-  |
// | го создается интерфейс), т.к. иначе имена мо-   |
// | гут "конфликтовать" при использовании несколь-  |
// | ких интерфейсов в одном проекте.                |
//  --------------------- Важно! --------------------

interface axis_intf(input logic aclk, input logic aresetn);

    logic                  tvalid;
    logic                  tready;
    axis_pkg::axis_tdata_t tdata;
    axis_pkg::axis_tid_t   tid;
    logic                  tlast;

    // SystemVerilog assertions.

    // Сигнал TVALID, если был выставлен в 1,
    // должен оставаться в 1 до handshake, т.е.
    // "прихода" 1 на TREADY.
    property pTvalidStable;
        (tvalid & ~tready) |-> ##1 tvalid;
    endproperty

    // Сигнал TVALID, если был выставлен в 1,
    // полезные данные должны оставаться не-
    // изменными до handshake, т.е. "прихода"
    // 1 на TREADY.
    property pTdataStable;
        (tvalid & ~tready) |-> ##1 tdata === $past(tdata, 1);
    endproperty

    property pTidStable;
        (tvalid & ~tready) |-> ##1 tid === $past(tid, 1);
    endproperty

    property pTlastStable;
        (tvalid & ~tready) |-> ##1 tlast === $past(tlast, 1);
    endproperty

    // При наличии активного уровня сигнала сброса
    // (0) сигнал TVALID должен быть в неактивном
    // уровне (0).
    property pValidInReset;
        !aresetn |-> ~tvalid;
    endproperty

    // После "снятия" активного уровня сигнала
    // сброса сигнал TVALID может быть выставлен
    // в активный уровень (1) только на следующем
    // такте.
    property pValidAfterReset;
        $rose(aresetn) |-> ~tvalid;
    endproperty

    // Проверка с генерацией кастомного сообщения
    // со ссылкой на спецификацию. Желательно указы-
    // вать версию спецификации. В текущем примере
    // версия IHI0051B.
    apTvalidStable: assert property (@(posedge aclk) disable iff (!aresetn) pTvalidStable)
    else $error($sformatf("%s", {"Once TVALID is asserted, it must remain ",
        " asserted until the handshake occurs. (IHI0051B 2.2, p2-18)."}));

    apTdataStable: assert property (@(posedge aclk) disable iff (!aresetn) pTdataStable)
    else $error($sformatf("%s", {"The valid data bytes [TDATA] and control ",
        "information from the Transmitter must remain unchanged once TVALID has ",
            "been asserted by the Transmitter (IHI0051B 2.2.1, p2-18, Figure 2-1)."}));

    apTidStable: assert property (@(posedge aclk) disable iff (!aresetn) pTidStable)
    else $error($sformatf("%s", {"The valid data bytes and control information ",
        "[TID] from the Transmitter must remain unchanged once TVALID has been ",
            "asserted by the Transmitter (IHI0051B 2.2.1, p2-18, Figure 2-1)."}));

    apTlastStable: assert property (@(posedge aclk) disable iff (!aresetn) pTlastStable)
    else $error($sformatf("%s", {"The valid data bytes and control information ",
        "[TLAST] from the Transmitter must remain unchanged once TVALID has been ",
            "asserted by the Transmitter (IHI0051B 2.2.1, p2-18, Figure 2-1)."}));

    apValidInReset: assert property (@(posedge aclk) pValidInReset)
    else $error($sformatf("%s", {"During reset, TVALID must be driven LOW ",
        "(IHI0051B 2.8.2 Reset, p2-28)."}));

    apValidAfterReset: assert property (@(posedge aclk) disable iff (!aresetn) pValidAfterReset)
    else $error($sformatf("%s", {"A Transmitter interface must only begin ",
        "driving TVALID at a rising ACLK edge following a rising edge at which ",
            "ARESETn is asserted HIGH. (IHI0051B 2.8.2 Reset, p2-28, Figure 2-4)."}));

    // SystemVerilog covers.

    // Спецификация допускает три вариации
    // handshake или его инициации: TVALID
    // в 1 вместе TREADY в 1, TVALID в 1 до
    // TREADY в 1 и TREADY в 1 до TVALID в 1.
    property pValidAndReady;
        $rose(tvalid) && $rose(tready);
    endproperty

    property pValidNoReady;
        (tvalid && !tready) |-> ##1 (tvalid && tready);
    endproperty

    property pReadyNoValid;
        (!tvalid && tready) |-> ##1 (tvalid && tready);
    endproperty

    // Покрытие.
    cpValidAndReady: cover property (@(posedge aclk) disable iff (!aresetn) pValidAndReady);
    cpValidNoReady : cover property (@(posedge aclk) disable iff (!aresetn) pValidNoReady );
    cpReadyNoValid : cover property (@(posedge aclk) disable iff (!aresetn) pReadyNoValid );

endinterface
