<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на C++

**g++ · многоэтапная сборка · минимальный Alpine-образ**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/cpp-docker
cd ~/docker-projects/cpp-docker
touch Dockerfile hello.cpp
code .
~~~
![Dockerfile и hello.cpp в VS Code](img/01-project.png)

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
~~~
![компиляция C++ и успешная сборка образа](img/02-build.png)
~~~bash
docker run --rm cpp-hello
~~~
![вывод Hello, Docker! from C++](img/03-run.png)

## 5. Исследование контейнера

~~~bash
docker run -it --rm --entrypoint sh cpp-hello
~~~
![оболочка контейнера и запуск /usr/local/bin/hello](img/04-shell.png)

Внутри контейнера выполни:

~~~sh
ls -l /usr/local/bin/hello
/usr/local/bin/hello
exit
~~~

## Результат

Исходный код C++ скомпилирован при сборке Docker-образа. Исполняемый файл запускается внутри контейнера.

[← Ко всем лабораторным Dockerfile](../README.md)