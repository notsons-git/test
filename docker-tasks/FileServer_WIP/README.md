<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Файловый обменник в Docker

**Подготовка файлов · подключение каталога · раздача по HTTP**

</div>

**Цель:** запустить Apache в Docker и открыть файлы из локального каталога через браузер.

## 1. Подготовка каталога

```bash
mkdir -p ~/docker-file-server
cd ~/docker-file-server
echo "Hello from Docker file server" > test.txt
ls -l
# Скриншот: files-created.png — созданный файл test.txt
```

![Создание каталога и тестового файла](img/files-created.png)

## 2. Запуск Apache с подключённой папкой

```bash
docker run -d --name my-apache-server -p 8084:80 \
  -v "$PWD":/usr/local/apache2/htdocs:ro \
  httpd:alpine
docker ps
# Скриншот: apache-run.png — работающий контейнер my-apache-server
```

![Запущенный контейнер Apache](img/apache-run.png)

Каталог подключён внутрь контейнера в режиме только для чтения. Файлы остаются на компьютере и доступны веб-серверу.

## 3. Проверка файлового обменника

Открой **http://localhost:8084/**. На странице Apache отображается список файлов.

![Список файлов на сайте Apache](img/localhost.png)

Открой непосредственно **http://localhost:8084/test.txt**.

![Содержимое test.txt в браузере](img/localhost-txt.png)

Проверка ответа через терминал:

```bash
curl http://localhost:8084/test.txt
# Скриншот: curl-file.png — содержимое файла в ответе curl
```

![Ответ curl с содержимым файла](img/curl-file.png)

## 4. Завершение

```bash
docker stop my-apache-server
docker rm my-apache-server
# Скриншот: cleanup.png — контейнер остановлен и удалён
```

![Остановка и удаление контейнера](img/cleanup.png)

## Результат

Создан локальный каталог с тестовым файлом, подключённый к Apache-контейнеру. Проверена раздача файлов через HTTP и получение содержимого через браузер и curl.

[← Ко всем Docker-практическим работам](../README.md)
