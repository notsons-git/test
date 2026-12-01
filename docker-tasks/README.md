<div align="center">

# Docker — практические работы

**Две лабораторные · команды · скриншоты · результаты**

[![DOCKER](https://img.shields.io/badge/DOCKER_PRACTICE-2496ED?style=for-the-badge&logo=docker&logoColor=white&labelColor=161A13)](#выбрать-работу)
[![HOME](https://img.shields.io/badge/HOME-64748B?style=flat-square&logo=github&logoColor=white)](../README.md)

</div>

## Выбрать работу

<p align="center">
  <a href="./Nginx/README.md">
    <img src="https://img.shields.io/badge/01_OPEN_NGINX-16A34A?style=for-the-badge&logo=nginx&logoColor=white&labelColor=161A13" alt="Открыть практическую работу Nginx">
  </a>
  &nbsp;
  <a href="./WelcomeToDocker/README.md">
    <img src="https://img.shields.io/badge/02_OPEN_WELCOME_TO_DOCKER-0D9488?style=for-the-badge&logo=docker&logoColor=white&labelColor=161A13" alt="Открыть практическую работу Welcome to Docker">
  </a>
</p>

Нажми на нужную кнопку:

- [**01 · Nginx**](./Nginx/README.md) — загрузка образа, запуск веб-сервера и управление контейнерами.
- [**02 · Welcome to Docker**](./WelcomeToDocker/README.md) — запуск готового приложения и знакомство с Alpine Linux.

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
