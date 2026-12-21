<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на C++

**g++ · многоэтапная сборка · минимальный Alpine-образ**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/cpp-docker
cd ~/docker-projects/cpp-docker
touch Dockerfile hello.cpp
code .
~~~

## 2. hello.cpp

~~~cpp
#include <iostream>

int main() {
    std::cout << "Hello, Docker! from C++" << std::endl;
    return 0;
}
~~~

## 3. Dockerfile

~~~dockerfile
FROM gcc:latest AS build
WORKDIR /app
COPY hello.cpp .
RUN g++ -static -o hello hello.cpp

FROM alpine:latest
COPY --from=build /app/hello /usr/local/bin/hello
CMD ["hello"]
~~~

Первый этап компилирует программу. Во второй образ копируется только исполняемый файл.

## 4. Сборка и запуск

~~~bash
docker build -t cpp-hello .
docker run --rm cpp-hello
~~~

## 5. Исследование контейнера

~~~bash
docker run -it --rm --entrypoint sh cpp-hello
~~~

Внутри контейнера выполни:

~~~sh
ls -l /usr/local/bin/hello
/usr/local/bin/hello
exit
~~~

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Dockerfile и hello.cpp |
| 02-build.png | Многоэтапная сборка cpp-hello |
| 03-run.png | Вывод программы C++ |
| 04-shell.png | Запуск бинарника из оболочки контейнера |

## Результат

Покажи структуру проекта, сборку Docker-образа и успешный запуск приложения. Для веб-приложений добавь страницу в браузере, для графических — открытое окно.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Консольное приложение на C++](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cpp.md)

[← Ко всем лабораторным Dockerfile](../README.md)
