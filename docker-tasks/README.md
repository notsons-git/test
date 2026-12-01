<div align="center">

# Docker — практические работы

**Два отчёта · команды · результаты выполнения**

[![DOCKER](https://img.shields.io/badge/DOCKER-PRACTICE-98CB00?style=for-the-badge&labelColor=161A13)](#работы)
[![01 NGINX](https://img.shields.io/badge/01-NGINX-252A24?style=flat-square&labelColor=161A13)](./Nginx/README.md)
[![02 WELCOME](https://img.shields.io/badge/02-WELCOME_TO_DOCKER-252A24?style=flat-square&labelColor=161A13)](./WelcomeToDocker/README.md)

</div>

[← Все учебные материалы](../README.md)

---

## Работы

| № | Практическая работа | Что выполняется | Отчёт |
|:--:|:--|:--|:--|
| **01** | **Nginx** | Загрузка образа, запуск веб-сервера и управление контейнерами | [Открыть →](./Nginx/README.md) |
| **02** | **Welcome to Docker** | Запуск готового приложения и знакомство с Alpine Linux | [Открыть →](./WelcomeToDocker/README.md) |

## Перед началом

Команды Docker выполняются в терминале Ubuntu (WSL). Alpine Linux отдельно устанавливать не нужно: он запускается внутри контейнера.

Проверьте, что Docker Desktop запущен, а интеграция с Ubuntu включена в **Settings → Resources → WSL Integration**.

```bash
docker version
docker info
```

## Структура раздела

<details>
<summary><strong>Показать структуру папок</strong></summary>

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

В каждом каталоге `img/` хранятся скриншоты именно соответствующей практической работы.

</details>

---

[← К учебным материалам](../README.md) · [К началу раздела ↑](#docker--практические-работы)
