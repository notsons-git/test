<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Adminer в Docker

**Веб-интерфейс для управления базой данных**

</div>

**Цель:** запустить Adminer и подключить его к отдельному контейнеру PostgreSQL через Docker-сеть.

## 1. Создание сети

```bash
docker network create adminer-net
docker network ls
# Скриншот: network-create.png — созданная сеть adminer-net
```

## 2. Запуск PostgreSQL

```bash
docker run -d --name adminer-db --network adminer-net `
  -e POSTGRES_USER=student `
  -e POSTGRES_PASSWORD=studentpass `
  -e POSTGRES_DB=labdb `
  postgres:16-alpine
docker ps
# Скриншот: postgres-run.png — работающий контейнер базы данных
```

## 3. Запуск Adminer

```bash
docker run -d --name adminer --network adminer-net -p 8083:8080 adminer:latest
docker ps
# Скриншот: adminer-run.png — оба контейнера запущены
```

Открой **http://localhost:8083/**. В форме входа укажи:

| Поле | Значение |
|---|---|
| Система | PostgreSQL |
| Сервер | `adminer-db` |
| Пользователь | `student` |
| Пароль | `studentpass` |
| База данных | `labdb` |

<!-- Скриншот: img/adminer-login.png — заполненная форма входа (без отображения пароля, если возможно) -->

## 4. Проверка подключения

После входа создай таблицу или выполни SQL-запрос:

```sql
CREATE TABLE notes (
  id SERIAL PRIMARY KEY,
  message TEXT NOT NULL
);
INSERT INTO notes (message) VALUES ('Adminer is connected');
SELECT * FROM notes;
```

<!-- Скриншот: img/adminer-table.png — таблица notes с добавленной записью -->

## 5. Завершение

```bash
docker stop adminer adminer-db
docker rm adminer adminer-db
docker network rm adminer-net
# Скриншот: cleanup.png — контейнеры и сеть удалены
```

## Результат

Создана отдельная Docker-сеть, запущены PostgreSQL и Adminer, проверено подключение и выполнение SQL-запроса через браузер.

[← Ко всем Docker-практическим работам](../README.md)