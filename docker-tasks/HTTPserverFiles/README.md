<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# HTTP-сервер для раздачи файлов

**Подготовка файлов · подключение каталога · проверка HTTP**

</div>

**Цель:** раздать файлы из локальной папки через Nginx в Docker.

## 1. Создание каталога и тестового файла

~~~bash
mkdir -p ~/docker-http-files
cd ~/docker-http-files
echo "Hello from Docker HTTP server" > test.txt
ls -l
~~~

![Создание каталога и тестового файла](img/files-created.png)

## 2. Запуск HTTP-сервера

~~~bash
docker run -d --name http-server -p 8082:80 \
  -v "$PWD":/usr/share/nginx/html:ro nginx:alpine
docker ps
~~~

![Запущенный Nginx-контейнер](img/http-server-run.png)

## 3. Проверка раздачи файла

~~~bash
curl http://localhost:8082/test.txt
~~~

![Содержимое файла в ответе curl](img/curl-file.png)

Файл <code>test.txt</code> также доступен в браузере по адресу **http://localhost:8082/test.txt**.

![Содержимое test.txt на сайте](img/localhost-hello.png)

## 4. Проверка изменения файла

~~~bash
echo "Updated content" >> test.txt
curl http://localhost:8082/test.txt
~~~

![Обновлённое содержимое файла в HTTP-ответе](img/file-updated.png)

## 5. Завершение

~~~bash
docker stop http-server
docker rm http-server
~~~

![Остановка и удаление контейнера](img/cleanup.png)

## Результат

Создана папка с тестовым файлом, подключена к Nginx-контейнеру. Проверены раздача файла через HTTP, отображение в браузере и получение обновлённого содержимого.

[← Ко всем Docker-практическим работам](../README.md)
