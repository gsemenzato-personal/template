#!/usr/bin/env bash
set -euo pipefail

PYTHON_ENV=${1:-my_env}

# Create a venv at /opt/<env> and add its activate line to root's bashrc so interactive shells activate
python3 -m venv "/opt/${PYTHON_ENV}" && \
        echo "source /opt/${PYTHON_ENV}/bin/activate" >> /root/.bashrc

# Use the venv's pip via python -m pip and install requirements from the absolute path provided by the Dockerfile COPY
/opt/${PYTHON_ENV}/bin/python -m pip install --upgrade pip && \
        /opt/${PYTHON_ENV}/bin/python -m pip install -r /requirements/requirements.txt

echo "Python virtualenv /opt/${PYTHON_ENV} created and requirements installed."