<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Node.js-приложение

**Node.js 20 · Express · многоэтапная сборка и веб-сервер**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У этой лабораторной отдельное имя.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/my-node-app && cd ~/docker-projects/my-node-app
touch Dockerfile package.json app.js .dockerignore
code .
~~~

## 2. package.json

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

~~~text
node_modules
npm-debug.log
.git
.gitignore
~~~

## 5. Dockerfile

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
docker run -d --name node-lab -p 3000:3000 my-node-app
docker ps
~~~

Открой **http://localhost:3000/** — должно отобразиться приветствие Node.js.

## 7. Завершение

~~~bash
docker stop node-lab
docker rm node-lab
~~~

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Dockerfile, package.json, app.js и .dockerignore |
| 02-build.png | Сборка образа Node.js и установка Express |
| 03-browser.png | Ответ Express по адресу localhost:3000 |
| 04-container.png | Работающий контейнер node-lab |

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Node.JS](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Node_js.md)

[← Ко всем лабораторным Dockerfile](../README.md)
