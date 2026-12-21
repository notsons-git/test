<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# PostgreSQL + CloudBeaver

**Сборка образа PostgreSQL · подключение через веб-интерфейс**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Цель:** собрать собственный образ PostgreSQL с начальной SQL-структурой, запустить CloudBeaver Community и подключить к нему базу данных.

Работа выполняется в Ubuntu (WSL) с интеграцией Docker Desktop. Все команды ниже вводятся в терминале WSL.

## 1. Сборка образа PostgreSQL

В папке лабораторной находятся:

- `Dockerfile` — создаёт образ на основе PostgreSQL 16 Alpine и копирует SQL-файл инициализации.
- `init.sql` — создаёт таблицу `lab_notes` и добавляет две начальные записи.

Из корня локальной копии репозитория перейди в папку работы и собери образ:

~~~bash
cd docker-tasks/CloudBeaver
docker build -t cloudbeaver-postgres:1.0 .
docker images cloudbeaver-postgres
~~~

**Скриншот `img/01-build.png`:** успешная сборка образа и его наличие в списке `docker images`.

## 2. Создание Docker-сети и томов

Создай отдельную сеть для PostgreSQL и CloudBeaver. Данные базы и рабочая область CloudBeaver будут храниться в именованных томах.

~~~bash
docker network create cloudbeaver-net
docker volume create cloudbeaver_db_data
docker volume create cloudbeaver_workspace
docker network ls
docker volume ls
~~~

**Скриншот `img/02-network-volumes.png`:** созданная сеть `cloudbeaver-net` и оба тома.

## 3. Запуск PostgreSQL

~~~bash
docker run -d --name cloudbeaver-db \
  --network cloudbeaver-net \
  -e POSTGRES_USER=student \
  -e POSTGRES_PASSWORD=studentpass \
  -e POSTGRES_DB=labdb \
  -v cloudbeaver_db_data:/var/lib/postgresql/data \
  cloudbeaver-postgres:1.0

docker ps
docker logs --tail 30 cloudbeaver-db
~~~

Проверь, что сервер завершил инициализацию и готов принимать подключения. Скрипты из `/docker-entrypoint-initdb.d/` выполняются только при первом запуске с пустым каталогом данных. При повторном использовании тома SQL-инициализация не запускается заново.

**Скриншот `img/03-postgres.png`:** контейнер `cloudbeaver-db` работает, журнал показывает готовность PostgreSQL.

## 4. Запуск CloudBeaver Community

~~~bash
docker run -d --name cloudbeaver \
  --restart unless-stopped \
  --network cloudbeaver-net \
  -p 8978:8978 \
  -v cloudbeaver_workspace:/opt/cloudbeaver/workspace \
  dbeaver/cloudbeaver:latest

docker ps
docker logs --tail 30 cloudbeaver
~~~

Открой в браузере **http://localhost:8978/**. При первом запуске пройди мастер начальной настройки и создай учётную запись администратора CloudBeaver. Это отдельная учётная запись веб-приложения, она не совпадает с пользователем PostgreSQL.

**Скриншот `img/04-cloudbeaver-running.png`:** открытый интерфейс CloudBeaver после начальной настройки.

## 5. Создание подключения к PostgreSQL

В CloudBeaver нажми **+** в верхней панели и выбери **New Connection**. В списке драйверов выбери **PostgreSQL**.

Заполни параметры соединения:

| Поле | Значение |
|:--|:--|
| Host | `cloudbeaver-db` |
| Port | `5432` |
| Database | `labdb` |
| Username | `student` |
| Password | `studentpass` |

Нажми **Test Connection**, а затем **Create** (или кнопку сохранения подключения в открывшейся форме). При первом подключении CloudBeaver может предложить загрузить драйвер PostgreSQL — подтверди загрузку.

Важно: в поле Host указывается **cloudbeaver-db**, а не `localhost`. Контейнеры находятся в одной Docker-сети и обращаются друг к другу по имени.

**Скриншот `img/05-connection.png`:** успешно проверенное подключение PostgreSQL в CloudBeaver. Не показывай пароль в кадре.

## 6. Проверка таблицы и SQL-запросов

Открой созданное подключение и перейди в SQL Editor. Выполни запросы:

~~~sql
SELECT current_database(), current_user;

INSERT INTO lab_notes (note)
VALUES ('A record added from CloudBeaver');

SELECT id, note, created_at
FROM lab_notes
ORDER BY id;
~~~

В результате должны отображаться три записи: две добавлены при первой инициализации PostgreSQL, третья — через CloudBeaver.

Для дополнительной проверки из терминала WSL:

~~~bash
docker exec cloudbeaver-db psql -U student -d labdb \
  -c "SELECT id, note FROM lab_notes ORDER BY id;"
~~~

**Скриншот `img/06-query-results.png`:** SQL Editor с результатом SELECT, где видны три записи таблицы `lab_notes`.

## 7. Завершение работы

Останови и удали контейнеры, после этого удали созданную сеть:

~~~bash
docker stop cloudbeaver cloudbeaver-db
docker rm cloudbeaver cloudbeaver-db
docker network rm cloudbeaver-net
docker ps -a
~~~

Тома `cloudbeaver_db_data` и `cloudbeaver_workspace` сохраняются отдельно. Чтобы полностью удалить данные лабораторной работы, отдельно выполни:

~~~bash
docker volume rm cloudbeaver_db_data cloudbeaver_workspace
~~~

**Скриншот `img/07-cleanup.png`:** контейнеры удалены, в списке нет `cloudbeaver` и `cloudbeaver-db`.

## Скриншоты для отчёта

| Файл | Что должно быть видно |
|:--|:--|
| `01-build.png` | Сборка собственного образа PostgreSQL |
| `02-network-volumes.png` | Созданная Docker-сеть и тома |
| `03-postgres.png` | Работающий PostgreSQL и сообщение о готовности |
| `04-cloudbeaver-running.png` | Веб-интерфейс CloudBeaver после настройки |
| `05-connection.png` | Успешное подключение PostgreSQL |
| `06-query-results.png` | SQL-запросы и три записи в результате |
| `07-cleanup.png` | Удалённые контейнеры и сеть |

Сохраняй снимки в папку `img/` рядом с этим README. Пароль на скриншотах показывать не нужно.

---

## Документация

- [Официальная инструкция CloudBeaver Community для Docker](https://github.com/dbeaver/cloudbeaver/wiki/CloudBeaver-Community-deployment-from-docker-image)
- [Начало работы с CloudBeaver](https://github.com/dbeaver/cloudbeaver/wiki/Getting-started)

---

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

[← Ко всем Docker-практическим работам](../README.md)
