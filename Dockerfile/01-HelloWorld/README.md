<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Hello, World

**Первый Dockerfile · Alpine Linux · запуск команды в контейнере**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/hello-world
cd ~/docker-projects/hello-world
touch Dockerfile
code .
# Скриншот: 01-project.png — открытый в VS Code проект с Dockerfile.
~~~

## 2. Dockerfile

~~~dockerfile
FROM alpine:latest
CMD ["echo", "Привет, Docker!"]
~~~

FROM выбирает базовый образ Alpine, а CMD задаёт команду, которая выполнится при запуске контейнера.

## 3. Сборка и запуск

~~~bash
docker build -t hello-world .
# Скриншот: 02-build.png — успешная сборка образа hello-world.
docker run --rm hello-world
# Скриншот: 03-run.png — команда и вывод «Привет, Docker!».
~~~

В терминале должна появиться строка приветствия. Параметр --rm удаляет контейнер после завершения, но сохраняет образ.


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Привет, Docker!](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/hello-world.md)

[← Ко всем лабораторным Dockerfile](../README.md)
