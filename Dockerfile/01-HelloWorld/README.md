<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Hello, World

**Первый Dockerfile · Alpine Linux · запуск команды в контейнере**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/hello-world
cd ~/docker-projects/hello-world
touch Dockerfile
code .
~~~
![открытый в VS Code проект с Dockerfile](img/01-project.png)

## 2. Dockerfile

~~~dockerfile
FROM alpine:latest
CMD ["echo", "Привет, Docker!"]
~~~

FROM выбирает базовый образ Alpine, а CMD задаёт команду, которая выполнится при запуске контейнера.

## 3. Сборка и запуск

~~~bash
docker build -t hello-world .
~~~
![успешная сборка образа hello-world](img/02-build.png)
~~~bash
docker run --rm hello-world
~~~

В терминале должна появиться строка приветствия. Параметр --rm удаляет контейнер после завершения, но сохраняет образ.

## Результат

Создан Docker-образ `hello-world` на основе Alpine Linux. Dockerfile задаёт команду `echo`, которая выводит приветствие при запуске контейнера.

[← Ко всем лабораторным Dockerfile](../README.md)