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

![Созданная сеть adminer-net](img/network-create.png)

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

![Запущенный контейнер PostgreSQL](img/postgres-run.png)

## 3. Запуск Adminer

~~~bash
docker run -d --name adminer --network adminer-net -p 8083:8080 adminer:latest
docker ps
# Скриншот: adminer-run.png — оба контейнера запущены
~~~

![Запущенные контейнеры Adminer и PostgreSQL](img/adminer-run.png)

Веб-интерфейс Adminer доступен по адресу **http://localhost:8083/**. Параметры подключения к PostgreSQL:

| Поле | Значение |
|---|---|
| Система | PostgreSQL |
| Сервер | <code>adminer-db</code> |
| Пользователь | <code>student</code> |
| Пароль | <code>studentpass</code> |
| База данных | <code>labdb</code> |

![Форма входа Adminer с параметрами подключения](img/login.png)

## 4. Создание и проверка таблицы

Подключение к базе данных через клиент PostgreSQL:

~~~bash
docker exec -it adminer-db psql -U student -d labdb
~~~

SQL-запросы, выполненные в <code>psql</code>:

~~~sql
CREATE TABLE notes (
    id SERIAL PRIMARY KEY,
    message TEXT NOT NULL
);

INSERT INTO notes (message) VALUES ('Adminer is connected');

SELECT * FROM notes;
-- Скриншот: Create-table.png — таблица notes и добавленная запись
~~~

![Создание таблицы и проверка записи](img/Create-table.png)

В интерфейсе Adminer созданная таблица <code>notes</code> отображается в схеме <code>public</code>.

![Таблица notes в схеме public](img/schema.png)

Результат запроса — одна запись с текстом <code>Adminer is connected</code>. Выход из клиента PostgreSQL:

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

![Остановка и удаление контейнеров и сети](img/cleanup.png)

## Результат

Создана отдельная Docker-сеть, запущены PostgreSQL и Adminer. В базе данных создана таблица <code>notes</code> и добавлена тестовая запись. После проверки удалены созданные контейнеры и сеть.

[← Ко всем Docker-практическим работам](../README.md)
