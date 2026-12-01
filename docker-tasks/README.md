<div align="center">

# Docker — практические работы

**Две лабораторные · команды · скриншоты · результаты**

[![DOCKER](https://img.shields.io/badge/DOCKER_PRACTICE-2496ED?style=for-the-badge&logo=docker&logoColor=white&labelColor=161A13)](#выбрать-работу)
[![HOME](https://img.shields.io/badge/HOME-64748B?style=flat-square&logo=github&logoColor=white)](../README.md)

</div>

## Выбрать работу

| № | Практическая работа | Что внутри | Переход |
|:--:|---|---|:--:|
| **01** | **[Nginx](./Nginx/README.md)** | Загрузка образа, запуск веб-сервера и управление контейнерами. | [![Открыть](https://img.shields.io/badge/OPEN-16A34A?style=flat-square&logo=github&logoColor=white)](./Nginx/README.md) |
| **02** | **[Welcome to Docker](./WelcomeToDocker/README.md)** | Запуск готового приложения и знакомство с Alpine Linux. | [![Открыть](https://img.shields.io/badge/OPEN-0D9488?style=flat-square&logo=github&logoColor=white)](./WelcomeToDocker/README.md) |

## Подготовка

> [!NOTE]
> Команды Docker выполняются в Ubuntu (WSL). Alpine Linux отдельно устанавливать не нужно — он работает внутри контейнера.

Проверь, что Docker Desktop запущен, а интеграция с Ubuntu включена в **Settings → Resources → WSL Integration**.

```bash
docker version
docker info
```

<details>
<summary><strong>📁 Показать структуру папок</strong></summary>

```text
docker-tasks/
├── README.md
├── Nginx/
│   ├── README.md
│   └── img/
└── WelcomeToDocker/
    ├── README.md
    └── img/
```

В каждом каталоге `img/` лежат скриншоты соответствующей работы.

</details>

<p align="center">
  <a href="../README.md">
    <img src="https://img.shields.io/badge/←_BACK_TO_STUDY_REPOSITORY-64748B?style=flat-square&logo=github&logoColor=white" alt="Назад к учебному репозиторию">
  </a>
</p>
