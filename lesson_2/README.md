## Примеры

- [`00_fulladder`](./examples/00_fulladder/): Генерация входных воздействий для полного сумматора при помощи цикла `for()`.
- [`01_fulladder`](./examples/01_fulladder/): Генерация входных воздействий для полного сумматора при помощи цикла `repeat()`.
- [`02_fulladder`](./examples/02_fulladder/): Генерация входных воздействий для полного сумматора при помощи цикла `while()`.
- [`03_fulladder`](./examples/03_fulladder/): Генерация входных воздействий для полного сумматора при помощи цикла `forever()`.
- [`04_urandom`](./examples/04_urandom/): Заполнение переменных разной разрядности при помощи `$urandom()`.
- [`05_urandom`](./examples/05_urandom/): Реинициализация генератора случайных чисел процесса при помощи `$urandom()` с фиксированным аргументом.
- [`06_urandom_range`](./examples/06_urandom_range/): Генерация псевдослучайного числа в заданном интервале при помощи `$urandom_range()`.
- [`07_random_stability`](./examples/07_random_stability/): Стабильность рандомизации SystemVerilog.
- [`08_randomize`](./examples/08_randomize/): Рандомизация переменных различных типов при помощи `std::randomize()`.
- [`09_randomize`](./examples/09_randomize/): Рандомизация нескольких переменных совместно при помощи `std::randomize()`.
- [`10_randomize`](./examples/10_randomize/): Приведение результата рандомизации к `void` без проверки её успешности.
- [`11_randomize`](./examples/11_randomize/): Проверка успешности рандомизации через `if(!std::randomize(a, b))`.
- [`12_randomize`](./examples/12_randomize/): Ограничения на случайные значения при помощи ключевого слова `with`.
- [`13_fulladder_sync`](./examples/13_fulladder_sync/): Генерация тактового сигнала, сигнала сброса, привязка к фронтам и использование неблокирующих присваиваний.
- [`14_fulladder_sync`](./examples/14_fulladder_sync/): Сложности применения подхода «генерация → ожидание → проверка» для верификации последовательностной логики.
- [`15_mailbox`](./examples/15_mailbox/): Передача структуры между двумя процессами через типизированный `mailbox`.
- [`16_mailbox`](./examples/16_mailbox/): Передача серии случайных транзакций через типизированный `mailbox`.
- [`17_fulladder_sync`](./examples/17_fulladder_sync/): Верификация последовательностной логики на основе TBV на примере последовательностного сумматора.
- [`18_mac`](./examples/18_mac/): Верификационное окружение модуля MAC (Multiply Accumulate) на основе TBV и constrained random подхода.

## Задания

- [`00_mac`](./tasks/00_mac/): Верификация MAC на основе TBV и constrained random подхода, доработка `mailbox`, драйвера, монитора и проверки результатов.
