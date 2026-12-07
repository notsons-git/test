<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Adminer в Docker

**Веб-интерфейс для управления базой данных**

</div>

**Цель:** запустить Adminer и подключить его к отдельному контейнеру PostgreSQL через Docker-сеть.

## 1. Создание сети

В PowerShell:

```powershell
docker network create adminer-net
docker network ls
```

<details>
<summary>Скриншот — созданная сеть</summary>

![Созданная сеть adminer-net](img/network-create.png)

</details>

## 2. Запуск PostgreSQL

Команды рассчитаны на PowerShell: для переноса строк используется обратная кавычка.

```powershell
docker run -d --name adminer-db --network adminer-net `
  -e POSTGRES_USER=student `
  -e POSTGRES_PASSWORD=studentpass `
  -e POSTGRES_DB=labdb `
  postgres:16-alpine

docker ps
```

![Запущенный контейнер PostgreSQL](img/postgres-run.png)

## 3. Запуск Adminer

```powershell
docker run -d --name adminer --network adminer-net -p 8083:8080 adminer:latest
docker ps
```

![Запущенные контейнеры PostgreSQL и Adminer](img/adminer-run.png)

Открой **http://localhost:8083/**. В форме входа укажи:

| Поле | Значение |
|---|---|
| Система | PostgreSQL |
| Сервер | `adminer-db` |
| Пользователь | `student` |
| Пароль | `studentpass` |
| База данных | `labdb` |

После входа откроется интерфейс базы данных. В этой работе SQL-запросы также были проверены через консоль PostgreSQL.

## 4. Создание и проверка таблицы

Сначала войди в контейнер PostgreSQL:

```powershell
docker exec -it adminer-db psql -U student -d labdb
```

Когда появится приглашение `labdb=#`, выполни SQL:

```sql
CREATE TABLE notes (
    id SERIAL PRIMARY KEY,
    message TEXT NOT NULL
);

INSERT INTO notes (message) VALUES ('Adminer is connected');

SELECT * FROM notes;
```

Ожидаемый результат — одна запись с текстом `Adminer is connected`.

![Создание таблицы и проверка записи](img/Create-table.png)

Выйти из консоли PostgreSQL можно командой `\\q`.

## 5. Завершение

```powershell
docker stop adminer adminer-db
docker rm adminer adminer-db
docker network rm adminer-net
```

![Остановка и удаление контейнеров](img/cleanup.png)

## Результат

Создана отдельная Docker-сеть, запущены PostgreSQL и Adminer, проверено выполнение SQL-запросов и удалены созданные контейнеры.

[← Ко всем Docker-практическим работам](../README.md)