<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Metasploitable2 в Docker

**Запуск учебного уязвимого образа · изолированная лабораторная среда**

</div>

**Цель:** загрузить и запустить Metasploitable2 как учебный контейнер, изучить его состояние и сведения об операционной системе.

> **Безопасность:** образ намеренно содержит уязвимое ПО. Не публикуй его порты в интернет и не подключай контейнер к рабочим сетям. В этой работе ограничиваемся изолированным запуском и проверкой самого контейнера.

## 1. Получение образа

```bash
docker pull tleemcjr/metasploitable2:latest
docker images
# Скриншот: image-pull.png — загруженный образ Metasploitable2
```

![Загруженный образ Metasploitable2](img/image-pull.png)

## 2. Создание изолированной сети

```bash
docker network create --internal metasploitable-lab
docker network ls
# Скриншот: isolated-network.png — создана внутренняя Docker-сеть
```

![Созданная внутренняя Docker-сеть](img/isolated-network.png)

## 3. Запуск контейнера

Контейнер запускается в интерактивном режиме без публикации портов:

```bash
docker run --name metasploitable2 -it --network metasploitable-lab \
  tleemcjr/metasploitable2:latest sh -c "/bin/services.sh && bash"
```

## 4. Проверка контейнера

В образе Metasploitable2 используется старая система, поэтому файла `/etc/os-release` может не быть. Версию системы можно посмотреть через `/etc/issue`.

```bash
cat /etc/issue
uname -a
exit
# Скриншот: container-system.png — идентификатор Metasploitable2 и сведения о системе
```

![Информация о системе Metasploitable2](img/container-system.png)

## 5. Завершение работы

```bash
docker stop metasploitable2
docker rm metasploitable2
docker network rm metasploitable-lab
# Скриншот: cleanup.png — контейнер и внутренняя сеть удалены
```

![Удаление контейнера и внутренней сети](img/cleanup.png)

## Результат

Образ Metasploitable2 загружен и запущен в отдельной внутренней Docker-сети без публикации портов. Проверены сведения об ОС и выполнено корректное завершение контейнера.

[← Ко всем Docker-практическим работам](../README.md)
