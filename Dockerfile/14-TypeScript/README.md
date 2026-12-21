<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на TypeScript

**Node.js · компиляция TypeScript · отдельный runtime-образ**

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
mkdir -p ~/docker-projects/my-ts-app/src && cd ~/docker-projects/my-ts-app
touch Dockerfile package.json tsconfig.json .dockerignore src/index.ts
code .
# Скриншот: 01-project.png — src/index.ts, package.json, tsconfig.json и Dockerfile в VS Code.
~~~

## 2. src/index.ts

**Куда вставлять:** в VS Code открой файл `src/index.ts` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~typescript
const greet = (name: string): void => {
  console.log("Hello, " + name + "! Welcome to TypeScript in Docker!");
};
greet("Developer");
~~~

## 3. package.json

**Куда вставлять:** в VS Code открой файл `package.json` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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

**Куда вставлять:** в VS Code открой файл `tsconfig.json` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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

**Куда вставлять:** в VS Code открой файл `.dockerignore` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~text
node_modules
dist
.git
.env
*.log
~~~

## 6. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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
# Скриншот: 02-build.png — компиляция TypeScript на этапе builder и сборка образа.
docker run --rm my-ts-app
# Скриншот: 03-run.png — вывод скомпилированного TypeScript-приложения.
~~~

Ожидаемый вывод: **Hello, Developer! Welcome to TypeScript in Docker!**. TypeScript компилируется на первом этапе, во второй образ попадает готовый JavaScript.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Приложение на TypeScript](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/TypeScript.md)

[← Ко всем лабораторным Dockerfile](../README.md)
