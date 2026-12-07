<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Ubuntu в Docker

**Запуск временного контейнера · команды Linux · установка пакета**

</div>

**Цель:** запустить Ubuntu в Docker и выполнить несколько команд внутри контейнера.

## 1. Загрузка и запуск

```bash
docker pull ubuntu:24.04
docker images
# Скриншот: ubuntu-image.png — загруженный образ Ubuntu
```

Запусти интерактивный контейнер:

```bash
docker run -it --name ubuntu-lab ubuntu:24.04 bash
```

## 2. Изучение системы

Внутри контейнера:

```bash
cat /etc/os-release
uname -a
pwd
ls -la
# Скриншот: ubuntu-system.png — информация об ОС и содержимое текущего каталога
```

## 3. Установка и запуск Fastfetch

```bash
apt update
apt install -y fastfetch
fastfetch
# Скриншот: fastfetch.png — результат запуска Fastfetch внутри Ubuntu
```

Выйди из контейнера:

```bash
exit
```

## 4. Завершение

```bash
docker stop ubuntu-lab
docker rm ubuntu-lab
docker ps -a
# Скриншот: cleanup.png — контейнер ubuntu-lab удалён
```

## Результат

Загружен образ Ubuntu, запущен контейнер, изучены сведения об операционной системе и установлена утилита Fastfetch.

[← Ко всем Docker-практическим работам](../README.md)