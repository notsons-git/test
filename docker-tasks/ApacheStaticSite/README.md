<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Статический сайт на Apache

**Подготовка HTML · подключение каталога · публикация сайта**

</div>

**Цель:** разместить HTML-страницу в Apache-контейнере с помощью bind mount. Файлы сайта хранятся в локальном каталоге и доступны контейнеру только для чтения.

## 1. Подготовка сайта

~~~bash
mkdir -p ~/docker-static-site
cd ~/docker-static-site
~~~

Создана HTML-страница:

~~~bash
cat > index.html <<'EOF'
<!DOCTYPE html>
<html lang="ru">
<head>
  <meta charset="UTF-8">
  <title>Мой Docker-сайт</title>
</head>
<body>
  <h1>Мой первый статический сайт</h1>
  <p>Страница опубликована через Apache в Docker.</p>
</body>
</html>
EOF
ls -l
# Скриншот: site-files.png — файл index.html в каталоге проекта
~~~

![Файл сайта в каталоге проекта](img/site-files.png)

## 2. Запуск Apache с подключённой папкой

~~~bash
docker run -d --name apache-static -p 8084:80 \
  -v "$PWD":/usr/local/apache2/htdocs:ro httpd:2.4
docker ps
# Скриншот: apache-run.png — контейнер apache-static запущен
~~~

![Запущенный контейнер Apache](img/apache-run.png)

Сайт доступен по адресу **http://localhost:8084/**.

![Стартовая страница статического сайта](img/site-screenshot.png)

## 3. Изменение сайта

Локальный файл обновлён:

~~~bash
echo '<h1>Обновлённая страница из Docker!</h1>' > index.html
# Скриншот: UPDsite-screenshot.png — обновлённая страница в браузере
~~~

После изменения файла обновлённая страница отображается в браузере без пересоздания контейнера.

![Обновлённая страница сайта](img/UPDsite-screenshot.png)

## 4. Завершение

Контейнер остановлен и удалён:

~~~bash
docker stop apache-static
docker rm apache-static
# Скриншот: cleanup.png — контейнер удалён
~~~

![Остановка и удаление контейнера](img/cleanup.png)

Локальный файл <code>index.html</code> сохранился в каталоге <code>~/docker-static-site</code>.

## Результат

Создан статический HTML-сайт, каталог подключён к Apache-контейнеру с помощью read-only bind mount. Проверено отображение исходной и обновлённой страницы. После проверки контейнер остановлен и удалён, локальный файл сайта сохранён.

[← Ко всем Docker-практическим работам](../README.md)
