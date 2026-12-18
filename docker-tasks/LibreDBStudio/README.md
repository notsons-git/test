<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# LibreDB Studio в Docker

**Запуск веб-приложения · административная панель · проверка интерфейса**

</div>

**Цель:** запустить LibreDB Studio в Docker и проверить доступность веб-интерфейса приложения.

## 1. Запуск контейнера

~~~bash
docker run -d --name libredb-studio -p 3000:3000 \
  -e ADMIN_EMAIL=admin@example.com \
  -e ADMIN_PASSWORD=ChangeThisPassword123! \
  -e JWT_SECRET=replace-with-a-long-random-secret-value \
  ghcr.io/libredb/libredb-studio:latest
docker ps
~~~

![Запущенный контейнер LibreDB Studio](img/libredb-run.png)

> Указанные значения переменных приведены как пример для локальной учебной среды. Для реального развёртывания используются отдельные надёжные пароли и секреты, которые не размещаются в репозитории.

## 2. Проверка запуска и веб-интерфейса

~~~bash
docker logs --tail 80 libredb-studio
~~~

![Журнал запуска LibreDB Studio](img/libredb-logs.png)

Веб-интерфейс доступен по адресу **http://localhost:3000/**. После запуска приложения открывается административная панель LibreDB Studio.

![Главная административная панель LibreDB Studio](img/admindashboard.png)

## 3. Завершение

~~~bash
docker stop libredb-studio
docker rm libredb-studio
~~~

![Остановка и удаление контейнера LibreDB Studio](img/cleanup.png)

## Результат

LibreDB Studio запущена в Docker, проверены журналы приложения и доступность административной панели веб-интерфейса.

[← Ко всем Docker-практическим работам](../README.md)
