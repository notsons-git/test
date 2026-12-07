<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Metasploitable2 в Docker

**Запуск учебного уязвимого образа · изолированная лабораторная среда**

</div>

**Цель:** загрузить и запустить Metasploitable2 как учебный контейнер, изучить его состояние и журналы.

> **Безопасность:** образ намеренно содержит уязвимое ПО. Не публикуй его порты в интернет и не подключай контейнер к рабочим сетям. В этой работе ограничиваемся запуском и проверкой самого контейнера; не проводим атаки и не сканируем сторонние системы.

## 1. Получение образа

```bash
docker pull tleemcjr/metasploitable2:latest
docker images
# Скриншот: image-pull.png — загруженный образ Metasploitable2
```

## 2. Запуск в изолированном режиме

Создай отдельную сеть без внешнего подключения:

```bash
docker network create --internal metasploitable-lab
docker network ls
# Скриншот: isolated-network.png — создана внутренняя Docker-сеть
```

Запусти контейнер без публикации портов:

```bash
docker run -d --name metasploitable2 --network metasploitable-lab \
  tleemcjr/metasploitable2:latest
docker ps
# Скриншот: container-running.png — контейнер запущен без опубликованных портов
```

## 3. Проверка контейнера

```bash
docker inspect metasploitable2
docker logs metasploitable2
docker exec metasploitable2 cat /etc/os-release
# Скриншот: container-info.png — сведения о контейнере и ОС
```

## 4. Завершение работы

```bash
docker stop metasploitable2
docker rm metasploitable2
docker network rm metasploitable-lab
# Скриншот: cleanup.png — контейнер и внутренняя сеть удалены
```

## Результат

Образ Metasploitable2 загружен и запущен в отдельной внутренней Docker-сети без публикации портов. Проверены состояние, сведения об ОС и журналы контейнера.

[← Ко всем Docker-практическим работам](../README.md)