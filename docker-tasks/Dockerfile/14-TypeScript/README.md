<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на TypeScript

**Node.js · компиляция TypeScript · отдельный runtime-образ**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У этой лабораторной отдельное имя.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/my-ts-app/src && cd ~/docker-projects/my-ts-app
touch Dockerfile package.json tsconfig.json .dockerignore src/index.ts
code .
~~~

## 2. src/index.ts

~~~typescript
const greet = (name: string): void => {
  console.log("Hello, " + name + "! Welcome to TypeScript in Docker!");
};
greet("Developer");
~~~

## 3. package.json

~~~json
{
  "name": "my-ts-app",
  "version": "1.0.0",
  "main": "dist/index.js",
  "scripts": { "build": "tsc", "start": "node dist/index.js" },
  "devDependencies": { "typescript": "^5.0.0" }
}
~~~

## 4. tsconfig.json

~~~json
{
  "compilerOptions": {
    "target": "ES2022",
    "module": "NodeNext",
    "moduleResolution": "NodeNext",
    "outDir": "./dist",
    "rootDir": "./src",
    "strict": true,
    "esModuleInterop": true,
    "skipLibCheck": true,
    "forceConsistentCasingInFileNames": true
  },
  "include": ["src/**/*"],
  "exclude": ["node_modules", "dist"]
}
~~~

## 5. .dockerignore

~~~text
node_modules
dist
.git
.env
*.log
~~~

## 6. Dockerfile

~~~dockerfile
FROM node:20-alpine AS builder
WORKDIR /app
COPY package*.json tsconfig.json ./
RUN npm install
COPY src ./src
RUN npm run build
FROM node:20-alpine AS runner
WORKDIR /app
COPY --from=builder /app/dist ./dist
COPY --from=builder /app/package*.json ./
RUN npm install --omit=dev
USER node
CMD ["node", "dist/index.js"]
~~~

## 7. Сборка и запуск

~~~bash
docker build -t my-ts-app .
docker run --rm my-ts-app
~~~

Ожидаемый вывод: **Hello, Developer! Welcome to TypeScript in Docker!**. TypeScript компилируется на первом этапе, во второй образ попадает готовый JavaScript.

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Структура TypeScript-проекта и index.ts |
| 02-build.png | Компиляция TypeScript на этапе builder |
| 03-run.png | Вывод скомпилированного приложения |

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Приложение на TypeScript](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/TypeScript.md)

[← Ко всем лабораторным Dockerfile](../README.md)
