# Протокол чистой технической проверки

Кейс C2, C2-LR09. Linux, GNU C++ 14.2.0, CMake 3.31.6. Новая копия исходников и отдельный пустой каталог сборки. Обе цели собраны. Это техническая проверка, не подпись однокурсника и не запуск на Windows.

Команды из корня проекта:

```sh
cmake -S . -B build
cmake --build build
ctest --test-dir build -V
./build/workshop < data/C2.txt
./build/level < docs/experiment.txt
```

Фактический вывод каркаса:

```text
INPUT: LEVEL;0
INPUT: LEVEL;100
INPUT: LEVEL;101
INPUT: LEVEL;abc
INPUT: LEVEL;24
LINES=5
```

Фактический вывод прототипа на опыте из ЛР 8:

```text
OK 100
ERR FORMAT
ERR RANGE
ERR FORMAT
OK 24
```

| Проверка | Факт |
|---|---|
| T02, LEVEL;100 | OK 100 |
| T03, LEVEL;101 | ERR RANGE |
| T08, LEVEL;101 затем LEVEL;24 | ERR RANGE, затем OK 24 |
| T01–T14 | Все 14 сценариев прошли; T11 отдельно в режиме файла и stdin |
| CTest | 1 набор из 1 прошёл, включая проверку каркаса |

Полные описания входов — в [матрице](trace.md). Для командной приёмки другой участник повторяет запуск и записывает фактический комментарий в своём PR.
