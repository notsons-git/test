<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Node.js в Docker

**Запуск Node.js · REPL · выполнение JavaScript**

</div>

**Цель:** запустить Node.js в контейнере и выполнить JavaScript-код без установки Node.js на компьютере.

## 1. Загрузка образа

~~~bash
docker pull node:22-alpine
docker images
~~~

![Образ node:22-alpine в списке Docker images](img/node-image.png)

## 2. Интерактивная консоль Node.js

Запуск REPL в одноразовом контейнере:

~~~bash
docker run -it --rm node:22-alpine node
~~~

В интерактивной консоли выполнены выражения:

~~~javascript
console.log("Hello from Docker!");
2 + 3
~~~

![Результат выполнения JavaScript в Node.js REPL](img/node-repl.png)

Выход из REPL выполнен командой:

~~~text
.exit
~~~

## 3. Выполнение JavaScript-команды

Запуск скрипта без открытия интерактивной консоли:

~~~bash
docker run --rm node:22-alpine node -e "console.log('Hello from Node.js container')"
~~~

![Результат выполнения node -e](img/node-command.png)

## Результат

Загружен образ Node.js 22 на Alpine Linux. Проверена интерактивная консоль REPL и выполнена отдельная JavaScript-команда в одноразовом контейнере.

[← Ко всем Docker-практическим работам](../README.md)
