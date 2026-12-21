<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Python

**Python 3 · запуск скрипта внутри контейнера**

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
mkdir -p ~/docker-projects/my-python-app
cd ~/docker-projects/my-python-app
touch Dockerfile app.py
code .
# Скриншот: 01-project.png — Dockerfile и app.py в VS Code.
~~~

## 2. Файл app.py

**Куда вставлять:** в VS Code открой файл `app.py` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~python
print("Hello from Python in Docker!")
~~~

## 3. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~dockerfile
FROM python:3-slim
WORKDIR /app
COPY app.py .
CMD ["python", "app.py"]
~~~

## 4. Сборка и запуск

~~~bash
docker build -t my-python-app .
# Скриншот: 02-build.png — успешная сборка образа my-python-app.
docker run --rm my-python-app
# Скриншот: 03-run.png — вывод Hello from Python in Docker!.
~~~

Ожидаемый результат: **Hello from Python in Docker!**. Контейнер автоматически удалится после выполнения.


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Простое приложение на Python](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Python.md)

[← Ко всем лабораторным Dockerfile](../README.md)
