FROM python:3.13-slim

COPY --from=ghcr.io/astral-sh/uv:latest /uv /usr/local/bin/uv

WORKDIR /app

# Install dependencies first, so this layer is cached between builds
COPY pyproject.toml uv.lock ./
RUN uv sync --locked --no-install-project --dev

COPY . .

# Install the project and run the tests; a failing test fails the build
RUN uv sync --locked --dev && uv run pytest

CMD ["uv", "run", "python", "-m", "hackproj"]