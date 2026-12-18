<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Portainer в Docker

**Веб-панель · локальное окружение · управление контейнерами**

</div>

**Цель:** развернуть Portainer CE и открыть веб-интерфейс управления Docker.

## 1. Создание тома

Для хранения настроек Portainer создан отдельный Docker-том:

~~~bash
docker volume create portainer_data
docker volume ls
~~~

![Создание тома portainer_data](img/portainer-volume.png)

## 2. Запуск Portainer

Контейнер запущен с подключением Docker socket и тома данных:

~~~bash
docker run -d --name portainer --restart=unless-stopped \
  -p 9443:9443 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v portainer_data:/data \
  portainer/portainer-ce:lts
docker ps
~~~

![Запущенный контейнер Portainer CE](img/portainer-run.png)

## 3. Проверка веб-интерфейса

Веб-панель доступна по адресу **https://localhost:9443/**. На зафиксированном экране открыта начальная страница Portainer CE с мастером выбора окружения и вариантом работы с локальным Docker.

![Начальная страница Portainer CE](img/Portainer.png)

## 4. Завершение

Контейнер остановлен и удалён:

~~~bash
docker stop portainer
docker rm portainer
~~~

![Остановка и удаление контейнера Portainer](img/cleanup.png)

Том <code>portainer_data</code> сохранён отдельно от контейнера.

## Статус работы

Подтверждены создание тома, запуск контейнера и доступность веб-интерфейса. На приложенном снимке отображается начальный мастер Portainer; завершённый список контейнеров не зафиксирован. Поэтому работа пока остаётся в процессе.

[← Ко всем Docker-практическим работам](../README.md)
