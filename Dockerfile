# Используем ОДИНАКОВУЮ версию Python на обоих этапах (например, 3.12-slim)
FROM python:3.14-slim AS builder

# Копируем uv
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

ENV UV_COMPILE_BYTECODE=1 \
    UV_LINK_MODE=copy

WORKDIR /app

# Копируем конфигурацию пакетов
COPY pyproject.toml uv.lock ./

# Указываем uv использовать системный Python и не пытаться собирать сам проект как пакет
RUN uv sync --frozen --no-dev --no-cache --no-install-project --python /usr/local/bin/python


# --- Финальный образ ---
FROM python:3.14-slim AS runtime

WORKDIR /app

# Копируем окружение (.venv теперь гарантированно собран под Python 3.12)
COPY --from=builder /app/.venv /app/.venv

# Копируем ваш код приложения
COPY . .

# Прокидываем пути к бинарникам виртуального окружения
ENV PATH="/app/.venv/bin:$PATH"

# Команда запуска (убедитесь, что путь к приложению совпадает)
CMD ["python","src/route/main.py"]
