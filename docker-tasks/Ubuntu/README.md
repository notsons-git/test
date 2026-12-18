<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Ubuntu в Docker

**Запуск временного контейнера · команды Linux · Neofetch**

</div>

**Цель:** запустить Ubuntu в Docker, изучить сведения об операционной системе и проверить работу утилиты Neofetch.

## 1. Загрузка образа и запуск контейнера

Загружен официальный образ Ubuntu 24.04:

~~~bash
docker pull ubuntu:24.04
docker images
~~~

![Образ ubuntu:24.04 в списке Docker images](img/ubuntu-image.png)

Контейнер запущен в интерактивном режиме:

~~~bash
docker run -it --name ubuntu-lab ubuntu:24.04 bash
~~~

## 2. Изучение операционной системы

Внутри контейнера получены сведения о версии Ubuntu, ядре и текущей директории:

~~~bash
cat /etc/os-release
uname -a
pwd
~~~

![Сведения об Ubuntu и ядре Linux](img/ubuntu-system.png)

## 3. Установка и запуск Neofetch

В контейнере обновлён список пакетов, установлена и запущена утилита Neofetch:

~~~bash
apt update
apt install -y neofetch
neofetch
~~~

Вывод содержит версию Ubuntu, ядро WSL2, сведения о процессоре и объёме памяти.

![Результат запуска Neofetch в Ubuntu](img/fastfetch.png)

## 4. Завершение работы

Контейнер остановлен и удалён:

~~~bash
docker stop ubuntu-lab
docker rm ubuntu-lab
docker ps -a
~~~

![Остановка и удаление контейнера Ubuntu](img/cleanup.png)

## Результат

Загружен образ Ubuntu 24.04, запущен контейнер, изучены сведения об операционной системе и ядре. Установлена и запущена утилита Neofetch. После проверки контейнер остановлен и удалён.

[← Ко всем Docker-практическим работам](../README.md)
