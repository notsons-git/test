<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Speedtest в Docker

**Запуск LibreSpeed · веб-интерфейс · измерение параметров соединения**

</div>

**Цель:** развернуть веб-интерфейс LibreSpeed в Docker и выполнить тестирование соединения.

## 1. Запуск сервиса

Контейнер запущен на основе образа <code>adolfintel/speedtest</code>:

~~~bash
docker run -d --name speedtest-server -p 158:80 adolfintel/speedtest
docker ps
~~~

![Запущенный контейнер Speedtest](img/speedtest-run.png)

## 2. Проверка веб-интерфейса и тестирование

Веб-интерфейс LibreSpeed доступен по адресу **http://localhost:158/**. На странице выполнено измерение параметров соединения.

![Результаты тестирования LibreSpeed](img/speedtest-test.png)

Зафиксированные на скриншоте значения:

| Параметр | Результат |
|:--|--:|
| Загрузка | 5688 Mbps |
| Отдача | 4613 Mbps |
| Ping | 1 ms |
| Jitter | 0 ms |

Результат относится к конкретному запуску в локальной Docker-среде и не является универсальной оценкой скорости интернет-подключения.

## 3. Завершение

Контейнер остановлен и удалён:

~~~bash
docker stop speedtest-server
docker rm speedtest-server
~~~

![Остановка и удаление контейнера Speedtest](img/cleanup.png)

## Результат

Запущен LibreSpeed в Docker, открыт веб-интерфейс и выполнено измерение параметров соединения. После проверки контейнер остановлен и удалён.

[← Ко всем Docker-практическим работам](../README.md)
