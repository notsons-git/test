<div align="center">

[![BACK TO STUDY REPOSITORY](https://img.shields.io/badge/←_BACK_TO_STUDY_REPOSITORY-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Docker — практические работы

**23 лабораторные · команды · контрольные действия · скриншоты**

</div>

## Готовые лабораторные

| № | Практическая работа | Что выполняется |
|---:|:--|:--|
| 01 | [Nginx](./Nginx/README.md) | Образ, веб-сервер, управление контейнером |
| 02 | [Welcome to Docker](./WelcomeToDocker/README.md) | Alpine Linux, Fastfetch, веб-приложение |
| 03 | [Apache](./Apache/README.md) | Веб-сервер и изменение стартовой страницы |
| 04 | [Adminer](./Adminer/README.md) | Веб-интерфейс и подключение PostgreSQL |
| 05 | [ALT Linux](./AltInDocker/README.md) | Linux-контейнер и Fastfetch |

> **WIP = Work In Progress** — остальные лабораторные пока находятся в работе и в навигацию готовых работ не включены.

## Подготовка

Все команды Docker выполняются в Ubuntu (WSL). Alpine Linux и другие дистрибутивы запускаются внутри контейнеров — устанавливать их отдельно не нужно.

Перед началом проверь, что Docker Desktop запущен, а интеграция с Ubuntu включена в **Settings → Resources → WSL Integration**.

```bash
docker version
docker info
# Скриншот: docker-ready.png — Docker доступен из Ubuntu (WSL)
```

> [!WARNING]
> Не используй глобальные команды очистки вроде `docker container prune`, `docker image prune -a` или `docker volume prune -a` без необходимости: они могут удалить ресурсы других проектов. В инструкциях ниже удаляются только контейнеры конкретной лабораторной работы.

## Скриншоты

В каждой лабораторной перечислены контрольные скриншоты. Сохраняй их в папку `img/` внутри соответствующей работы, используя точные имена из комментариев к командам. Например:

```text
docker-tasks/
├── README.md
├── Nginx/
│   ├── README.md
│   └── img/
│       ├── docker-check1.png
│       └── localhost.png
└── WelcomeToDocker/
    ├── README.md
    └── img/
        ├── docker-check1.png
        └── welcome_page.png
```

Если в команде указан комментарий `# Скриншот: имя-файла.png`, сделай снимок экрана после выполнения этого действия и сохрани его с указанным именем в папке `img` этой лабораторной. После того как добавишь скриншоты, README можно будет окончательно проверить и привести в соответствие с фактическими результатами.

[← Вернуться к учебному репозиторию](../README.md)
