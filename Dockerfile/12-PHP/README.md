<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — PHP + Apache

**PHP 8.2 · Apache · публикация веб-страницы**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/php-docker/src && cd ~/docker-projects/php-docker
touch Dockerfile src/index.php
code .
~~~
![Dockerfile и src/index.php в VS Code](img/01-project.png)

## 2. src/index.php

~~~php
<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="utf-8">
  <title>PHP в Docker</title>
</head>
<body>
  <h1>Привет из PHP в Docker!</h1>
  <p>Версия PHP: <?php echo phpversion(); ?></p>
  <p>Загруженные расширения: <?php echo implode(", ", get_loaded_extensions()); ?></p>
</body>
</html>
~~~

## 3. Dockerfile

~~~dockerfile
FROM php:8.2-apache
RUN docker-php-ext-install pdo_mysql mysqli
COPY src/ /var/www/html/
WORKDIR /var/www/html
EXPOSE 80
~~~

## 4. Сборка и запуск

~~~bash
docker build -t php-app .
~~~
![успешная сборка PHP + Apache](img/02-build.png)
~~~bash
docker run -d --name php-lab -p 8086:80 php-app
docker ps
~~~
![контейнер php-lab и опубликованный порт 8086](img/03-container.png)
![страница PHP с приветствием и версией PHP](img/04-browser.png)

Открой **http://localhost:8086/** — должны отобразиться приветствие и версия PHP.

## 5. Завершение

~~~bash
docker stop php-lab
docker rm php-lab
~~~
![контейнер php-lab удалён](img/05-cleanup.png)

## Результат

PHP-страница развернута в Apache-контейнере и доступна через `localhost:8086`.

[← Ко всем лабораторным Dockerfile](../README.md)