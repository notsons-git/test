<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Node.js-приложение

**Node.js 20 · Express · многоэтапная сборка и веб-сервер**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У этой лабораторной отдельное имя.

## Перед началом

Перед сборкой запусти Docker Desktop в Windows, дождись состояния **Engine running** и открой Ubuntu WSL. Проверь команды `docker --version` и `docker info`. Если Docker не найден, сначала выполни [настройку интеграции Docker Desktop с WSL из первой лабораторной](../01-HelloWorld/README.md#0-подключение-docker-desktop-к-ubuntu-wsl).

## Как работать с файлами

Блоки `bash` — команды для терминала Ubuntu. Все остальные блоки — содержимое файлов проекта: открой файл с указанным ниже именем в VS Code, вставь туда весь код и нажми **Ctrl+S**. Не вводи содержимое файлов в терминал. После сохранения всех файлов вернись в терминал и выполняй команды сборки из папки проекта.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/my-node-app && cd ~/docker-projects/my-node-app
touch Dockerfile package.json app.js .dockerignore
code .
# Скриншот: 01-project.png — Dockerfile, package.json, app.js и .dockerignore в VS Code.
~~~

## 2. package.json

**Куда вставлять:** в VS Code открой файл `package.json` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~json
{
  "name": "my-node-app",
  "version": "1.0.0",
  "main": "app.js",
  "dependencies": {
    "express": "^4.18.2"
  }
}
~~~

## 3. app.js

**Куда вставлять:** в VS Code открой файл `app.js` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~javascript
const express = require("express");
const app = express();
const port = 3000;
app.get("/", (req, res) => {
  res.send("Hello from Node.js in Docker!");
});
app.listen(port, "0.0.0.0", () => {
  console.log("App listening on port " + port);
});
~~~

## 4. .dockerignore

**Куда вставлять:** в VS Code открой файл `.dockerignore` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~text
node_modules
npm-debug.log
.git
.gitignore
~~~

## 5. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~dockerfile
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json ./
RUN npm install --omit=dev
FROM node:20-alpine
RUN addgroup -g 1001 -S nodejs && adduser -S nodejs -u 1001
WORKDIR /app
COPY --from=builder --chown=nodejs:nodejs /app/node_modules ./node_modules
COPY --chown=nodejs:nodejs . .
USER nodejs
EXPOSE 3000
CMD ["node", "app.js"]
~~~

## 6. Сборка и запуск

~~~bash
docker build -t my-node-app .
# Скриншот: 02-build.png — установка Express и успешная сборка Node.js-образа.
docker run -d --name node-lab -p 3000:3000 my-node-app
docker ps
# Скриншот: 03-container.png — контейнер node-lab и порт 3000.
# Открой http://localhost:3000/ и сделай скриншот: 04-browser.png — ответ веб-приложения Node.js.
~~~

Открой **http://localhost:3000/** — должно отобразиться приветствие Node.js.

## 7. Завершение

~~~bash
docker stop node-lab
docker rm node-lab
# Скриншот: 05-cleanup.png — контейнер node-lab удалён.
~~~

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Node.JS](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Node_js.md)

[← Ко всем лабораторным Dockerfile](../README.md)
