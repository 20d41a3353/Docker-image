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

FROM apache/spark:4.1.2-scala2.13-java21-python3-r-ubuntu
USER root

# Spark home
ENV SPARK_HOME=/opt/spark
ENV PATH=$SPARK_HOME/bin:$SPARK_HOME/sbin:$PATH

# Python deps
COPY requirements.txt requirements.txt
RUN pip install --no-cache-dir -r requirements.txt

# JARs
WORKDIR /opt/spark/jars

# Delta Lake (Latest 4.3.1 for Scala 2.13)
RUN curl -L -O https://repo1.maven.org/maven2/io/delta/delta-spark_2.13/4.3.1/delta-spark_2.13-4.3.1.jar && \
    curl -L -O https://repo1.maven.org/maven2/io/delta/delta-storage/4.3.1/delta-storage-4.3.1.jar && \
# Apache Iceberg (Latest 1.11.0 for Spark 4.1 / Scala 2.13)
    curl -L -O https://repo1.maven.org/maven2/org/apache/iceberg/iceberg-spark-runtime-4.1_2.13/1.11.0/iceberg-spark-runtime-4.1_2.13-1.11.0.jar && \
# PostgreSQL JDBC (Latest 42.7.13)
    curl -L -O https://repo1.maven.org/maven2/org/postgresql/postgresql/42.7.13/postgresql-42.7.13.jar && \
# Oracle JDBC
    curl -L -O https://repo1.maven.org/maven2/com/oracle/database/jdbc/ojdbc8/23.2.0.0/ojdbc8-23.2.0.0.jar

RUN mkdir -p /opt/spark/logs /app && chown -R 185:185 /opt/spark /app
WORKDIR /app
USER 185
