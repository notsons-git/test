<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# MySQL в Docker

**Запуск СУБД · подключение через MySQL CLI · SQL-запросы**

</div>

**Цель:** развернуть MySQL, создать базу данных и проверить основные SQL-операции.

## 1. Запуск MySQL

~~~bash
docker run -d --name my-mysql -p 3306:3306 \
  -e MYSQL_ROOT_PASSWORD=rootpassword \
  -e MYSQL_DATABASE=labdb \
  -e MYSQL_USER=student \
  -e MYSQL_PASSWORD=studentpass \
  -v mysql_data:/var/lib/mysql \
  mysql:8.4
docker ps
~~~

![Запущенный контейнер MySQL](img/mysql-run.png)

Первичная инициализация базы данных отображается в журнале контейнера:

~~~bash
docker logs my-mysql
~~~

![Журнал инициализации MySQL](img/mysql-logs.png)

## 2. Подключение и SQL-запросы

Подключение к созданной базе данных:

~~~bash
docker exec -it my-mysql mysql -u student -p labdb
~~~

После ввода пароля `studentpass` выполнены запросы:

~~~sql
SELECT VERSION();

CREATE TABLE tasks (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100)
);

INSERT INTO tasks (title)
VALUES ('First Docker task'), ('Second Docker task');

SELECT * FROM tasks;
SHOW TABLES;
~~~

![Результаты SQL-запросов и список таблиц](img/mysql-queries.png)

Вывод подтверждает создание таблицы `tasks` и добавление двух записей. Выход из клиента MySQL:

~~~sql
exit
~~~

## 3. Завершение

~~~bash
docker stop my-mysql
docker rm my-mysql
~~~

![Остановка и удаление контейнера MySQL](img/mysql-cleanup.png)

Том `mysql_data` оставлен для сохранения базы данных.

## Результат

Запущен MySQL 8.4, создана база данных `labdb` и таблица `tasks`. Выполнены запросы создания таблицы, добавления и чтения записей. Контейнер остановлен и удалён.

[← Ко всем Docker-практическим работам](../README.md)
