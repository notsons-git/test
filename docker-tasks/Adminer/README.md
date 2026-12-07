<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Adminer в Docker

**Веб-интерфейс для управления базой данных**

</div>

**Цель:** запуск Adminer и подключение к отдельному контейнеру PostgreSQL через Docker-сеть.

Команды Docker выполнялись из Ubuntu (WSL). Adminer и PostgreSQL запускались в отдельных контейнерах.

## 1. Создание сети

~~~bash
docker network create adminer-net
docker network ls
# Скриншот: network-create.png — созданная сеть adminer-net
~~~

## 2. Запуск PostgreSQL

~~~bash
docker run -d --name adminer-db --network adminer-net \
  -e POSTGRES_USER=student \
  -e POSTGRES_PASSWORD=studentpass \
  -e POSTGRES_DB=labdb \
  postgres:16-alpine
docker ps
# Скриншот: postgres-run.png — работающий контейнер базы данных
~~~

## 3. Запуск Adminer

~~~bash
docker run -d --name adminer --network adminer-net -p 8083:8080 adminer:latest
docker ps
# Скриншот: adminer-run.png — оба контейнера запущены
~~~

Веб-интерфейс Adminer доступен по адресу **http://localhost:8083/**. Параметры подключения к PostgreSQL:

| Поле | Значение |
|---|---|
| Система | PostgreSQL |
| Сервер | `adminer-db` |
| Пользователь | `student` |
| Пароль | `studentpass` |
| База данных | `labdb` |

## 4. Создание и проверка таблицы

Подключение к базе данных через клиент PostgreSQL:

~~~bash
docker exec -it adminer-db psql -U student -d labdb
~~~

SQL-запросы, выполненные в `psql`:

~~~sql
CREATE TABLE notes (
    id SERIAL PRIMARY KEY,
    message TEXT NOT NULL
);

INSERT INTO notes (message) VALUES ('Adminer is connected');

SELECT * FROM notes;
-- Скриншот: Create-table.png — таблица notes и добавленная запись
~~~

Результат запроса — одна запись с текстом `Adminer is connected`. Выход из клиента PostgreSQL:

~~~sql
\q
~~~

## 5. Завершение

Контейнеры и Docker-сеть удалены:

~~~bash
docker stop adminer adminer-db
docker rm adminer adminer-db
docker network rm adminer-net
# Скриншот: cleanup.png — контейнеры и сеть удалены
~~~

## Результат

Создана отдельная Docker-сеть, запущены PostgreSQL и Adminer. В базе данных создана таблица `notes` и добавлена тестовая запись. После проверки удалены созданные контейнеры и сеть.

[← Ко всем Docker-практическим работам](../README.md)
