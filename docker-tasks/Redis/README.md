<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Redis в Docker

**Запуск Redis · работа с Redis CLI · операции с ключами**

</div>

**Цель:** запустить Redis и освоить базовые команды работы с хранилищем ключей и значений.

## 1. Запуск Redis

```bash
docker run -d --name my-redis -p 6379:6379 redis:7-alpine
docker ps
# Скриншот: redis-run.png — запущенный контейнер Redis
```

## 2. Подключение к Redis CLI

```bash
docker exec -it my-redis redis-cli
```

Выполни команды:

```redis
PING
SET student "Docker lab"
GET student
INCR visits
GET visits
KEYS *
```

<!-- Скриншот: img/redis-cli.png — ответы Redis на команды PING, SET, GET и INCR -->

Выйди из Redis CLI:

```redis
EXIT
```

## 3. Проверка и завершение

```bash
docker logs my-redis
docker stop my-redis
docker rm my-redis
# Скриншот: cleanup.png — контейнер Redis остановлен и удалён
```

## Результат

Redis запущен в Docker. Через Redis CLI проверены соединение, запись, чтение и увеличение числового значения.

[← Ко всем Docker-практическим работам](../README.md)