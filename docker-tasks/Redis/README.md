<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Redis в Docker

**Запуск Redis · Redis CLI · операции с ключами и значениями**

</div>

**Цель:** запустить Redis в контейнере и проверить базовые операции с хранилищем ключей и значений.

## 1. Запуск Redis

Контейнер запущен на основе образа <code>redis:7-alpine</code>:

~~~bash
docker run -d --name my-redis -p 6379:6379 redis:7-alpine
docker ps
~~~

![Запущенный контейнер Redis](img/redis-run.png)

## 2. Работа с Redis CLI

Подключение к командной оболочке Redis:

~~~bash
docker exec -it my-redis redis-cli
~~~

Выполнены команды проверки соединения, записи, чтения и увеличения числового значения:

~~~redis
PING
SET student "Docker lab"
GET student
INCR visits
GET visits
KEYS *
~~~

Ответы Redis подтверждают выполнение операций: <code>PING</code> вернул <code>PONG</code>, ключ <code>student</code> сохранил строку <code>Docker lab</code>, а значение <code>visits</code> увеличилось до <code>1</code>.

![Результаты команд Redis CLI](img/redis-commands.png)

## 3. Проверка и завершение

Журнал контейнера просмотрен, Redis остановлен и контейнер удалён:

~~~bash
docker logs my-redis
docker stop my-redis
docker rm my-redis
~~~

![Журнал Redis и удаление контейнера](img/cleanup.png)

## Результат

Redis запущен в Docker. Через Redis CLI проверены соединение, запись и чтение строкового значения, а также увеличение числового значения. После проверки контейнер остановлен и удалён.

[← Ко всем Docker-практическим работам](../README.md)
