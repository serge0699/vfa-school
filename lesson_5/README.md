## Примеры

- [`00_intf`](./examples/00_intf/): Генерация входных воздействий при помощи интерфейса последовательностного сумматора.
- [`01_virtual_intf`](./examples/01_virtual_intf/): Обращение драйвера и монитора к статическому интерфейсу через виртуальные интерфейсы.
- [`02_virtual_intf`](./examples/02_virtual_intf/): Помещение ссылки на статический интерфейс в базу ресурсов и получение её компонентами окружения.
- [`04_axis_loopback`](./examples/04_axis_loopback/): Подключение master `agent` и slave `agent` к одному интерфейсу для их взаимной проверки.
- [`05_axis_pow`](./examples/05_axis_pow/): Верификационное окружение AXI-Stream модуля возведения в пятую степень на основе ООП.
- [`06_axis_decimator`](./examples/06_axis_decimator/): Верификационное окружение AXI-Stream прореживателя на основе ООП.

## Задания

- [`00_axis_loopback`](./tasks/00_axis_loopback/): Реализация AXI-Stream master/slave агента и тестового сценария loopback.
- [`01_axis_decimator`](./tasks/01_axis_decimator/): Верификация AXI-Stream прореживателя, реализация компонентов агента `load`, доработка `scoreboard`, окружения и тестов.
