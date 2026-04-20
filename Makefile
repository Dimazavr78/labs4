CC       = gcc
CFLAGS   = -std=c11 -Wall -Wextra -O2
TARGET   = word_counter
SRC      = main.c

all: $(TARGET)

$(TARGET): $(SRC)
	$(CC) $(CFLAGS) -o $(TARGET) $(SRC)

clean:
	rm -f $(TARGET)

test: $(TARGET)
	@echo "=== Запуск контрольных тестов ==="
	@echo "Тест 1 (пустая строка):" && echo "" | ./$(TARGET)
	@echo "Тест 2 (одно слово):" && echo "hello" | ./$(TARGET)
	@echo "Тест 3 (несколько слов):" && echo "one two three four" | ./$(TARGET)
	@echo "Тест 4 (лишние пробелы):" && echo "  hello    world   " | ./$(TARGET)
	@echo "=== Тесты завершены ==="

.PHONY: all clean test