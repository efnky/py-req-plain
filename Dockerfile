FROM python:3.12-slim AS builder
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir --user -r requirements.txt

FROM python:3.12-slim AS runner
ENV PYTHONUNBUFFERED=1
WORKDIR /app
RUN useradd -u 1001 -m nonroot
COPY --from=builder /root/.local /home/nonroot/.local
COPY main.py ./
ENV PATH=/home/nonroot/.local/bin:$PATH
EXPOSE 8000
USER nonroot
CMD ["python", "main.py"]