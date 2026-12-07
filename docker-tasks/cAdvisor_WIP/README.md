<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# cAdvisor в Docker

**Мониторинг контейнеров · веб-интерфейс · метрики ресурсов**

</div>

**Цель:** запустить cAdvisor и изучить веб-интерфейс мониторинга Docker-контейнеров.

## 1. Запуск cAdvisor

Команда запуска выполнена в Ubuntu (WSL):

~~~bash
docker run -d --name=cadvisor -p 8085:8080 \
  --volume=/:/rootfs:ro \
  --volume=/var/run:/var/run:ro \
  --volume=/sys:/sys:ro \
  --volume=/var/lib/docker/:/var/lib/docker:ro \
  --volume=/dev/disk/:/dev/disk:ro \
  --privileged \
  gcr.io/cadvisor/cadvisor:v0.49.1
docker ps
# Скриншот: cadvisor-run.png — контейнер cAdvisor запущен
~~~

![Запущенный контейнер cAdvisor](img/cadvisor-run.png)

## 2. Открытие панели мониторинга

Веб-интерфейс доступен по адресу **http://localhost:8085/**.

![Главная страница cAdvisor](img/site-screenshot.png)

## 3. Проверка логов

~~~bash
docker logs --tail 50 cadvisor
# Скриншот: cadvisor-logs.png — последние сообщения cAdvisor
~~~

![Журнал контейнера cAdvisor](img/cadvisor-logs.png)

## 4. Завершение

Контейнер остановлен и удалён:

~~~bash
docker stop cadvisor
docker rm cadvisor
# Скриншот: cleanup.png — контейнер cAdvisor удалён
~~~

![Остановка и удаление контейнера](img/cleanup.png)

## Результат

Контейнер cAdvisor запущен, веб-интерфейс открыт, журналы проверены. В текущем наборе снимков не зафиксирован просмотр подробных графиков метрик отдельного контейнера, поэтому отчёт остаётся незавершённым.

[← Ко всем Docker-практическим работам](../README.md)
