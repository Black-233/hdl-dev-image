# Containerfile
# author: melon

# image base
FROM debian:trixie-slim

# necessary and useful tools
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    make \
    iverilog yosys \
    python3 python3-venv && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

RUN python3 -m venv /opt/venv && \
    /opt/venv/bin/pip install --no-cache-dir cocotb
ENV PATH="/opt/venv/bin:$PATH"

WORKDIR /workspace

CMD ["/bin/bash"]
