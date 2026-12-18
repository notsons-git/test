<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Metasploitable2 в Docker

**Запуск учебного уязвимого образа · изолированная лабораторная среда**

</div>

**Цель:** загрузить и запустить Metasploitable2 как учебный контейнер, изучить состояние контейнера и сведения об операционной системе.

> **Безопасность:** образ содержит намеренно уязвимое ПО. Порты контейнера не публикуются в интернет; для лабораторной используется внутренняя Docker-сеть без подключения к рабочим сетям. Работа ограничена изолированным запуском и проверкой сведений о системе.

## 1. Получение образа

~~~bash
docker pull tleemcjr/metasploitable2:latest
docker images
~~~

![Загруженный образ Metasploitable2](img/image-pull.png)

## 2. Создание изолированной сети

~~~bash
docker network create --internal metasploitable-lab
docker network ls
~~~

![Созданная внутренняя Docker-сеть](img/isolated-network.png)

## 3. Запуск контейнера

Контейнер запущен в интерактивном режиме без публикации портов:

~~~bash
docker run --name metasploitable2 -it --network metasploitable-lab \
  tleemcjr/metasploitable2:latest sh -c "/bin/services.sh && bash"
~~~

## 4. Проверка контейнера

В образе Metasploitable2 используется старая система, поэтому файла <code>/etc/os-release</code> может не быть. Версия системы проверена через <code>/etc/issue</code>:

~~~bash
cat /etc/issue
uname -a
exit
~~~

![Информация о системе Metasploitable2](img/container-system.png)

## 5. Завершение работы

~~~bash
docker stop metasploitable2
docker rm metasploitable2
docker network rm metasploitable-lab
~~~

![Удаление контейнера и внутренней сети](img/cleanup.png)

## Результат

Образ Metasploitable2 загружен и запущен в отдельной внутренней Docker-сети без публикации портов. Проверены сведения об ОС и выполнено корректное завершение контейнера.

[← Ко всем Docker-практическим работам](../README.md)
