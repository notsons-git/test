<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Файловый обменник в Docker

**Подготовка файлов · подключение каталога · раздача по HTTP**

</div>

**Цель:** раздать файлы из локального каталога через Apache в Docker.

## 1. Подготовка каталога

~~~bash
mkdir -p ~/docker-file-server
cd ~/docker-file-server
echo "Hello from Docker file server" > test.txt
ls -l
~~~

![Создание каталога и тестового файла](img/files-created.png)

## 2. Запуск Apache с подключённой папкой

~~~bash
docker run -d --name my-apache-server -p 8084:80 \
  -v "$PWD":/usr/local/apache2/htdocs:ro \
  httpd:alpine
docker ps
~~~

![Запущенный контейнер Apache](img/apache-run.png)

Локальный каталог подключён внутрь контейнера в режиме только для чтения. Файлы остаются на компьютере и доступны веб-серверу.

## 3. Проверка файлового обменника

Веб-каталог доступен по адресу **http://localhost:8084/**. На главной странице Apache отображается список файлов.

![Список файлов на сайте Apache](img/localhost.png)

Файл <code>test.txt</code> также доступен напрямую по адресу **http://localhost:8084/test.txt**.

![Содержимое test.txt в браузере](img/localhost-txt.png)

Ответ сервера дополнительно проверен через терминал:

~~~bash
curl http://localhost:8084/test.txt
~~~

![Ответ curl с содержимым файла](img/curl-file.png)

## 4. Завершение

~~~bash
docker stop my-apache-server
docker rm my-apache-server
~~~

![Остановка и удаление контейнера](img/cleanup.png)

## Результат

Создан локальный каталог с тестовым файлом и подключён к Apache-контейнеру. Проверена раздача файлов через HTTP и получение содержимого через браузер и curl.

[← Ко всем Docker-практическим работам](../README.md)
