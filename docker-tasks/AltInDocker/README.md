<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# ALT Linux в Docker

**Загрузка образа · запуск Linux-контейнера · Fastfetch**

</div>

**Цель:** получение образа ALT Linux и изучение базовой информации об операционной системе внутри контейнера.

Команды Docker выполнялись из Ubuntu (WSL). ALT Linux запускалась внутри временного контейнера.

## 1. Загрузка образа

~~~bash
docker pull alt:sisyphus
docker images
~~~

![Загруженный образ ALT Linux](img/alt-image.png)

## 2. Запуск контейнера

~~~bash
docker run -it --rm --name alt alt:sisyphus /bin/bash
~~~

Флаг `--rm` означает автоматическое удаление контейнера после завершения работы.

## 3. Изучение системы

Внутри контейнера получены сведения об операционной системе и ядре:

~~~bash
cat /etc/os-release
uname -a
~~~

![Информация о дистрибутиве и ядре](img/alt-system1.png)

Текущая директория и содержимое файловой системы:

~~~bash
pwd
ls -la
~~~

![Текущая директория и список файлов](img/alt-system2.png)

## 4. Установка и запуск Fastfetch

Обновление списка пакетов, установка и запуск Fastfetch:

~~~bash
apt-get update
apt-get install -y fastfetch
fastfetch
~~~

![Результат запуска Fastfetch](img/alt-fastfetch.png)

Завершение работы внутри контейнера:

~~~bash
exit
~~~

## Результат

Загружен образ ALT Linux, запущен временный контейнер, изучены сведения об операционной системе и файловой системе, установлен и запущен Fastfetch.

## Полезные ссылки

- [ALT Linux Official Image на Docker Hub](https://hub.docker.com/_/alt/)
- [Dockerfile ALT Linux](https://github.com/alt-cloud/docker-brew-alt/blob/p10/x86_64/Dockerfile)

[← Ко всем Docker-практическим работам](../README.md)
