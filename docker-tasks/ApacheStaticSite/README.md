<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Статический сайт на Apache

**Подготовка HTML · подключение каталога · публикация сайта**

</div>

**Цель:** разместить собственную HTML-страницу в Apache-контейнере, используя bind mount. Файлы сайта останутся на компьютере, даже если контейнер удалить.

## 1. Подготовка сайта

```bash
mkdir -p ~/docker-static-site
cd ~/docker-static-site
```

Создай страницу:

```bash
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
# Скриншот: site-files.png — созданный index.html в каталоге проекта
```

## 2. Запуск Apache с подключённой папкой

```bash
docker run -d --name apache-static -p 8084:80 \
  -v "$PWD":/usr/local/apache2/htdocs:ro httpd:2.4
docker ps
# Скриншот: apache-run.png — контейнер apache-static запущен
```

Открой **http://localhost:8084/**.

<!-- Скриншот: img/site-browser.png — собственная HTML-страница в браузере -->

## 3. Изменение сайта

Измени локальный файл:

```bash
echo '<h1>Обновлённая страница из Docker!</h1>' > index.html
# Скриншот: site-updated-file.png — обновлённое содержимое index.html
```

Обнови страницу в браузере — изменение должно появиться без пересоздания контейнера.

<!-- Скриншот: img/site-refresh.png — обновлённая страница после перезагрузки браузера -->

## 4. Завершение

```bash
docker stop apache-static
docker rm apache-static
# Скриншот: cleanup.png — контейнер удалён
```

Файл `index.html` останется в `~/docker-static-site`.

## Результат

Создан статический HTML-сайт, каталог подключён к Apache-контейнеру как read-only bind mount. Проверено, что изменения локального файла отображаются в браузере.

[← Ко всем Docker-практическим работам](../README.md)