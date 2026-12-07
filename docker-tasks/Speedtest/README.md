<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Speedtest в Docker

**Веб-интерфейс · проверка скорости интернет-соединения**

</div>

**Цель:** запустить веб-интерфейс Speedtest в Docker и выполнить измерение скорости соединения.

> Результат зависит от провайдера, нагрузки сети и доступности тестовых серверов. В некоторых сетях сервис может не работать из-за региональных ограничений.

## 1. Загрузка и запуск

```bash
docker run -d --name speedtest-server -p 158:80 adolfintel/speedtest
docker ps
# Скриншот: speedtest-run.png — запущенный контейнер Speedtest
```

## 2. Проверка веб-интерфейса

Открой **http://localhost:158/**.

<!-- Скриншот: img/speedtest-page.png — веб-интерфейс Speedtest до запуска теста -->

Запусти тест на странице и дождись завершения измерения.

<!-- Скриншот: img/speedtest-result.png — итоговые значения скорости загрузки, отдачи и задержки -->

## 3. Проверка контейнера

```bash
docker logs --tail 50 speedtest-server
docker ps
# Скриншот: speedtest-check.png — состояние контейнера и последние сообщения журнала
```

## 4. Завершение

```bash
docker stop speedtest-server
docker rm speedtest-server
# Скриншот: cleanup.png — контейнер остановлен и удалён
```

## Результат

Запущен веб-интерфейс Speedtest в Docker, выполнено измерение интернет-соединения и зафиксированы его результаты.

[← Ко всем Docker-практическим работам](../README.md)