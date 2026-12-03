FROM python:3.12-slim

ARG GREETING=hello
ENV GREETING=${GREETING}

WORKDIR /app
COPY app.py .

EXPOSE 8000
CMD ["python", "app.py"]
