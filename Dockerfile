#Stage 1 -- Builder

FROM python:3.12 AS builder

WORKDIR /app

COPY requirements.txt .

RUN pip install --prefix=/install --no-cache-dir -r requirements.txt

COPY . .



#stage 2 -- Final

FROM python:3.12-slim

WORKDIR /app

COPY --from=builder /install /usr/local

COPY --from=builder /app .

EXPOSE 8000

CMD ["python", "app.py"]

