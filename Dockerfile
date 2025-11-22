FROM ubuntu:20.04

RUN apt-get update && apt-get install -y \
    python3 \
    build-essential \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY ci_compiler.py .
COPY runtime.s .
COPY teste_sucesso.ci .

CMD ["/bin/bash"]