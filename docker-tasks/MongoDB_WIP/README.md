<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# MongoDB в Docker

**Запуск NoSQL-базы данных · Mongo Shell · CRUD-операции**

</div>

**Цель:** запустить MongoDB и выполнить базовые операции с документами.

## 1. Запуск MongoDB

```bash
docker run -d --name my-mongo -p 27017:27017 \
  -e MONGO_INITDB_ROOT_USERNAME=student \
  -e MONGO_INITDB_ROOT_PASSWORD=studentpass \
  -v mongo_data:/data/db \
  mongo:7
docker ps
# Скриншот: mongo-run.png — запущенный контейнер MongoDB

![Запущенный контейнер MongoDB](img/mongo-run.png)
```

## 2. Подключение через mongosh

```bash
docker exec -it my-mongo mongosh -u student -p studentpass --authenticationDatabase admin
```

В консоли MongoDB выполни:

```javascript
use labdb
db.users.insertOne({ name: "Alex", age: 20, city: "Moscow" })
db.users.find()
db.users.updateOne({ name: "Alex" }, { $set: { age: 21 } })
db.users.find({ age: { $gte: 21 } })
db.users.deleteOne({ name: "Alex" })
db.users.find()
show collections
// Скриншот: mongo-crud.png — создание, поиск, изменение и удаление документа
```

![CRUD-операции в MongoDB](img/mongo-crud.png)

```javascript
```

Выйди командой `exit`.

## 3. Завершение

```bash
docker stop my-mongo
docker rm my-mongo
# Скриншот: mongo-cleanup.png — контейнер удалён

![Остановка и удаление контейнера](img/mongo-cleanup.png)
```

Том `mongo_data` оставлен для сохранения базы.

## Результат

Запущена MongoDB, создана база и коллекция, проверены добавление, поиск, изменение и удаление документа.

[← Ко всем Docker-практическим работам](../README.md)