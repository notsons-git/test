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
docker run --rm hello-world
~~~

В терминале должна появиться строка приветствия. Параметр --rm удаляет контейнер после завершения, но сохраняет образ.

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Dockerfile с командами FROM и CMD |
| 02-build.png | Успешная сборка образа hello-world |
| 03-run.png | Вывод приветствия после запуска контейнера |

## Результат

Покажи структуру проекта, сборку Docker-образа и успешный запуск приложения. Для веб-приложений добавь страницу в браузере, для графических — открытое окно.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Привет, Docker!](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/hello-world.md)

[← Ко всем лабораторным Dockerfile](../README.md)
