<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# PostgreSQL в Docker

**Запуск СУБД · подключение через psql · SQL-запросы**

</div>

**Цель:** развернуть PostgreSQL, подключиться к серверу и выполнить несколько SQL-команд.

## 1. Запуск PostgreSQL

```bash
docker run -d --name my-postgres -p 5432:5432 \
  -e POSTGRES_USER=student \
  -e POSTGRES_PASSWORD=studentpass \
  -e POSTGRES_DB=labdb \
  -v postgres_data:/var/lib/postgresql/data \
  postgres:16-alpine
docker ps
# Скриншот: postgres-run.png — запущенный контейнер PostgreSQL
```

## 2. Подключение к базе данных

```bash
docker exec -it my-postgres psql -U student -d labdb
```

В консоли PostgreSQL выполни:

```sql
SELECT version();
CREATE TABLE students (id SERIAL PRIMARY KEY, name TEXT);
INSERT INTO students (name) VALUES ('Alex'), ('Maria');
SELECT * FROM students;
\dt
-- Скриншот: sql-results.png — версия PostgreSQL, таблица и результаты SELECT
```

Выйди из psql:

```sql
\q
```

## 3. Проверка и завершение

```bash
docker logs my-postgres
docker volume ls
# Скриншот: postgres-check.png — логи контейнера и том postgres_data
```

```bash
docker stop my-postgres
docker rm my-postgres
# Скриншот: postgres-stop.png — контейнер остановлен и удалён
```

Том `postgres_data` оставлен для сохранения базы. При необходимости его можно подключить снова. Не удаляй том, если нужны данные.

## Результат

Запущена СУБД PostgreSQL, выполнено подключение через psql, создана таблица и проверены операции добавления и чтения записей.

[← Ко всем Docker-практическим работам](../README.md)