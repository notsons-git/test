<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-2496ED?style=for-the-badge&logo=docker&logoColor=white&labelColor=161A13)](../README.md)
[![HOME](https://img.shields.io/badge/HOME-64748B?style=flat-square&logo=github&logoColor=white)](../../README.md)

# Nginx в Docker

**Загрузка образа · запуск веб-сервера · управление контейнерами**

[![NGINX](https://img.shields.io/badge/IMAGE-NGINX-16A34A?style=flat-square&logo=nginx&logoColor=white)](#3-получение-образа-nginx)
[![ALPINE](https://img.shields.io/badge/BASE-ALPINE-0D9488?style=flat-square&logo=alpinelinux&logoColor=white)](#6-проверка-alpine-linux-внутри-контейнера)
[![DOCKER](https://img.shields.io/badge/ENGINE-DOCKER-2496ED?style=flat-square&logo=docker&logoColor=white)](#1-проверка-docker)

</div>

**Цель:** получить образ Nginx, запустить веб-сервер в контейнере и освоить основные команды управления Docker.

> [!NOTE]
> Используется образ `nginx:alpine`: Alpine Linux находится внутри контейнера, а команды Docker выполняются из Ubuntu (WSL).

## Быстрая навигация

[![01 CHECK](https://img.shields.io/badge/01_CHECK-2496ED?style=flat-square)](#1-проверка-docker)
[![02 CONTAINERS](https://img.shields.io/badge/02_CONTAINERS-0D9488?style=flat-square)](#2-проверка-имеющихся-контейнеров-и-образов)
[![03 IMAGE](https://img.shields.io/badge/03_IMAGE-16A34A?style=flat-square)](#3-получение-образа-nginx)
[![04 RUN](https://img.shields.io/badge/04_RUN-F59E0B?style=flat-square)](#4-создание-и-запуск-контейнера)
[![05 INSPECT](https://img.shields.io/badge/05_INSPECT-2496ED?style=flat-square)](#5-проверка-контейнера)
[![06 ALPINE](https://img.shields.io/badge/06_ALPINE-0D9488?style=flat-square)](#6-проверка-alpine-linux-внутри-контейнера)
[![07 CONTROL](https://img.shields.io/badge/07_CONTROL-F59E0B?style=flat-square)](#7-управление-контейнером)
[![08 SECOND](https://img.shields.io/badge/08_SECOND-16A34A?style=flat-square)](#8-запуск-второго-контейнера)
[![09 CLEANUP](https://img.shields.io/badge/09_CLEANUP-DC5A5A?style=flat-square)](#9-удаление-контейнеров)

## 1. Проверка Docker

```bash
docker version
```

![Проверка версии Docker](img/docker-check1.png)

```bash
docker info
```

![Общая информация о Docker](img/docker-check2.png)

## 2. Проверка имеющихся контейнеров и образов

```bash
docker ps -a
docker images
```

> [!WARNING]
> Не удаляй все контейнеры и образы компьютера: это может затронуть другие проекты. Удалять нужно только контейнеры, созданные для этой практической работы.

Если контейнер `my-nginx` уже существует и относится к этой работе, его можно остановить и удалить:

```bash
docker stop my-nginx
docker rm my-nginx
```

## 3. Получение образа Nginx

Найти доступные варианты образа:

```bash
docker search nginx
```

![Поиск образа Nginx](img/dockersearch.png)

Загрузить Alpine-вариант Nginx:

```bash
docker pull nginx:alpine
```

![Загрузка образа Nginx](img/dockerpull.png)

Проверить загруженные образы:

```bash
docker images
```

![Список загруженных образов](img/dockerimages.png)

Посмотреть подробную информацию об образе:

```bash
docker image inspect nginx:alpine
```

## 4. Создание и запуск контейнера

Запустить Nginx в фоновом режиме:

```bash
docker run -d --name my-nginx -p 80:80 nginx:alpine
docker ps
```

![Запуск контейнера и проверка состояния](img/run_ps.png)

> [!TIP]
> Если порт 80 занят, используй свободный порт 8080: `-p 8080:80`. Тогда открой в браузере `http://localhost:8080/`.

При стандартном запуске открой **http://localhost/**

![Стартовая страница Nginx в браузере по адресу localhost](img/localhost.png)

Проверить ответ сервера через терминал:

```bash
curl http://localhost/
```

![Проверка ответа Nginx через curl](img/curl_localhost.png)

## 5. Проверка контейнера

<details>
<summary><strong>🔍 Дополнительная диагностика контейнера</strong></summary>

Подробная информация:

```bash
docker inspect my-nginx
```

Журналы контейнера:

```bash
docker logs my-nginx
```

Процессы внутри контейнера:

```bash
docker top my-nginx
```

Использование ресурсов:

```bash
docker stats my-nginx
```

Для выхода из режима статистики нажми Ctrl+C.

</details>

## 6. Проверка Alpine Linux внутри контейнера

Открыть командную оболочку:

```bash
docker exec -it my-nginx /bin/sh
```

Посмотреть информацию об ОС:

```sh
uname -a
cat /etc/os-release
```

В выводе должна быть указана Alpine Linux.

Выйти из контейнера:

```sh
exit
```

## 7. Управление контейнером

Остановить контейнер и проверить его состояние:

```bash
docker stop my-nginx
docker ps -a
```

Перезапустить и снова проверить:

```bash
docker restart my-nginx
docker ps
```

После перезапуска веб-сервер снова должен отвечать на запросы.

## 8. Запуск второго контейнера

Создать ещё один контейнер из того же образа, но с другим именем и портом:

```bash
docker run -d --name nginx-my -p 81:80 nginx:alpine
docker ps
```

Открыть второй контейнер: **http://localhost:81/**

Оба контейнера используют один образ, но имеют разные имена и порты.

## 9. Удаление контейнеров

Остановить и удалить только контейнеры этой работы:

```bash
docker stop my-nginx nginx-my
docker rm my-nginx nginx-my
docker ps -a
```

<details>
<summary><strong>Необязательно: удалить образ Nginx</strong></summary>

Если образ больше не понадобится:

```bash
docker rmi nginx:alpine
```

Его можно оставить для следующих практических работ, чтобы не загружать повторно.

</details>

## Результат

Был загружен образ Nginx на базе Alpine Linux, создан и запущен веб-сервер в Docker-контейнере. Проверены работа сервера, сведения об образе и контейнере, журналы и процессы. Выполнены остановка, перезапуск, запуск второго контейнера и очистка созданных ресурсов.

<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_ALL_DOCKER_TASKS-2496ED?style=for-the-badge&logo=docker&logoColor=white&labelColor=161A13)](../README.md)
[![TOP](https://img.shields.io/badge/↑_TOP-64748B?style=flat-square)](#nginx-в-docker)

</div>
