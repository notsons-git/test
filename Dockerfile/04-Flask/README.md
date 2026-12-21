<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Flask + Python

**Flask · зависимости · проверка HTTP**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/simple-flask-app
cd ~/docker-projects/simple-flask-app
touch Dockerfile app.py requirements.txt .dockerignore
code .
~~~
![файлы Dockerfile, app.py, requirements.txt и .dockerignore](img/01-project.png)

## 2. requirements.txt

~~~text
Flask==3.0.0
~~~

## 3. app.py

~~~python
from flask import Flask

app = Flask(__name__)

@app.route("/")
def hello():
    return "Hello, Docker! Привет из Flask!"

@app.route("/health")
def health():
    return {"status": "healthy"}, 200

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=5000)
~~~

## 4. .dockerignore

~~~text
__pycache__
*.pyc
.git
.env
~~~

## 5. Dockerfile

~~~dockerfile
FROM python:3.11-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
EXPOSE 5000
CMD ["python", "app.py"]
~~~

## 6. Сборка и запуск

~~~bash
docker build -t my-flask-app .
~~~
![успешная сборка Flask-образа и установка Flask](img/02-build.png)
~~~bash
docker run -d --name flask-lab -p 8082:5000 my-flask-app
docker ps
~~~
![работающий контейнер flask-lab и порт 8082](img/03-container.png)
![главная страница Flask](img/04-browser.png)
![JSON со статусом healthy](img/05-health.png)

Открой **http://localhost:8082/**, затем **http://localhost:8082/health**. Первая страница покажет приветствие, вторая — JSON со статусом healthy.

## 7. Завершение

~~~bash
docker stop flask-lab
docker rm flask-lab
~~~
![контейнер flask-lab остановлен и удалён](img/06-cleanup.png)

## Результат

Flask-приложение собрано в Docker-образ и запущено в контейнере. Главная страница возвращает приветствие, а маршрут `/health` — JSON со статусом `healthy`.

[← Ко всем лабораторным Dockerfile](../README.md)