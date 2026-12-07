<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Apache в Docker

**Запуск веб-сервера · изменение стартовой страницы · управление контейнером**

</div>

**Цель:** запустить Apache HTTP Server в контейнере, открыть страницу в браузере и изменить её содержимое.

Команды Docker выполняются в PowerShell.

## 1. Проверка Docker

```powershell
docker version
docker ps -a
```

![Проверка Docker и списка контейнеров](img/docker-check.png)

## 2. Запуск Apache

```powershell
docker run -d --name my-apache -p 8081:80 httpd:2.4
docker ps
```

![Запущенный контейнер Apache](img/apache-run.png)

Открой **http://localhost:8081/**. Должна появиться стандартная стартовая страница Apache.

## 3. Изменение страницы

Войди в контейнер:

```powershell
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

![Изменённая стартовая страница Apache](img/Itworksupdated.png)

## 4. Проверка и завершение

```powershell
docker logs my-apache
docker inspect my-apache
```

![Проверка контейнера и его логов](img/apache-check.png)

Останови и удали контейнер:

```powershell
docker stop my-apache
docker rm my-apache
docker ps -a
```

![Контейнер Apache остановлен и удалён](img/apache-cleanup.png)

Образ можно оставить для следующих работ.

## Результат

Запущен Apache в Docker, проверена стартовая страница, содержимое сайта изменено изнутри контейнера. Контейнер остановлен и удалён.

[← Ко всем Docker-практическим работам](../README.md) · [Наверх](#apache-в-docker)