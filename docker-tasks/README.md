<div align="center">

# Docker — практические работы

**Две лабораторные · команды · скриншоты · результаты**

[![DOCKER](https://img.shields.io/badge/DOCKER_PRACTICE-2496ED?style=for-the-badge&logo=docker&logoColor=white&labelColor=161A13)](#работы)
[![01 NGINX](https://img.shields.io/badge/01_NGINX-16A34A?style=for-the-badge&logo=nginx&logoColor=white&labelColor=161A13)](./Nginx/README.md)
[![02 WELCOME](https://img.shields.io/badge/02_WELCOME-0D9488?style=for-the-badge&logo=alpinelinux&logoColor=white&labelColor=161A13)](./WelcomeToDocker/README.md)
[![HOME](https://img.shields.io/badge/HOME-64748B?style=flat-square&logo=github&logoColor=white)](../README.md)

</div>

> [!NOTE]
> Docker запускается из Ubuntu (WSL). Alpine Linux отдельно устанавливать не нужно — он работает внутри контейнера.

## Выбрать работу

<div align="center">

[![NGINX REPORT](https://img.shields.io/badge/OPEN_NGINX_REPORT-16A34A?style=for-the-badge&logo=nginx&logoColor=white&labelColor=161A13)](./Nginx/README.md)
[![WELCOME REPORT](https://img.shields.io/badge/OPEN_WELCOME_REPORT-0D9488?style=for-the-badge&logo=docker&logoColor=white&labelColor=161A13)](./WelcomeToDocker/README.md)

</div>

| № | Практическая работа | Результат |
|:--:|:--|:--|
| <badge>01</badge> | **Nginx** | Образ Nginx, веб-сервер и управление контейнерами |
| **02** | **Welcome to Docker** | Веб-приложение и знакомство с Alpine Linux |

## Подготовка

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

[![BACK](https://img.shields.io/badge/BACK_TO_STUDY_REPOSITORY-64748B?style=flat-square&logo=github&logoColor=white)](../README.md)
