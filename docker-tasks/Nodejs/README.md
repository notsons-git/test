<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Node.js в Docker

**Запуск Node.js · REPL · выполнение JavaScript**

</div>

**Цель:** запустить Node.js в контейнере и выполнить JavaScript-код без установки Node.js на компьютере.

## 1. Проверка образа и запуск REPL

```bash
docker pull node:22-alpine
docker images
# Скриншот: node-image.png — загруженный образ node:22-alpine
```

Запусти интерактивную консоль Node.js:

```bash
docker run -it --rm node:22-alpine node
```

Введи выражение:

```js
console.log("Hello from Docker!");
2 + 3
// Скриншот: node-repl.png — вывод JavaScript в Node.js REPL
```

Выйди командой `.exit`.

## 2. Запуск одной команды без REPL

```bash
docker run --rm node:22-alpine node -e "console.log('Hello from Node.js container')"
# Скриншот: node-command.png — результат выполнения команды node -e
```

## Результат

Запущен Node.js в Docker, проверена интерактивная консоль и выполнение JavaScript-команды в одноразовом контейнере.

[← Ко всем Docker-практическим работам](../README.md)