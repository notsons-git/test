<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Pascal

**Free Pascal · компиляция исходного кода · запуск программы**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У этой лабораторной отдельное имя.

## Перед началом

Перед сборкой запусти Docker Desktop в Windows, дождись состояния **Engine running** и открой Ubuntu WSL. Проверь команды `docker --version` и `docker info`. Если Docker не найден, сначала выполни [настройку интеграции Docker Desktop с WSL из первой лабораторной](../01-HelloWorld/README.md#0-подключение-docker-desktop-к-ubuntu-wsl).

## Как работать с файлами

Блоки `bash` — команды для терминала Ubuntu. Все остальные блоки — содержимое файлов проекта: открой файл с указанным ниже именем в VS Code, вставь туда весь код и нажми **Ctrl+S**. Не вводи содержимое файлов в терминал. После сохранения всех файлов вернись в терминал и выполняй команды сборки из папки проекта.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/pascal-app && cd ~/docker-projects/pascal-app
touch Dockerfile hello.pas
code .
# Скриншот: 01-project.png — Dockerfile и hello.pas в VS Code.
~~~

## 2. hello.pas

**Куда вставлять:** в VS Code открой файл `hello.pas` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~pascal
program Hello;
begin
  Writeln('Hello from Pascal in Docker!');
end.
~~~

## 3. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~dockerfile
FROM primeimages/freepascal:3.2.2
WORKDIR /app
COPY hello.pas .
RUN fpc hello.pas
CMD ["./hello"]
~~~

## 4. Сборка и запуск

~~~bash
docker build -t pascal-app .
# Скриншот: 02-build.png — компиляция hello.pas при сборке Docker-образа.
docker run --rm pascal-app
# Скриншот: 03-run.png — вывод Hello from Pascal in Docker!.
~~~

Ожидаемый вывод: **Hello from Pascal in Docker!**.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Pascal](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Pascal.md)

[← Ко всем лабораторным Dockerfile](../README.md)
