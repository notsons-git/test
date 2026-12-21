<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# PostgreSQL + pgAdmin

**Сборка образа PostgreSQL · подключение через веб-интерфейс**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Цель:** собрать собственный образ PostgreSQL с начальной SQL-структурой, запустить базу и подключить к ней pgAdmin через отдельную Docker-сеть.

Работа выполняется в Ubuntu (WSL) с интеграцией Docker Desktop. Все команды ниже вводятся в терминале WSL.

## 1. Сборка образа PostgreSQL

В этой папке находятся:

- `Dockerfile` — создаёт образ на основе PostgreSQL 16 Alpine и копирует SQL-файл инициализации.
- `init.sql` — создаёт таблицу `lab_notes` и добавляет две начальные записи.

Из корня локальной копии репозитория перейди в каталог работы и собери образ:

~~~bash
cd docker-tasks/pgAdmin
docker build -t pgadmin-postgres:1.0 .
docker images pgadmin-postgres
~~~

**Скриншот `img/01-build.png`:** успешная сборка образа и его наличие в списке `docker images`.

## 2. Создание Docker-сети и тома

Сеть нужна, чтобы pgAdmin мог обращаться к PostgreSQL по имени контейнера. Порт базы данных наружу публиковать не требуется.

~~~bash
docker network create pgadmin-net
docker volume create pgadmin_db_data
docker volume create pgadmin_data
docker network ls
docker volume ls
~~~

**Скриншот `img/02-network-volumes.png`:** созданная сеть `pgadmin-net` и два тома.

## 3. Запуск PostgreSQL

~~~bash
docker run -d --name pgadmin-db \
  --network pgadmin-net \
  -e POSTGRES_USER=student \
  -e POSTGRES_PASSWORD=studentpass \
  -e POSTGRES_DB=labdb \
  -v pgadmin_db_data:/var/lib/postgresql/data \
  pgadmin-postgres:1.0

docker ps
docker logs --tail 30 pgadmin-db
~~~

После инициализации сервер должен перейти в состояние готовности принимать подключения. Важно: скрипты из `/docker-entrypoint-initdb.d/` выполняются только при первом запуске PostgreSQL с пустым каталогом данных. Если том уже использовался, начальный SQL повторно не запускается.

**Скриншот `img/03-postgres.png`:** контейнер `pgadmin-db` работает, в журнале есть сообщение о готовности PostgreSQL.

## 4. Запуск pgAdmin

~~~bash
docker run -d --name pgadmin \
  --network pgadmin-net \
  -p 8084:80 \
  -e PGADMIN_DEFAULT_EMAIL=student@example.com \
  -e PGADMIN_DEFAULT_PASSWORD=studentpass \
  -v pgadmin_data:/var/lib/pgadmin \
  dpage/pgadmin4:latest

docker ps
~~~

Открой в браузере **http://localhost:8084/** и войди в pgAdmin.

Данные для входа в веб-интерфейс:

| Поле | Значение |
|:--|:--|
| Email | `student@example.com` |
| Password | `studentpass` |

Это учебные данные для локальной лабораторной работы, не используй их для настоящих аккаунтов.

**Скриншот `img/04-pgadmin-running.png`:** страница pgAdmin после входа.

## 5. Подключение к PostgreSQL

В pgAdmin зарегистрируй новый сервер: **Add New Server**.

Во вкладке **General** укажи имя, например `PostgreSQL lab`.

Во вкладке **Connection** заполни параметры:

| Поле | Значение |
|:--|:--|
| Host name/address | `pgadmin-db` |
| Port | `5432` |
| Maintenance database | `labdb` |
| Username | `student` |
| Password | `studentpass` |
| Save password | Включить |

Нажми **Save**. В дереве слева раскрой сервер, затем **Databases → labdb → Schemas → public → Tables**. Должна отображаться таблица `lab_notes`.

Обрати внимание: в качестве Host указывается **pgadmin-db**, а не `localhost`. Оба контейнера находятся в одной Docker-сети, поэтому PostgreSQL доступен по имени контейнера.

**Скриншот `img/05-server-connected.png`:** подключённый сервер и таблица `lab_notes` в дереве объектов.

## 6. Проверка данных через Query Tool

Открой **Query Tool** для базы `labdb` и выполни запросы:

~~~sql
SELECT current_database(), current_user;

INSERT INTO lab_notes (note)
VALUES ('A record added from pgAdmin');

SELECT id, note, created_at
FROM lab_notes
ORDER BY id;
~~~

В результате должны отобразиться три записи: две созданы при инициализации базы, третья добавлена через pgAdmin.

Для дополнительной проверки можно выполнить запрос из терминала WSL:

~~~bash
docker exec pgadmin-db psql -U student -d labdb \
  -c "SELECT id, note FROM lab_notes ORDER BY id;"
~~~

**Скриншот `img/06-query-results.png`:** Query Tool с выполненными запросами и результатом SELECT, в котором видны три записи.

## 7. Завершение работы

Останови и удали контейнеры, затем удали сеть:

~~~bash
docker stop pgadmin pgadmin-db
docker rm pgadmin pgadmin-db
docker network rm pgadmin-net
docker ps -a
~~~

Тома `pgadmin_db_data` и `pgadmin_data` оставлены, поэтому данные сохраняются после удаления контейнеров. Чтобы полностью удалить данные лабораторной работы, отдельно выполни:

~~~bash
docker volume rm pgadmin_db_data pgadmin_data
~~~

**Скриншот `img/07-cleanup.png`:** контейнеры удалены, в списке больше нет `pgadmin` и `pgadmin-db`.

## Скриншоты для отчёта

| Файл | Что должно быть видно |
|:--|:--|
| `01-build.png` | Сборка собственного образа PostgreSQL |
| `02-network-volumes.png` | Созданная Docker-сеть и тома |
| `03-postgres.png` | Работающий PostgreSQL и сообщение о готовности |
| `04-pgadmin-running.png` | Открытый веб-интерфейс pgAdmin |
| `05-server-connected.png` | Подключённая база и таблица `lab_notes` |
| `06-query-results.png` | SQL-запросы и три записи в результате |
| `07-cleanup.png` | Удалённые контейнеры и сеть |

Сохраняй снимки в папку `img/` рядом с этим README. Пароль на скриншотах показывать не нужно.

---

## Документация

- [Официальная документация pgAdmin: контейнерное развёртывание](https://www.pgadmin.org/docs/pgadmin4/latest/container_deployment.html)
- [Образ pgAdmin на Docker Hub](https://hub.docker.com/r/dpage/pgadmin4)

---

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

[← Ко всем Docker-практическим работам](../README.md)
