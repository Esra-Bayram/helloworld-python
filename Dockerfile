# Temel Python imajını kullan
FROM python:3.11-slim

# Çalışma dizinini belirle
WORKDIR /app

# Gerekli dosyaları konteynıra kopyala
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY app.py .

# 8000 portunu expose et
EXPOSE 8000

# Uygulamayı başlat
CMD ["python", "app.py"]

