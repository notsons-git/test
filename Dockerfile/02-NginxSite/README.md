<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — статический сайт на Nginx

**HTML · Nginx · публикация сайта на localhost:8081**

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
mkdir -p ~/docker-projects/my-website
cd ~/docker-projects/my-website
touch Dockerfile index.html
code .
# Скриншот: 01-project.png — файлы Dockerfile и index.html в VS Code.
~~~

Структура: Dockerfile и index.html в одной папке.

## 2. Файл index.html

**Куда вставлять:** в VS Code открой файл `index.html` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~html
<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="UTF-8">
  <title>Мой сайт в Docker</title>
</head>
<body>
  <h1>Привет из контейнера!</h1>
  <p>Это статический сайт, опубликованный через Nginx.</p>
</body>
</html>
~~~

## 3. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
~~~

## 4. Сборка и запуск

~~~bash
docker build -t my-site .
# Скриншот: 02-build.png — успешная сборка образа my-site.
docker run -d --name my-site -p 8081:80 -v "$(pwd)":/usr/share/nginx/html my-site
docker ps
# Скриншот: 03-container.png — работающий контейнер my-site и проброшенный порт 8081.
# Открой http://localhost:8081/ и сделай скриншот: 04-browser.png — стартовая страница сайта.
~~~

Открой **http://localhost:8081/**. Измени текст в index.html и обнови страницу: благодаря подключённой папке изменение должно отобразиться без пересборки образа.

## 5. Завершение

~~~bash
docker stop my-site
docker rm my-site
# Скриншот: 05-cleanup.png — контейнер my-site остановлен и удалён.
~~~


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Статический сайт на веб-сервере Nginx](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/my-site.md)

[← Ко всем лабораторным Dockerfile](../README.md)
