<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Portainer в Docker

**Веб-панель · управление контейнерами · Docker volume**

</div>

**Цель:** развернуть Portainer CE и открыть веб-интерфейс управления Docker.

## 1. Запуск Portainer

```bash
docker volume create portainer_data
docker volume ls
# Скриншот: portainer-volume.png — создан том для данных Portainer
```

```bash
docker run -d --name portainer --restart=unless-stopped \
  -p 9443:9443 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v portainer_data:/data \
  portainer/portainer-ce:lts
docker ps
# Скриншот: portainer-run.png — запущенный контейнер Portainer
```

## 2. Первичная настройка

Открой **https://localhost:9443/**. Браузер может показать предупреждение о самоподписанном сертификате — для локальной учебной панели это ожидаемо.

Создай локальную учётную запись администратора с надёжным паролем. Затем выбери локальное окружение Docker.

<!-- Скриншот сайта: img/portainer-home.png — главная панель Portainer после входа -->

## 3. Просмотр контейнеров

Открой раздел **Containers** и найди контейнер Portainer. Просмотри его состояние и доступные действия.

<!-- Скриншот сайта: img/containers-list.png — список контейнеров в интерфейсе Portainer -->

## 4. Завершение

```bash
docker stop portainer
docker rm portainer
# Скриншот: cleanup.png — контейнер остановлен и удалён
```

Том `portainer_data` содержит настройки и учётную запись. Его можно сохранить для следующего запуска.

## Результат

Portainer CE запущен, выполнена первичная настройка веб-панели и просмотрен список Docker-контейнеров.

[← Ко всем Docker-практическим работам](../README.md)
