<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# MySQL в Docker

**Запуск СУБД · подключение через MySQL CLI · SQL-запросы**

</div>

**Цель:** развернуть MySQL, создать базу данных и проверить основные SQL-операции.

## 1. Запуск MySQL

```bash
docker run -d --name my-mysql -p 3306:3306 \
  -e MYSQL_ROOT_PASSWORD=rootpassword \
  -e MYSQL_DATABASE=labdb \
  -e MYSQL_USER=student \
  -e MYSQL_PASSWORD=studentpass \
  -v mysql_data:/var/lib/mysql \
  mysql:8.4
docker ps
# Скриншот: mysql-run.png — работающий контейнер MySQL
```

Первый запуск может занять некоторое время. Проверить готовность можно по логам:

```bash
docker logs my-mysql
# Скриншот: mysql-logs.png — сообщения об успешной инициализации MySQL
```

## 2. Подключение к базе данных

```bash
docker exec -it my-mysql mysql -u student -p labdb
```

Введи пароль `studentpass`, затем выполни:

```sql
SELECT VERSION();
CREATE TABLE tasks (id INT AUTO_INCREMENT PRIMARY KEY, title VARCHAR(100));
INSERT INTO tasks (title) VALUES ('First Docker task'), ('Second Docker task');
SELECT * FROM tasks;
SHOW TABLES;
-- Скриншот: mysql-queries.png — результаты запросов и список таблиц
```

Выйди командой `exit`.

## 3. Завершение

```bash
docker stop my-mysql
docker rm my-mysql
# Скриншот: mysql-cleanup.png — контейнер остановлен и удалён
```

Том `mysql_data` сохраняет данные. Не удаляй его, если хочешь сохранить базу.

## Результат

Запущен MySQL, создана база данных и таблица, выполнены запросы добавления и чтения данных.

[← Ко всем Docker-практическим работам](../README.md)