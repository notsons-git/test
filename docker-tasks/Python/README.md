<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Python в Docker

**Создание скрипта · подключение папки · запуск Python**

</div>

**Цель:** выполнить Python-скрипт в контейнере без установки интерпретатора Python в основную систему.

## 1. Подготовка проекта

Создан каталог проекта и файл <code>script.py</code>:

~~~bash
mkdir -p ~/docker-python
cd ~/docker-python

cat > script.py <<'PY'
print("Hello from Python in Docker!")
PY

ls -l
~~~

![Файл script.py в каталоге проекта](img/python-file.png)

## 2. Запуск скрипта в контейнере

Локальный каталог подключён к контейнеру через bind mount. Скрипт выполнен с помощью образа <code>python:3-alpine</code>:

~~~bash
docker run --rm -v "$PWD":/app -w /app python:3-alpine python script.py
~~~

В терминале получен ожидаемый вывод:

~~~text
Hello from Python in Docker!
~~~

![Результат выполнения Python-скрипта](img/python-run.png)

## 3. Проверка интерактивного режима

Дополнительно запущена интерактивная консоль Python. Выражение <code>print(2 + 3)</code> вернуло результат <code>5</code>.

~~~bash
docker run -it --rm python:3-alpine python
~~~

~~~python
print(2 + 3)
exit()
~~~

![Интерактивная консоль Python](img/interactive.png)

## Результат

Создан Python-скрипт и выполнен в контейнере на основе <code>python:3-alpine</code>. Проверены подключение локального каталога через bind mount и интерактивный режим интерпретатора.

[← Ко всем Docker-практическим работам](../README.md)
