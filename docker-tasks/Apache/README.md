<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Apache в Docker

**Запуск веб-сервера · изменение стартовой страницы · управление контейнером**

</div>

**Цель:** запуск Apache HTTP Server в контейнере, проверка стартовой страницы и изменение её содержимого.

Команды Docker выполнялись из Ubuntu (WSL). Для веб-сервера использовался образ `httpd:2.4`.

## 1. Проверка Docker

~~~bash
docker version
docker ps -a
~~~

![Проверка Docker и списка контейнеров](img/docker-check.png)

## 2. Запуск Apache

~~~bash
docker run -d --name my-apache -p 8081:80 httpd:2.4
docker ps
~~~

![Запущенный контейнер Apache](img/apache-run.png)

Стандартная стартовая страница Apache доступна по адресу **http://localhost:8081/**.

## 3. Изменение страницы

В контейнере открыт командный интерпретатор Bash:

~~~bash
docker exec -it my-apache bash
~~~

В контейнер установлен редактор micro, после чего открыт файл стартовой страницы:

~~~bash
apt update && apt install -y micro
micro /usr/local/apache2/htdocs/index.html
~~~

В файле `/usr/local/apache2/htdocs/index.html` размещена следующая HTML-страница:

~~~html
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
~~~

После изменения файла командная оболочка контейнера завершена:

~~~bash
exit
~~~

Обновлённая страница доступна по адресу **http://localhost:8081/**.

![Изменённая стартовая страница Apache](img/Itworksupdated.png)

## 4. Проверка и завершение

Состояние контейнера и журналы:

~~~bash
docker logs my-apache
docker inspect my-apache
~~~

![Проверка контейнера и его логов](img/apache-check.png)

Контейнер остановлен и удалён:

~~~bash
docker stop my-apache
docker rm my-apache
docker ps -a
~~~

![Контейнер Apache остановлен и удалён](img/apache-cleanup.png)

## Результат

Запущен Apache в Docker, проверена стандартная стартовая страница, содержимое сайта изменено изнутри контейнера. После проверки контейнер остановлен и удалён.

[← Ко всем Docker-практическим работам](../README.md) · [Наверх](#apache-в-docker)
