<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Python в Docker

**Создание скрипта · подключение папки · запуск Python**

</div>

**Цель:** выполнить Python-скрипт в контейнере без установки Python на основную систему.

## 1. Создание проекта

```bash
mkdir -p ~/docker-python
cd ~/docker-python
cat > script.py <<'PY'
print("Hello from Python in Docker!")
PY
ls -l
# Скриншот: python-file.png — созданный файл script.py
```

## 2. Запуск скрипта

```bash
docker run --rm -v "$PWD":/app -w /app python:3-alpine python script.py
# Скриншот: python-run.png — вывод Hello from Python in Docker!
```

Флаг `--rm` автоматически удаляет контейнер после завершения программы. Папка проекта подключается внутрь контейнера через bind mount.

## 3. Интерактивный режим (дополнительно)

```bash
docker run -it --rm python:3-alpine python
```

Введи:

```python
print(2 + 3)
```

Выйди командой `exit()`.

## Результат

Создан Python-скрипт и выполнен в контейнере с помощью официального образа Python. Проверен интерактивный режим интерпретатора.

[← Ко всем Docker-практическим работам](../README.md)