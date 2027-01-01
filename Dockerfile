# syntax=docker/dockerfile:1
FROM dhi.io/python:3.15-dev@sha256:7de97033c82e206e3fade055150ca6b081d12efe21f2725bdbd7918c76611944 AS builder

WORKDIR /app

COPY requirements/requirements.txt ./
RUN python -m venv /app/venv
ENV PATH="/app/venv/bin:$PATH"
RUN pip install --no-cache-dir -r requirements.txt

COPY app ./app

FROM dhi.io/python:3.15@sha256:b4f7d664c50bffe12d36d597ad8e8ac4e61c51926236b2cfa3a8a6d8e4bdf789

WORKDIR /app

COPY --from=builder /app/venv /app/venv
COPY app ./app

ENV PATH="/app/venv/bin:$PATH"

ENTRYPOINT ["/app/venv/bin/python"]
CMD ["-m", "app.gunicorn_entrypoint"]