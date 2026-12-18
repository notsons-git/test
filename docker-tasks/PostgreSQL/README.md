<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# PostgreSQL в Docker

**Запуск СУБД · подключение через psql · создание таблицы**

</div>

**Цель:** развернуть PostgreSQL в контейнере, подключиться к серверу и создать таблицу в базе данных.

## 1. Запуск PostgreSQL

Контейнер создан на основе образа <code>postgres:16-alpine</code>. Данные базы хранятся в отдельном Docker-томе.

~~~bash
docker run -d --name my-postgres -p 5432:5432 \
  -e POSTGRES_USER=student \
  -e POSTGRES_PASSWORD=studentpass \
  -e POSTGRES_DB=labdb \
  -v postgres_data:/var/lib/postgresql/data \
  postgres:16-alpine
docker ps
~~~

![Запущенный контейнер PostgreSQL](img/postgres-run.png)

## 2. Подключение и создание таблицы

Подключение выполнено через клиент <code>psql</code>:

~~~bash
docker exec -it my-postgres psql -U student -d labdb
~~~

В базе данных создана таблица:

~~~sql
CREATE TABLE students (
    id SERIAL PRIMARY KEY,
    name TEXT
);

\dt
\q
~~~

Команда <code>\dt</code> вывела список таблиц. В схеме <code>public</code> отображается таблица <code>students</code> с владельцем <code>student</code>.

![Список таблиц PostgreSQL](img/sql-results.png)

## 3. Проверка состояния сервера

Журнал контейнера подтверждает инициализацию PostgreSQL 16 и готовность сервера принимать подключения:

~~~bash
docker logs my-postgres
~~~

![Журнал запуска PostgreSQL](img/postgres-check.png)

## 4. Завершение работы

Контейнер остановлен и удалён:

~~~bash
docker stop my-postgres
docker rm my-postgres
~~~

![Остановка и удаление контейнера PostgreSQL](img/postgres-stop.png)

Том <code>postgres_data</code> сохранён отдельно от контейнера.

## Результат

Запущен PostgreSQL 16, выполнено подключение через <code>psql</code>, создана таблица <code>students</code> и проверен список таблиц. Журнал подтвердил готовность сервера. Контейнер удалён, том с данными сохранён.

[← Ко всем Docker-практическим работам](../README.md)
