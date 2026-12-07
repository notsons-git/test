<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# cAdvisor в Docker

**Мониторинг контейнеров · веб-интерфейс · метрики ресурсов**

</div>

**Цель:** запустить cAdvisor и посмотреть метрики Docker-контейнеров.

> Команда ниже рассчитана на Linux/WSL 2 с Docker Engine. На Docker Desktop для Windows часть системных метрик может быть недоступна или отличаться.

## 1. Запуск cAdvisor

```bash
docker run -d --name=cadvisor -p 8085:8080 \
  --volume=/:/rootfs:ro \
  --volume=/var/run:/var/run:ro \
  --volume=/sys:/sys:ro \
  --volume=/var/lib/docker/:/var/lib/docker:ro \
  --volume=/dev/disk/:/dev/disk:ro \
  --privileged \
  gcr.io/cadvisor/cadvisor:v0.49.1
docker ps
# Скриншот: cadvisor-run.png — запущенный контейнер cAdvisor
```

## 2. Открытие панели мониторинга

Открой **http://localhost:8085/**. В интерфейсе найди список контейнеров и открой сведения о работающем контейнере.

<!-- Скриншот: img/cadvisor-dashboard.png — главная страница cAdvisor -->

<!-- Скриншот: img/cadvisor-metrics.png — графики использования ресурсов контейнером -->

## 3. Проверка логов

```bash
docker logs --tail 50 cadvisor
# Скриншот: cadvisor-logs.png — последние сообщения cAdvisor
```

## 4. Завершение

```bash
docker stop cadvisor
docker rm cadvisor
# Скриншот: cleanup.png — контейнер cAdvisor удалён
```

## Результат

Запущен cAdvisor, открыт веб-интерфейс и просмотрены доступные метрики контейнеров.

[← Ко всем Docker-практическим работам](../README.md)