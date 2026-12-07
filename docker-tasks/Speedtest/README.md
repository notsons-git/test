<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Speedtest в Docker

**Проверка скорости интернет-соединения из контейнера**

</div>

**Цель:** запустить CLI-тест скорости интернета в Docker и получить результаты измерения.

## 1. Запуск теста

```bash
docker run --rm -it --network host \
  --name speedtest \
  ghcr.io/alexjustesen/speedtest:latest
# Скриншот: speedtest-result.png — итоговые значения download, upload и ping
```

Если режим `--network host` не поддерживается в текущей конфигурации Docker Desktop, попробуй запуск без него:

```bash
docker run --rm -it ghcr.io/alexjustesen/speedtest:latest
# Скриншот: speedtest-result.png — результаты теста в терминале
```

Дождись завершения теста. Результаты зависят от провайдера, нагрузки сети и выбранного сервера.

## 2. Проверка образа

```bash
docker images
# Скриншот: speedtest-image.png — загруженный образ Speedtest
```

Контейнер запускается с `--rm`, поэтому после завершения теста удаляется автоматически.

## Результат

Speedtest запущен в Docker, выполнено измерение интернет-соединения и получены показатели задержки, загрузки и отдачи.

[← Ко всем Docker-практическим работам](../README.md)