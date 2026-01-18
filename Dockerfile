FROM python:3.10-slim

# ===============================
# 基础环境
# ===============================
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1
ENV TZ=Asia/Shanghai

WORKDIR /app

# ===============================
# 系统依赖（vn.py 必需）
# ===============================
RUN apt-get update && apt-get install -y \
    build-essential \
    git \
    curl \
    libgl1 \
    libglib2.0-0 \
    && rm -rf /var/lib/apt/lists/*

# ===============================
# Python 依赖
# ===============================
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# ===============================
# 复制代码
# ===============================
COPY app/ /app/

# ===============================
# 暴露 Web GUI 端口
# ===============================
EXPOSE 8000

# ===============================
# 启动（vn.py + Web GUI）
# ===============================
CMD ["uvicorn", "app.web:app", "--host", "0.0.0.0", "--port", "8000"]
