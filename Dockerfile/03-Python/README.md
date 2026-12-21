<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Python

**Python 3 · запуск скрипта внутри контейнера**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/my-python-app
cd ~/docker-projects/my-python-app
touch Dockerfile app.py
code .
~~~
![Dockerfile и app.py в VS Code](img/01-project.png)

## 2. Файл app.py

~~~python
print("Hello from Python in Docker!")
~~~

## 3. Dockerfile

~~~dockerfile
FROM python:3-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
~~~

## 4. Сборка и запуск

~~~bash
docker build -t my-python-app .
~~~
![успешная сборка образа my-python-app](img/02-build.png)
~~~bash
docker run --rm my-python-app
~~~
![вывод Hello from Python in Docker!](img/03-run.png)

Ожидаемый результат: **Hello from Python in Docker!**. Контейнер автоматически удалится после выполнения.

## Результат

Собран образ `my-python-app`; Python-скрипт запускается внутри контейнера и выводит приветствие.

[← Ко всем лабораторным Dockerfile](../README.md)