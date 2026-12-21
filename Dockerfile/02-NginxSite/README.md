<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — статический сайт на Nginx

**HTML · Nginx · публикация сайта на localhost:8081**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/my-website
cd ~/docker-projects/my-website
touch Dockerfile index.html
code .
~~~

Структура: Dockerfile и index.html в одной папке.

## 2. Файл index.html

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

~~~dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
EXPOSE 80
~~~

## 4. Сборка и запуск

~~~bash
docker build -t my-site .
docker run -d --name my-site -p 8081:80 -v "$(pwd)":/usr/share/nginx/html my-site
docker ps
~~~

Открой **http://localhost:8081/**. Измени текст в index.html и обнови страницу: благодаря подключённой папке изменение должно отобразиться без пересборки образа.

## 5. Завершение

~~~bash
docker stop my-site
docker rm my-site
~~~

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Dockerfile и index.html |
| 02-build.png | Успешная сборка образа my-site |
| 03-browser.png | Сайт открыт по адресу localhost:8081 |
| 04-update.png | Изменённый текст после обновления index.html |

## Результат

Покажи структуру проекта, сборку Docker-образа и успешный запуск приложения. Для веб-приложений добавь страницу в браузере, для графических — открытое окно.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Статический сайт на веб-сервере Nginx](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/my-site.md)

[← Ко всем лабораторным Dockerfile](../README.md)
