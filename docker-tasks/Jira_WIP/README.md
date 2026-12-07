<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Jira Software в Docker

**Запуск приложения · просмотр логов · веб-интерфейс**

</div>

**Цель:** запустить Jira Software в Docker и убедиться, что веб-приложение завершило инициализацию.

> Jira — ресурсоёмкое приложение. Первый запуск может занимать несколько минут и требовать значительного объёма оперативной памяти и свободного места на диске.

## 1. Запуск Jira

```bash
docker run -d --name jira -p 2990:8080 \
  -v jira_data:/var/atlassian/application-data/jira \
  atlassian/jira-software:latest
docker ps
# Скриншот: jira-run.png — контейнер Jira запущен
```

![Запущенный контейнер Jira](img/jira-run.png)

## 2. Ожидание инициализации

```bash
docker logs -f jira
# Скриншот: jira-logs.png — журнал запуска Jira после появления сообщений о готовности
```

![Журнал запуска Jira](img/jira-logs.png)

Остановить просмотр логов можно сочетанием **Ctrl+C** — сам контейнер продолжит работать.

Открой **http://localhost:2990/**. После инициализации отображается мастер первоначальной настройки Jira с формой подключения базы данных.

![Мастер первоначальной настройки Jira в браузере](img/jira.png)

## 3. Завершение

```bash
docker stop jira
docker rm jira
# Скриншот: jira-stop.png — контейнер остановлен и удалён
```

![Остановка и удаление контейнера Jira](img/jira-stop.png)

Том `jira_data` сохраняет данные приложения.

## Результат

Jira Software запущена в Docker, просмотрены журналы и открыт веб-интерфейс с мастером первоначальной настройки.

[← Ко всем Docker-практическим работам](../README.md)
