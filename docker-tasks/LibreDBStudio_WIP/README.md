<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# LibreDB Studio в Docker

**Запуск веб-приложения · вход в панель · проверка интерфейса**

</div>

**Цель:** запустить LibreDB Studio в Docker и открыть веб-интерфейс приложения.

## 1. Запуск контейнера

```bash
docker run -d --name libredb-studio -p 3000:3000 \
  -e ADMIN_EMAIL=admin@example.com \
  -e ADMIN_PASSWORD=ChangeThisPassword123! \
  -e JWT_SECRET=replace-with-a-long-random-secret-value \
  ghcr.io/libredb/libredb-studio:latest
docker ps
# Скриншот: libredb-run.png — контейнер LibreDB Studio запущен
```

![Запущенный контейнер LibreDB Studio](img/libredb-run.png)

> Примерные значения переменных нужны для локальной учебной среды. Не используй эти значения как реальные пароли и не публикуй секреты в репозитории.

## 2. Проверка запуска и вход

```bash
docker logs --tail 80 libredb-studio
# Скриншот: libredb-logs.png — журнал запуска приложения
```

![Журнал запуска LibreDB Studio](img/libredb-logs.png)

Открой **http://localhost:3000/** и войди с указанным при запуске адресом и паролем.

<!-- Скриншот: img/libredb-login.png — форма входа LibreDB Studio -->

После авторизации откроется административная панель приложения.

![Главная административная панель LibreDB Studio](img/admindashboard.png)

## 3. Завершение

```bash
docker stop libredb-studio
docker rm libredb-studio
# Скриншот: cleanup.png — контейнер удалён
```

![Остановка и удаление контейнера LibreDB Studio](img/cleanup.png)

## Результат

LibreDB Studio запущена в Docker, проверены журналы приложения, выполнен вход и открыта административная панель веб-интерфейса.

[← Ко всем Docker-практическим работам](../README.md)
