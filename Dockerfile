# --- build : installation des dependances ---
FROM python:3.12-alpine AS build
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir --prefix=/install -r requirements.txt

# --- runtime : image finale minimale ---
FROM python:3.12-alpine
RUN apk upgrade --no-cache \
 && addgroup -S app && adduser -S app -G app \
 && mkdir /app && chown app:app /app
WORKDIR /app
COPY --from=build /install /usr/local
RUN pip uninstall -y setuptools pip
COPY --chown=app:app main.py .
USER app
EXPOSE 4000
CMD ["python", "main.py"]
