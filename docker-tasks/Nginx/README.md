<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Nginx в Docker

**Загрузка образа · запуск веб-сервера · управление контейнерами**

</div>

**Цель:** запуск веб-сервера Nginx в Docker-контейнере и изучение основных команд управления Docker.

Команды Docker выполнялись из Ubuntu (WSL). Использовался образ `nginx:alpine`, основанный на Alpine Linux.

## Содержание

1. [Проверка Docker](#1-проверка-docker)
2. [Проверка контейнеров и образов](#2-проверка-контейнеров-и-образов)
3. [Получение образа Nginx](#3-получение-образа-nginx)
4. [Создание и запуск контейнера](#4-создание-и-запуск-контейнера)
5. [Диагностика контейнера](#5-диагностика-контейнера)
6. [Проверка Alpine Linux внутри контейнера](#6-проверка-alpine-linux-внутри-контейнера)
7. [Управление контейнером](#7-управление-контейнером)
8. [Запуск второго контейнера](#8-запуск-второго-контейнера)
9. [Удаление контейнеров](#9-удаление-контейнеров)

## 1. Проверка Docker

~~~bash
docker version
~~~

![Проверка версии Docker](img/docker-check1.png)

~~~bash
docker info
~~~

![Общая информация о Docker](img/docker-check2.png)

## 2. Проверка контейнеров и образов

~~~bash
docker ps -a
docker images
~~~

## 3. Получение образа Nginx

Поиск образа:

~~~bash
docker search nginx
~~~

![Поиск образа Nginx](img/dockersearch.png)

Загрузка Alpine-варианта:

~~~bash
docker pull nginx:alpine
~~~

![Загрузка образа Nginx](img/dockerpull.png)

Список загруженных образов:

~~~bash
docker images
~~~

![Список загруженных образов](img/dockerimages.png)

Подробная информация об образе:

~~~bash
docker image inspect nginx:alpine
~~~

## 4. Создание и запуск контейнера

~~~bash
docker run -d --name my-nginx -p 80:80 nginx:alpine
docker ps
~~~

![Запуск контейнера и проверка состояния](img/run_ps.png)

Стартовая страница сервера доступна по адресу **http://localhost/**.

![Стартовая страница Nginx в браузере по адресу localhost](img/localhost.png)

Ответ сервера также проверен через терминал:

~~~bash
curl http://localhost/
~~~

![Проверка ответа Nginx через curl](img/curl_localhost.png)

## 5. Диагностика контейнера

Для проверки состояния контейнера использовались следующие команды:

~~~bash
docker inspect my-nginx
docker logs my-nginx
docker top my-nginx
docker stats my-nginx
~~~

## 6. Проверка Alpine Linux внутри контейнера

Командная оболочка контейнера:

~~~bash
docker exec -it my-nginx /bin/sh
~~~

Сведения об операционной системе:

~~~sh
uname -a
cat /etc/os-release
~~~

В выводе указана Alpine Linux.

Выход из контейнера:

~~~sh
exit
~~~

## 7. Управление контейнером

Остановка и проверка состояния:

~~~bash
docker stop my-nginx
docker ps -a
~~~

Перезапуск:

~~~bash
docker restart my-nginx
docker ps
~~~

После перезапуска веб-сервер снова отвечал на запросы.

## 8. Запуск второго контейнера

Второй контейнер создан из того же образа с другим именем и портом:

~~~bash
docker run -d --name nginx-my -p 81:80 nginx:alpine
docker ps
~~~

Стартовая страница второго контейнера доступна по адресу **http://localhost:81/**. Оба контейнера используют один образ, но имеют разные имена и порты.

## 9. Удаление контейнеров

~~~bash
docker stop my-nginx nginx-my
docker rm my-nginx nginx-my
docker ps -a
~~~

## Результат

Загружен образ Nginx на базе Alpine Linux, запущен веб-сервер в Docker-контейнере. Проверены работа сервера, сведения об образе и контейнере, журналы и процессы. Выполнены остановка, перезапуск, запуск второго контейнера и удаление созданных контейнеров.

[← Ко всем Docker-практическим работам](../README.md) · [Наверх](#nginx-в-docker)
