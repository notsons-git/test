<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-2496ED?style=for-the-badge&logo=docker&logoColor=white&labelColor=161A13)](../README.md)
[![HOME](https://img.shields.io/badge/HOME-64748B?style=flat-square&logo=github&logoColor=white)](../../README.md)

# Welcome to Docker

**Запуск контейнера · Alpine Linux · Fastfetch**

[![CONTAINER](https://img.shields.io/badge/CONTAINER-WELCOME_TO_DOCKER-2496ED?style=flat-square&logo=docker&logoColor=white)](#3-загрузка-и-запуск-контейнера)
[![ALPINE](https://img.shields.io/badge/OS-ALPINE_LINUX-0D9488?style=flat-square&logo=alpinelinux&logoColor=white)](#5-информация-об-операционной-системе)
[![FASTFETCH](https://img.shields.io/badge/TOOL-FASTFETCH-F59E0B?style=flat-square)](#8-установка-и-запуск-fastfetch)

</div>

**Цель:** запустить веб-приложение, проверить его работу и познакомиться с командами Alpine Linux внутри контейнера.

> [!NOTE]
> Docker-команды выполняются в Ubuntu (WSL), а Alpine Linux работает внутри контейнера.

## Быстрая навигация

[![01 CHECK](https://img.shields.io/badge/01_CHECK-2496ED?style=flat-square)](#1-проверка-docker)
[![02 PORT](https://img.shields.io/badge/02_PORT-0D9488?style=flat-square)](#2-проверка-порта-8088)
[![03 RUN](https://img.shields.io/badge/03_RUN-16A34A?style=flat-square)](#3-загрузка-и-запуск-контейнера)
[![04 SHELL](https://img.shields.io/badge/04_SHELL-F59E0B?style=flat-square)](#4-вход-внутрь-контейнера)
[![05 OS](https://img.shields.io/badge/05_OS-0D9488?style=flat-square)](#5-информация-об-операционной-системе)
[![06 TOP](https://img.shields.io/badge/06_TOP-2496ED?style=flat-square)](#6-просмотр-процессов-и-файлов)
[![07 UPDATE](https://img.shields.io/badge/07_UPDATE-F59E0B?style=flat-square)](#7-обновление-пакетов-alpine)
[![08 FASTFETCH](https://img.shields.io/badge/08_FASTFETCH-0D9488?style=flat-square)](#8-установка-и-запуск-fastfetch)
[![09 EXIT](https://img.shields.io/badge/09_EXIT-64748B?style=flat-square)](#9-выход-из-контейнера)
[![10 CLEANUP](https://img.shields.io/badge/10_CLEANUP-DC5A5A?style=flat-square)](#10-завершение-работы)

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

> [!TIP]
> Если порт занят, выбери другой свободный порт, например 8089, и укажи его при запуске контейнера и в адресе браузера.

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

Для выхода нажми клавишу `q`.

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

<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_ALL_DOCKER_TASKS-2496ED?style=for-the-badge&logo=docker&logoColor=white&labelColor=161A13)](../README.md)
[![TOP](https://img.shields.io/badge/↑_TOP-64748B?style=flat-square)](#welcome-to-docker)

</div>
