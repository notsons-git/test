<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# ALT Linux в Docker

**Загрузка образа · запуск Linux-контейнера · Fastfetch**

</div>

**Цель:** получить образ ALT Linux и изучить базовую информацию о системе внутри контейнера.

## 1. Загрузка образа

В PowerShell выполни:

```powershell
docker pull alt:sisyphus
docker images
```

![Загруженный образ ALT Linux](img/alt-image.png)

## 2. Запуск контейнера

```powershell
docker run -it --rm --name alt alt:sisyphus /bin/bash
```

Флаг `--rm` означает, что контейнер автоматически удалится после выхода из него.

## 3. Изучение системы

Внутри контейнера выполни:

```bash
cat /etc/os-release
uname -a
```

![Информация о дистрибутиве и ядре](img/alt-system1.png)

Затем проверь текущую директорию и содержимое файловой системы:

```bash
pwd
ls -la
```

![Текущая директория и список файлов](img/alt-system2.png)

## 4. Установка и запуск Fastfetch

Внутри контейнера:

```bash
apt-get update
apt-get install -y fastfetch
fastfetch
```

![Результат запуска Fastfetch](img/alt-fastfetch.png)

Выйди из контейнера:

```bash
exit
```

## Результат

Загружен образ ALT Linux, запущен временный контейнер, изучена информация об операционной системе и установлен Fastfetch.

## Полезные ссылки

- [ALT Linux Official Image на Docker Hub](https://hub.docker.com/_/alt/)
- [Dockerfile ALT Linux](https://github.com/alt-cloud/docker-brew-alt/blob/p10/x86_64/Dockerfile)

[← Ко всем Docker-практическим работам](../README.md)