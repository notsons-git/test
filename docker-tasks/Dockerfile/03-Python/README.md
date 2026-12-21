<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Python

**Python 3 · запуск скрипта внутри контейнера**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/my-python-app
cd ~/docker-projects/my-python-app
touch Dockerfile app.py
code .
~~~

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
docker run --rm my-python-app
~~~

Ожидаемый результат: **Hello from Python in Docker!**. Контейнер автоматически удалится после выполнения.

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Файлы app.py и Dockerfile |
| 02-build.png | Сборка образа my-python-app |
| 03-run.png | Вывод скрипта Python из контейнера |

## Результат

Покажи структуру проекта, сборку Docker-образа и успешный запуск приложения. Для веб-приложений добавь страницу в браузере, для графических — открытое окно.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Простое приложение на Python](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Python.md)

[← Ко всем лабораторным Dockerfile](../README.md)
