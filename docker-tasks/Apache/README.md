<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Apache в Docker

**Запуск веб-сервера · изменение стартовой страницы · управление контейнером**

</div>

**Цель:** запустить Apache HTTP Server в контейнере, открыть страницу в браузере и изменить её содержимое.

Команды выполняются в Ubuntu (WSL). Используется официальный образ `httpd`.

## 1. Проверка Docker

```bash
docker version
docker ps -a
# Скриншот: docker-check.png — версия Docker и список контейнеров
```

## 2. Запуск Apache

```bash
docker run -d --name my-apache -p 8081:80 httpd:2.4
docker ps
# Скриншот: apache-run.png — запущенный контейнер my-apache
```

Открой **http://localhost:8081/**. Должна появиться стандартная страница Apache.

<!-- После выполнения: скриншот img/apache-page.png — стартовая страница Apache в браузере -->

## 3. Изменение страницы

Войди в контейнер:

```bash
docker exec -it my-apache bash
```

Установи редактор и открой файл страницы:

```bash
apt update && apt install -y micro
micro /usr/local/apache2/htdocs/index.html
```

Замени содержимое на простой HTML:

```html
<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="UTF-8">
  <title>Apache в Docker</title>
</head>
<body>
  <h1>Привет из Apache!</h1>
  <p>Страница работает внутри Docker-контейнера.</p>
</body>
</html>
```

Сохрани файл (**Ctrl+S**) и выйди из редактора (**Ctrl+Q**), затем выполни:

```bash
exit
```

Обнови **http://localhost:8081/**.

<!-- Скриншот: img/apache-edited.png — изменённая страница в браузере -->

## 4. Проверка и завершение

```bash
docker logs my-apache
docker inspect my-apache
# Скриншот: apache-check.png — сведения о контейнере и логи
```

```bash
docker stop my-apache
docker rm my-apache
docker ps -a
# Скриншот: apache-cleanup.png — контейнер удалён
```

Образ можно оставить для следующих работ.

## Результат

Запущен Apache в Docker, проверена стандартная страница, содержимое сайта изменено изнутри контейнера. Контейнер остановлен и удалён.

[← Ко всем Docker-практическим работам](../README.md) · [Наверх](#apache-в-docker)