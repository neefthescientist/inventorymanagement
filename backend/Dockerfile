# ==========================================
# Inventra C++ Backend
# ==========================================

FROM ubuntu:24.04 AS builder

ENV DEBIAN_FRONTEND=noninteractive

ARG DROGON_VERSION=v1.9.11

RUN apt-get update && apt-get install -y \
    build-essential \
    cmake \
    ninja-build \
    git \
    ca-certificates \
    libjsoncpp-dev \
    uuid-dev \
    zlib1g-dev \
    libssl-dev \
    libpq-dev \
    libbrotli-dev \
    && rm -rf /var/lib/apt/lists/*

# Install Drogon
WORKDIR /tmp

RUN git clone \
    --branch ${DROGON_VERSION} \
    --depth 1 \
    --recurse-submodules \
    https://github.com/drogonframework/drogon.git

RUN cmake -S drogon -B drogon/build \
    -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_EXAMPLES=OFF \
    -DBUILD_TESTING=OFF \
    -DBUILD_SHARED_LIBS=OFF \
    && cmake --build drogon/build --parallel 2 \
    && cmake --install drogon/build

# Build Inventra
WORKDIR /app

COPY CMakeLists.txt .
COPY backend/ backend/
COPY engine/ engine/

RUN cmake -S . -B build \
    -G Ninja \
    -DCMAKE_BUILD_TYPE=Release \
    -DINVENTRA_BUILD_BACKEND=ON \
    -DINVENTRA_BUILD_ENGINE=ON \
    -DBUILD_TESTING=ON \
    && cmake --build build --parallel 2 \
    && ctest --test-dir build --output-on-failure

# ==========================================
# Runtime image
# ==========================================

FROM ubuntu:24.04 AS runtime

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y \
    ca-certificates \
    curl \
    libjsoncpp25 \
    libuuid1 \
    zlib1g \
    libssl3t64 \
    libpq5 \
    libbrotli1 \
    libstdc++6 \
    && rm -rf /var/lib/apt/lists/*

RUN groupadd --system inventra \
    && useradd --system \
       --gid inventra \
       --create-home \
       inventra

WORKDIR /app

COPY --from=builder \
    /app/build/backend/inventra_api \
    /app/inventra_api

ENV API_HOST=0.0.0.0
ENV API_PORT=8080

USER inventra

EXPOSE 8080

HEALTHCHECK --interval=30s \
    --timeout=5s \
    --start-period=10s \
    --retries=3 \
    CMD curl -fsS \
    http://127.0.0.1:8080/api/v1/health \
    || exit 1

ENTRYPOINT ["/app/inventra_api"]
