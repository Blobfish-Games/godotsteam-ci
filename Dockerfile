FROM ubuntu:24.04
LABEL author="https://github.com/aBARICHELLO/godot-ci/graphs/contributors"

USER root
ENV DEBIAN_FRONTEND=noninteractive
ENV DOTNET_CLI_TELEMETRY_OPTOUT=1
ENV DOTNET_NOLOGO=1
RUN apt-get update && apt-get -y upgrade
RUN apt-get install -y --no-install-recommends \
    xvfb libxcursor-dev libxinerama-dev libxi-dev \
    libdbus-1-3 libxrandr2 libgl1 libgssapi-krb5-2 \
    ca-certificates \
    dotnet-sdk-8.0 \
    git \
    git-lfs \
    python3 \
    python3-openssl \
    python-is-python3 \
    unzip \
    wget \
    zip \
    xz-utils
RUN rm -rf /var/lib/apt/lists/*

# Setup godotpcktool
RUN wget https://github.com/hhyyrylainen/GodotPckTool/releases/download/v2.1/godotpcktool \
    && chmod u+x godotpcktool \
    && mv godotpcktool /usr/bin/

RUN dotnet --info
