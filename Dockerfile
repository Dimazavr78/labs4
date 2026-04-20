# ЭТАП 1: Сборка приложения
FROM gcc:12 AS builder

WORKDIR /app

# Копируем исходные файлы
COPY Makefile main.c ./

# Собираем приложение
RUN make all

# ЭТАП 2: Минимальный образ для запуска
FROM debian:bookworm-slim

WORKDIR /app

# Копируем скомпилированный бинарный файл из этапа сборки
COPY --from=builder /app/word_counter .

# Устанавливаем метаданные
LABEL maintainer="[ВАШ EMAIL]"
LABEL description="Word Counter Application - Variant 5"
LABEL version="1.0"

# Программа читает из stdin, поэтому используем ENTRYPOINT
ENTRYPOINT ["./word_counter"]