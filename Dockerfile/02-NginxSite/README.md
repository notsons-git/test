<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — статический сайт на Nginx

**HTML · Nginx · публикация сайта на localhost:8081**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/my-website
cd ~/docker-projects/my-website
touch Dockerfile index.html
code .
~~~
![файлы Dockerfile и index.html в VS Code](img/01-project.png)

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
~~~
![успешная сборка образа my-site](img/02-build.png)
~~~bash
docker run -d --name my-site -p 8081:80 -v "$(pwd)":/usr/share/nginx/html my-site
docker ps
~~~
![работающий контейнер my-site и проброшенный порт 8081](img/03-container.png)
![стартовая страница сайта](img/browser.png)

Открой **http://localhost:8081/**. Измени текст в index.html и обнови страницу: благодаря подключённой папке изменение должно отобразиться без пересборки образа.

## 5. Завершение

~~~bash
docker stop my-site
docker rm my-site
~~~
![контейнер my-site остановлен и удалён](img/05-cleanup.png)

## Результат

Собран Docker-образ с Nginx. Контейнер публикует статическую страницу на `localhost:8081`; локальный файл сайта подключён к контейнеру через bind mount.

[← Ко всем лабораторным Dockerfile](../README.md)