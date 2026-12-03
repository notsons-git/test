<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Welcome to Docker

**Запуск контейнера · Alpine Linux · Fastfetch**

</div>

**Цель:** запустить веб-приложение, проверить его работу и познакомиться с командами Alpine Linux внутри контейнера.

Docker-команды выполняются в Ubuntu (WSL), а Alpine Linux работает внутри контейнера.

## Содержание

1. [Проверка Docker](#1-проверка-docker)
2. [Проверка порта 8088](#2-проверка-порта-8088)
3. [Загрузка и запуск контейнера](#3-загрузка-и-запуск-контейнера)
4. [Вход внутрь контейнера](#4-вход-внутрь-контейнера)
5. [Информация об операционной системе](#5-информация-об-операционной-системе)
6. [Просмотр процессов и файлов](#6-просмотр-процессов-и-файлов)
7. [Обновление пакетов Alpine](#7-обновление-пакетов-alpine)
8. [Установка и запуск Fastfetch](#8-установка-и-запуск-fastfetch)
9. [Выход из контейнера](#9-выход-из-контейнера)
10. [Завершение работы](#10-завершение-работы)

## 1. Проверка Docker

```bash
docker version
```

![Проверка версии Docker](img/docker-check1.png)

```bash
docker info
```

![Информация о Docker](img/docker-check2.png)

## 2. Проверка порта 8088

```bash
netstat -tuln | grep :8088
```

![Проверка порта 8088](img/8088.png)

Если порт занят, выбери другой свободный порт, например 8089, и укажи его при запуске контейнера и в адресе браузера.

## 3. Загрузка и запуск контейнера

```bash
docker run -d -p 8088:80 --name welcome-to-docker docker/welcome-to-docker
docker ps
```

![Запуск и проверка контейнера](img/dockerrun_dockerps.png)

```bash
docker images
docker inspect welcome-to-docker
```

![Список образов и информация о контейнере](img/dockerimages_dockerinspect.png)

Открой приложение: **http://localhost:8088/**

![Страница Welcome to Docker](img/welcome_page.png)

## 4. Вход внутрь контейнера

```bash
docker exec -it welcome-to-docker /bin/sh
```

Следующие команды выполняются уже внутри контейнера.

## 5. Информация об операционной системе

```sh
uname -a
cat /etc/os-release
```

В выводе должно быть указано название дистрибутива — Alpine Linux.

![Информация об операционной системе](img/uname_cat.png)

## 6. Просмотр процессов и файлов

Запусти просмотр процессов:

```sh
top
```

Для выхода нажми клавишу <code>q</code>.

![Список процессов](img/top.png)

Посмотри структуру файлов:

```sh
tree
```

![Структура каталогов](img/tree.png)

## 7. Обновление пакетов Alpine

```sh
apk update && apk upgrade
```

![Обновление пакетов Alpine](img/update_upgrade.png)

## 8. Установка и запуск Fastfetch

```sh
apk add fastfetch
fastfetch
```

![Установка и запуск Fastfetch](img/apkfastfetch_fastfetch.png)

## 9. Выход из контейнера

```sh
exit
```

![Выход из контейнера](img/exit.png)

## 10. Завершение работы

Останови и удали контейнер:

```bash
docker stop welcome-to-docker
docker rm welcome-to-docker
docker ps -a
```

<details>
<summary><strong>Необязательно: удалить загруженный образ</strong></summary>

```bash
docker rmi docker/welcome-to-docker
```

Образ можно оставить, чтобы не загружать его повторно.

</details>

## Результат

Контейнер Welcome to Docker запущен, веб-страница проверена в браузере. Внутри Alpine Linux просмотрены сведения об ОС, процессы и структура каталогов, обновлены пакеты и установлен Fastfetch.

[← Ко всем Docker-практическим работам](../README.md) · [Наверх](#welcome-to-docker)
