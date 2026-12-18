<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Portainer CE в Docker

**Развёртывание веб-панели · подключение Docker · проверка интерфейса**

</div>

**Цель:** развернуть Portainer CE, подключить локальный Docker Engine и открыть веб-панель управления контейнерами.

## 1. Создание тома для данных

Для хранения настроек Portainer создан отдельный Docker-том:

~~~bash
docker volume create portainer_data
docker volume ls
~~~

![Создание тома portainer_data](img/portainer-volume.png)

## 2. Запуск Portainer CE

Контейнер запущен с автоматическим перезапуском. Docker socket подключён для взаимодействия панели с локальным Docker Engine, а том <code>portainer_data</code> — для сохранения настроек.

~~~bash
docker run -d --name portainer --restart=unless-stopped \
  -p 9443:9443 \
  -v /var/run/docker.sock:/var/run/docker.sock \
  -v portainer_data:/data \
  portainer/portainer-ce:lts

docker ps
~~~

![Работающий контейнер Portainer CE](img/portainer-run.png)

## 3. Проверка веб-панели

Веб-интерфейс Portainer доступен по адресу **https://localhost:9443/**.

На начальной странице отображается Portainer Community Edition. Интерфейс сообщает о подключённом локальном Docker-окружении и предлагает перейти к нему через раздел **Get Started**.

![Начальная страница Portainer CE с локальным Docker-окружением](img/Portainer.png)

Таким образом, подтверждены запуск контейнера и доступность веб-интерфейса Portainer.

## 4. Завершение работы

После проверки контейнер остановлен и удалён:

~~~bash
docker stop portainer
docker rm portainer
~~~

![Остановка и удаление контейнера Portainer](img/cleanup.png)

Том <code>portainer_data</code> не удалялся, поэтому данные Portainer сохранены отдельно от контейнера.

## Результат

Создан том для данных Portainer, запущен Portainer CE с подключением к локальному Docker Engine и проверена доступность веб-панели. После проверки контейнер остановлен и удалён, том с данными сохранён.

[← Ко всем Docker-практическим работам](../README.md)
