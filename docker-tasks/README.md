<div align="center">

[![BACK TO STUDY REPOSITORY](https://img.shields.io/badge/←_BACK_TO_STUDY_REPOSITORY-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Docker — практические работы

**23 лабораторные · команды · контрольные действия · скриншоты**

</div>

## Выбрать лабораторную

| № | Практическая работа | Что выполняется |
|---:|:--|:--|
| 01 | [Nginx](./Nginx/README.md) | Образ, веб-сервер, управление контейнером |
| 02 | [Welcome to Docker](./WelcomeToDocker/README.md) | Alpine Linux, Fastfetch, веб-приложение |
| 03 | [Apache](./Apache/README.md) | Веб-сервер и изменение стартовой страницы |
| 04 | [Adminer](./Adminer/README.md) | Веб-интерфейс и подключение PostgreSQL |
| 05 | [ALT Linux](./AltInDocker/README.md) | Linux-контейнер и Fastfetch |
| 06 | [Apache + Static Site](./ApacheStaticSite_WIP/README.md) | Статический сайт из локальной папки |
| 07 | [Metasploitable2](./Metasploitable2_WIP/README.md) | Изолированный запуск учебного образа |
| 08 | [PostgreSQL](./PostgreSQL_WIP/README.md) | СУБД, psql и SQL-запросы |
| 09 | [Redis](./Redis_WIP/README.md) | Redis CLI и операции с ключами |
| 10 | [Ubuntu](./Ubuntu_WIP/README.md) | Linux-контейнер и Fastfetch |
| 11 | [Python](./Python_WIP/README.md) | Запуск Python-скрипта |
| 12 | [Node.js](./Nodejs_WIP/README.md) | Node.js REPL и JavaScript |
| 13 | [MySQL](./MySQL_WIP/README.md) | СУБД и SQL-запросы |
| 14 | [MongoDB](./MongoDB_WIP/README.md) | NoSQL и CRUD-операции |
| 15 | [Portainer](./Portainer_WIP/README.md) | Веб-панель управления Docker |
| 16 | [HTTP-сервер](./HTTPserverFiles_WIP/README.md) | Раздача файлов через Nginx |
| 17 | [cAdvisor](./cAdvisor_WIP/README.md) | Мониторинг контейнеров |
| 18 | [Speedtest](./Speedtest_WIP/README.md) | Веб-тест скорости интернета |
| 19 | [Файловый обменник](./FileServer_WIP/README.md) | Раздача файлов через Apache |
| 20 | [Jira](./Jira_WIP/README.md) | Запуск Jira Software |
| 21 | [Ollama + Open WebUI](./Ollama_WIP/README.md) | Локальная языковая модель и веб-интерфейс |
| 22 | [LibreDB Studio](./LibreDBStudio_WIP/README.md) | Веб-интерфейс для работы с БД |
| 23 | [Doom / Freedoom](./Doom_WIP/README.md) | Графическое приложение в контейнере |

<text>
**WIP = Work In Progress** — работа ещё не завершена. Папки без этой отметки содержат уже добавленные скриншоты и оформленные результаты.
</text>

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
