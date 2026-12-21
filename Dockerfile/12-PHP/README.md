<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — PHP + Apache

**PHP 8.2 · Apache · публикация веб-страницы**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У этой лабораторной отдельное имя.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/php-docker/src && cd ~/docker-projects/php-docker
touch Dockerfile src/index.php
code .
# Скриншот: 01-project.png — Dockerfile и src/index.php в VS Code.
~~~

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
# Скриншот: 02-build.png — успешная сборка PHP + Apache.
docker run -d --name php-lab -p 8086:80 php-app
docker ps
# Скриншот: 03-container.png — контейнер php-lab и опубликованный порт 8086.
# Открой http://localhost:8086/ и сделай скриншот: 04-browser.png — страница PHP с приветствием и версией PHP.
~~~

Открой **http://localhost:8086/** — должны отобразиться приветствие и версия PHP.

## 5. Завершение

~~~bash
docker stop php-lab
docker rm php-lab
# Скриншот: 05-cleanup.png — контейнер php-lab удалён.
~~~

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Приложение на PHP](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/php.md)

[← Ко всем лабораторным Dockerfile](../README.md)
