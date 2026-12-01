# Практическая работа: Welcome to Docker

## Цель

Запустить контейнер с готовым веб-приложением, проверить его работу и познакомиться с командами Alpine Linux внутри контейнера.

> Команды Docker выполняются в Ubuntu (WSL), а Alpine Linux работает внутри контейнера.

## 1. Проверка Docker

Проверим, что Docker доступен и работает:

```bash
docker version
```

![Проверка версии Docker](img/docker-check1.png)

```bash
docker info
```

![Информация о Docker](img/docker-check2.png)

## 2. Проверка порта

Проверим, свободен ли порт 8088:

```bash
netstat -tuln | grep :8088
```

![Проверка порта 8088](img/8088.png)

Если порт занят, можно использовать другой свободный порт, например 8089.

## 3. Запуск контейнера

Загрузим и запустим образ приложения:

```bash
docker run -d -p 8088:80 --name welcome-to-docker docker/welcome-to-docker
docker ps
```

![Запуск и проверка контейнера](img/dockerrun_dockerps.png)

Посмотрим доступные образы и подробную информацию о контейнере:

```bash
docker images
docker inspect welcome-to-docker
```

![Список образов и информация о контейнере](img/dockerimages_dockerinspect.png)

Откроем приложение в браузере по адресу http://localhost:8088/.

![Страница Welcome to Docker](img/welcome_page.png)

## 4. Подключение к контейнеру

Откроем командную оболочку контейнера:

```bash
docker exec -it welcome-to-docker /bin/sh
```

## 5. Информация об Alpine Linux

Посмотрим сведения о системе:

```sh
uname -a
cat /etc/os-release
```

В выводе указано название используемого дистрибутива — Alpine Linux.

![Информация об операционной системе](img/uname_cat.png)

## 6. Просмотр процессов и файлов

Запустим просмотр процессов:

```sh
top
```

Для выхода из программы нажмём клавишу `q`.

![Список процессов](img/top.png)

Посмотрим структуру файлов и каталогов:

```sh
tree
```

![Структура каталогов](img/tree.png)

## 7. Обновление системы

Обновим список пакетов и установленные пакеты:

```sh
apk update && apk upgrade
```

![Обновление пакетов Alpine](img/update_upgrade.png)

## 8. Установка и запуск Fastfetch

Установим и запустим Fastfetch:

```sh
apk add fastfetch
fastfetch
```

![Установка и запуск Fastfetch](img/apkfastfetch_fastfetch.png)

## 9. Завершение работы

Выйдем из оболочки контейнера:

```sh
exit
```

![Выход из контейнера](img/exit.png)

## Вывод

В ходе работы был запущен контейнер Welcome to Docker и проверена доступность веб-приложения. Внутри контейнера изучена Alpine Linux: просмотрены сведения об ОС, процессы и структура каталогов, обновлены пакеты и установлен Fastfetch.
