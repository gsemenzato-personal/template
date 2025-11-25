FROM python:3.10

ARG PYTHON_ENV=my_env

ENV PYTHON_ENV=$PYTHON_ENV

# Create absolute requirements dir and copy helper files into it
RUN mkdir -p /requirements

COPY requirements.txt set_python_env.sh /requirements/

# Run the provisioning script using absolute paths (quote vars)
RUN bash /requirements/set_python_env.sh "$PYTHON_ENV"