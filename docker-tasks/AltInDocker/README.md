<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# ALT Linux в Docker

**Загрузка образа · запуск Linux-контейнера · команды оболочки**

</div>

**Цель:** получить образ ALT Linux и изучить базовую информацию о системе внутри контейнера.

> Доступность конкретного тега зависит от опубликованных образов. Если тег из задания не загружается, сначала проверь список тегов в Docker Hub проекта ALT Linux.

## 1. Поиск образа

```bash
docker search alt
# Скриншот: docker-search.png — результаты поиска образов ALT Linux
```

Для этой работы используется образ `alt:p10`:

```bash
docker pull alt:p10
docker images
# Скриншот: docker-pull.png — загруженный образ alt:p10
```

## 2. Запуск контейнера

```bash
docker run -it --name alt-linux alt:p10 /bin/bash
```

Если оболочка Bash отсутствует, попробуй `/bin/sh`.

## 3. Изучение системы

Внутри контейнера выполни:

```bash
cat /etc/os-release
uname -a
pwd
ls -la
# Скриншот: system-info.png — информация о дистрибутиве и файловой системе
```

Проверь менеджер пакетов:

```bash
apt-get --version
```

Выйди из контейнера:

```bash
exit
```

## 4. Проверка и удаление

```bash
docker ps -a
docker stop alt-linux
docker rm alt-linux
# Скриншот: cleanup.png — контейнер остановлен и удалён
```

## Результат

Загружен образ ALT Linux, запущен контейнер, изучены сведения об операционной системе и базовые команды Linux.

[← Ко всем Docker-практическим работам](../README.md)