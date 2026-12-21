<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Flask + Python

**Flask · зависимости · проверка HTTP**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## Перед началом

Перед сборкой запусти Docker Desktop в Windows, дождись состояния **Engine running** и открой Ubuntu WSL. Проверь команды `docker --version` и `docker info`. Если Docker не найден, сначала выполни [настройку интеграции Docker Desktop с WSL из первой лабораторной](../01-HelloWorld/README.md#0-подключение-docker-desktop-к-ubuntu-wsl).

## Как работать с файлами

Блоки `bash` — команды для терминала Ubuntu. Все остальные блоки — содержимое файлов проекта: открой файл с указанным ниже именем в VS Code, вставь туда весь код и нажми **Ctrl+S**. Не вводи содержимое файлов в терминал. После сохранения всех файлов вернись в терминал и выполняй команды сборки из папки проекта.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/simple-flask-app
cd ~/docker-projects/simple-flask-app
touch Dockerfile app.py requirements.txt .dockerignore
code .
# Скриншот: 01-project.png — файлы Dockerfile, app.py, requirements.txt и .dockerignore.
~~~

## 2. requirements.txt

**Куда вставлять:** в VS Code открой файл `requirements.txt` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~text
Flask==3.0.0
~~~

## 3. app.py

**Куда вставлять:** в VS Code открой файл `app.py` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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

**Куда вставлять:** в VS Code открой файл `.dockerignore` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~text
__pycache__
*.pyc
.git
.env
~~~

## 5. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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
# Скриншот: 02-build.png — успешная сборка Flask-образа и установка Flask.
docker run -d --name flask-lab -p 8082:5000 my-flask-app
docker ps
# Скриншот: 03-container.png — работающий контейнер flask-lab и порт 8082.
# Открой http://localhost:8082/ и сделай скриншот: 04-browser.png — главная страница Flask.
# Открой http://localhost:8082/health и сделай скриншот: 05-health.png — JSON со статусом healthy.
~~~

Открой **http://localhost:8082/**, затем **http://localhost:8082/health**. Первая страница покажет приветствие, вторая — JSON со статусом healthy.

## 7. Завершение

~~~bash
docker stop flask-lab
docker rm flask-lab
# Скриншот: 06-cleanup.png — контейнер flask-lab остановлен и удалён.
~~~


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Flask + Python (мини-проект)](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Flask%2BPython_Mini.md)

[← Ко всем лабораторным Dockerfile](../README.md)
