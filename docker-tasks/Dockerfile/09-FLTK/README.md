<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — графическое приложение C++ / FLTK

**FLTK · CMake · окно с кнопкой в Linux GUI через WSLg**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/cpp-fltk
cd ~/docker-projects/cpp-fltk
touch Dockerfile main.cpp CMakeLists.txt
code .
~~~

## 2. main.cpp

~~~cpp
#include <FL/Fl.H>
#include <FL/Fl_Window.H>
#include <FL/Fl_Button.H>

int main(int argc, char **argv) {
    Fl_Window *window = new Fl_Window(300, 180, "Привет из Docker!");
    Fl_Button *button = new Fl_Button(80, 60, 140, 40, "Нажми меня!");
    window->end();
    window->show(argc, argv);
    return Fl::run();
}
~~~

## 3. CMakeLists.txt

~~~cmake
cmake_minimum_required(VERSION 3.10)
project(FLTKDockerDemo)
set(CMAKE_CXX_STANDARD 11)
cmake_policy(SET CMP0072 NEW)
find_package(FLTK REQUIRED)
include_directories(${FLTK_INCLUDE_DIRS})
add_executable(fltk_demo main.cpp)
target_link_libraries(fltk_demo ${FLTK_LIBRARIES})
~~~

## 4. Dockerfile

~~~dockerfile
FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y build-essential cmake libx11-dev libxft-dev libxext-dev libxinerama-dev libxcursor-dev libxrender-dev libxfixes-dev libgl1-mesa-dev libglu1-mesa-dev pkg-config libfltk1.3-dev fluid && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY main.cpp CMakeLists.txt ./
RUN cmake -S . -B build && cmake --build build
CMD ["./build/fltk_demo"]
~~~

## 5. Сборка и запуск с WSLg

~~~bash
docker build -t fltk-demo .
echo "$DISPLAY"
xhost +local:docker
docker run -it --rm -e DISPLAY="$DISPLAY" -v /tmp/.X11-unix:/tmp/.X11-unix:rw fltk-demo
~~~

Если WSLg и передача графического дисплея настроены, откроется окно FLTK с кнопкой. Закрой окно обычным способом. Команда xhost временно разрешает локальным Docker-клиентам подключение к X-серверу.

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Dockerfile, main.cpp и CMakeLists.txt |
| 02-build.png | Сборка образа fltk-demo |
| 03-window.png | Окно FLTK с кнопкой |
| 04-terminal.png | Команды запуска GUI-контейнера в Ubuntu WSL |

## Результат

Покажи структуру проекта, сборку Docker-образа и успешный запуск приложения. Для веб-приложений добавь страницу в браузере, для графических — открытое окно.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Оконное приложение на C++ и FLTK](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cpp_fltk.md)

[← Ко всем лабораторным Dockerfile](../README.md)
