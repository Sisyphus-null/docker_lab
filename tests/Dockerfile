FROM python:3.12-slim
WORKDIR /tests
COPY requirements.txt .
RUN pip install -i https://mirrors.aliyun.com/pypi/simple/ -r requirements.txt
COPY . .
