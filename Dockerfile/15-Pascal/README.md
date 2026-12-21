<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Pascal

**Free Pascal · компиляция исходного кода · запуск программы**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У этой лабораторной отдельное имя.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/pascal-app && cd ~/docker-projects/pascal-app
touch Dockerfile hello.pas
code .
~~~

## 2. hello.pas

~~~pascal
program Hello;
begin
  Writeln('Hello from Pascal in Docker!');
end.
~~~

## 3. Dockerfile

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
docker run --rm pascal-app
~~~

Ожидаемый вывод: **Hello from Pascal in Docker!**.

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Dockerfile и исходный файл hello.pas |
| 02-build.png | Компиляция hello.pas при сборке образа |
| 03-run.png | Результат запуска Pascal-программы |

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Pascal](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Pascal.md)

[← Ко всем лабораторным Dockerfile](../README.md)
