# # -----------------------------
# # Python + PySpark Code Scanner
# # -----------------------------

# FROM python:3.12-slim-bookworm

# LABEL maintainer="Abhilash"
# LABEL version="1.0"
# LABEL description="Offline Python & PySpark Code Scanner"

# # Avoid interactive prompts
# ENV DEBIAN_FRONTEND=noninteractive

# # Install Java and required utilities
# RUN apt-get update && apt-get install -y --no-install-recommends \
#     openjdk-17-jdk \
#     git \
#     curl \
#     wget \
#     unzip \
#     zip \
#     gcc \
#     g++ \
#     make \
#     procps \
#     ca-certificates \
#     && rm -rf /var/lib/apt/lists/*

# # Java configuration
# ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
# ENV PATH="${JAVA_HOME}/bin:${PATH}"

# # Python settings
# ENV PYTHONDONTWRITEBYTECODE=1
# ENV PYTHONUNBUFFERED=1
# ENV PIP_DISABLE_PIP_VERSION_CHECK=1

# # Working directory
# WORKDIR /scanner

# # Upgrade pip
# RUN pip install --no-cache-dir --upgrade pip setuptools wheel

# # Install Python tools
# RUN pip install --no-cache-dir \
#     pyspark \
#     ruff \
#     pylint \
#     black \
#     isort \
#     bandit \
#     semgrep \
#     radon \
#     vulture \
#     detect-secrets \
#     pytest \
#     pytest-cov \
#     coverage \
#     jinja2

# =======================================================================================
# =======================================================================================
# =======================================================================================
# =======================================================================================
# =======================================================================================
# -----------------------------
# Python + PySpark Code Scanner
# -----------------------------

FROM python-code-tester:latest 

LABEL maintainer="Abhilash"
LABEL version="1.0"
LABEL description="Offline Python & PySpark Code Scanner"

# Avoid interactive prompts
ENV DEBIAN_FRONTEND=noninteractive

# Install Java and required utilities


# Java configuration
ENV JAVA_HOME=/usr/lib/jvm/java-17-openjdk-amd64
ENV PATH="${JAVA_HOME}/bin:${PATH}"

# Python settings
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV PIP_DISABLE_PIP_VERSION_CHECK=1

# Working directory
WORKDIR /scanner

# Upgrade pip
COPY . .