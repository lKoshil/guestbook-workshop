FROM python:3.12-slim

WORKDIR /app

# Устанавливаем uv прямо в образ
COPY --from=ghcr.io/astral-sh/uv:latest /uv /uvx /bin/

# Включаем оптимизации для uv
ENV UV_COMPILE_BYTECODE=1 UV_LINK_MODE=copy

# Копируем файлы зависимостей (для кэширования слоя)
COPY pyproject.toml uv.lock .python-version ./

# Устанавливаем зависимости (только production, без dev-пакетов и без сборки самого проекта)
RUN uv sync --frozen --no-dev --no-install-project

# Копируем остальной код приложения
COPY . .

# Запускаем приложение на 0.0.0.0 (обязательно для Docker!)
CMD ["uv", "run", "uvicorn", "main:app", "--host", "0.0.0.0", "--port", "8000"]