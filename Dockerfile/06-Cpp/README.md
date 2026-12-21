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
# Скриншот: 01-project.png — Dockerfile и hello.cpp в VS Code.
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
# Скриншот: 02-build.png — компиляция C++ и успешная сборка образа.
docker run --rm cpp-hello
# Скриншот: 03-run.png — вывод Hello, Docker! from C++.
~~~

## 5. Исследование контейнера

~~~bash
docker run -it --rm --entrypoint sh cpp-hello
# Скриншот: 04-shell.png — оболочка контейнера и запуск /usr/local/bin/hello.
~~~

Внутри контейнера выполни:

~~~sh
ls -l /usr/local/bin/hello
/usr/local/bin/hello
exit
~~~


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Консольное приложение на C++](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cpp.md)

[← Ко всем лабораторным Dockerfile](../README.md)
