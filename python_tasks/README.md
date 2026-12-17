# Python tasks — условия и результаты

Решения используют только стандартную библиотеку Python. Входные данные — в `data/task1` и `data/task2`.

## Задание 1 — частотный анализ кодонов

Дана кодирующая последовательность гена манула в формате FASTA (длина кратна 3,
стоп-кодон в конце) и файл с таблицей генетического кода (две колонки: кодон и
однобуквенное обозначение аминокислоты, стоп-кодоны обозначены «*»). Необходимо
посчитать число использований каждого кодона и для каждой аминокислоты (кроме
стоп-символа) вывести её наиболее частый кодон (при равенстве частот —
лексикографически первый). Формат строки: аминокислота, кодон, число
использований этого кодона; строки в лексикографическом порядке аминокислот.

Файл: [`task_1.py`](task_1.py). Запуск: `python task_1.py`.

Вывод:

```
A GCT 6
C TGT 11
D GAT 13
E GAG 4
F TTT 11
G GGT 13
H CAT 13
I ATT 24
K AAA 12
L TTA 12
M ATG 14
N AAT 15
P CCT 17
Q CAA 11
R CGT 13
S TCT 12
T ACT 10
V GTT 15
W TGG 22
Y TAT 12
```

## Задание 2 — поиск ампликона по праймерам

Даны последовательность-матрица ДНК манула в формате FASTA и файл `primers.txt`
с двумя праймерами (по одному на строке: прямой и обратный). Необходимо найти
ампликон: прямой праймер должен точно входить в матрицу; обратный комплемент
обратного праймера должен входить в матрицу правее конца прямого праймера.
Ампликоном считается участок матрицы от начала прямого праймера до конца
вхождения обратного комплемента обратного праймера. Вывести длину ампликона и
его последовательность; если праймеры не найдены или расположены в неверном
порядке, вывести «no product».

Файл: [`task_2.py`](task_2.py). Запуск: `python task_2.py`.

Вывод:

```
420 AAGGTGAGACTAGTTATCGGCGGCGAACTTTACCCGCAACATGGATATACAAATTAGTGCGAGCCGGCGGCCTCCGAATTCTAGGTACCTATCGGTCTGGTCAGTGACAACTTTACGTGTGTTGTTTAAACCAGCCTCCTCACCTGCATACTACTACATCCGTCTTTTGGCATTCTCGCACAGGTTGCCACTCAACGTACTGGACCGGCCGGATGTCGTAAGGACTTCACCGCGGCGGCTACTAGAGACTTTATGCAAGATCCCACGATGACCGCGGATAGCTTGCTGGGCGGTCGTTACTAAAGTCACGCTGCTTAGTACGGATCCGGGACGATCATTTGCCGGCTGACAGTAATTCATCCTCAGAGGCGCACATACCGGGTTTACACCGCGCGTGGAATTAGGCGCTTTGATCAGTGA
```
