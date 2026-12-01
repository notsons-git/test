# Docker — практические работы

Две практические работы по Docker. Каждая находится в отдельной папке и содержит собственный отчёт и каталог для скриншотов.

## Работы

| Работа | Описание | Отчёт |
|---|---|---|
| Nginx | Получение готового образа Nginx, запуск и управление контейнерами | [Nginx/README.md](./Nginx/README.md) |
| Welcome to Docker | Запуск Welcome to Docker и знакомство с Alpine Linux внутри контейнера | [WelcomeToDocker/README.md](./WelcomeToDocker/README.md) |

## Структура

```text
docker-tasks/
├── README.md
├── Nginx/
│   ├── README.md
│   └── img/
│       └── .gitkeep
└── WelcomeToDocker/
    ├── README.md
    └── img/
        └── .gitkeep
```

## Где выполнять команды

Команды Docker выполняются в терминале Ubuntu в WSL. Отдельно устанавливать Alpine Linux в WSL не требуется: Alpine запускается внутри Docker-контейнера. Внутри такого контейнера используются команды `apk`, а в Ubuntu — обычные команды Linux и команда `docker`.

Перед началом убедитесь, что Docker Desktop запущен, а для Ubuntu включена интеграция WSL. Проверка:

```bash
docker version
docker info
```

Если команда Docker не подключается к серверу, сначала откройте Docker Desktop в Windows и проверьте Settings → Resources → WSL Integration → Ubuntu.
