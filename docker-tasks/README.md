<div align="center">

[![BACK TO STUDY REPOSITORY](https://img.shields.io/badge/←_BACK_TO_STUDY_REPOSITORY-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Docker — практические работы

**Две лабораторные · команды · скриншоты · результаты**

</div>

## Выбрать работу

| Практическая работа | Быстрый переход |
|:--|:--|
| **Nginx** | [Открыть работу](./Nginx/README.md) · Загрузка образа, запуск веб-сервера и управление контейнерами |
| **Welcome to Docker** | [Открыть работу](./WelcomeToDocker/README.md) · Запуск приложения и знакомство с Alpine Linux |

## Подготовка

Команды Docker выполняются в Ubuntu (WSL). Alpine Linux отдельно устанавливать не нужно — он работает внутри контейнера.

Проверь, что Docker Desktop запущен, а интеграция с Ubuntu включена в **Settings → Resources → WSL Integration**.

    docker version
    docker info

<details>
<summary><strong>Структура папок</strong></summary>

    docker-tasks/
    ├── README.md
    ├── Nginx/
    │   ├── README.md
    │   └── img/
    └── WelcomeToDocker/
        ├── README.md
        └── img/

В каждом каталоге <code>img/</code> лежат скриншоты соответствующей работы.

</details>

[← Вернуться к учебному репозиторию](../README.md)
