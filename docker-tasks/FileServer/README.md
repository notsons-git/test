<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Файловый обменник в Docker

**Запуск веб-интерфейса · загрузка и скачивание файлов**

</div>

**Цель:** развернуть простой файловый сервер с веб-интерфейсом и проверить доступ к общему каталогу.

## 1. Подготовка каталога

```bash
mkdir -p ~/docker-file-server
echo "File server test" > ~/docker-file-server/example.txt
ls -l ~/docker-file-server
# Скриншот: shared-folder.png — тестовый файл в общей папке
```

## 2. Запуск файлового сервера

Используется образ File Browser:

```bash
docker run -d --name file-server -p 8086:80 \
  -v "$HOME/docker-file-server":/srv \
  -v filebrowser_data:/database \
  -v filebrowser_config:/config \
  filebrowser/filebrowser:latest
docker ps
# Скриншот: filebrowser-run.png — запущенный контейнер
```

Открой **http://localhost:8086/**. При первом запуске стандартные данные входа File Browser могут отличаться в зависимости от версии образа. Проверь сообщение контейнера:

```bash
docker logs file-server
# Скриншот: filebrowser-logs.png — подсказки запуска и данные для первого входа, если они выведены
```

После входа открой общий каталог `/srv` и найди `example.txt`.

<!-- Скриншот: img/filebrowser-web.png — список файлов в веб-интерфейсе -->

## 3. Завершение

```bash
docker stop file-server
docker rm file-server
# Скриншот: cleanup.png — контейнер остановлен и удалён
```

Каталог с файлами на компьютере сохранён.

## Результат

Запущен файловый сервер File Browser, общий каталог подключён к контейнеру, проверен доступ к файлу через браузер.

[← Ко всем Docker-практическим работам](../README.md)