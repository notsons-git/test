<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — графическое приложение C++ / FLTK

**FLTK · CMake · окно с кнопкой в Linux GUI через WSLg**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## Перед началом

Перед сборкой запусти Docker Desktop в Windows, дождись состояния **Engine running** и открой Ubuntu WSL. Проверь команды `docker --version` и `docker info`. Если Docker не найден, сначала выполни [настройку интеграции Docker Desktop с WSL из первой лабораторной](../01-HelloWorld/README.md#0-подключение-docker-desktop-к-ubuntu-wsl).

## Как работать с файлами

Блоки `bash` — команды для терминала Ubuntu. Все остальные блоки — содержимое файлов проекта: открой файл с указанным ниже именем в VS Code, вставь туда весь код и нажми **Ctrl+S**. Не вводи содержимое файлов в терминал. После сохранения всех файлов вернись в терминал и выполняй команды сборки из папки проекта.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/cpp-fltk
cd ~/docker-projects/cpp-fltk
touch Dockerfile main.cpp CMakeLists.txt
code .
# Скриншот: 01-project.png — Dockerfile, main.cpp и CMakeLists.txt в VS Code.
~~~

## 2. main.cpp

**Куда вставлять:** в VS Code открой файл `main.cpp` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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

**Куда вставлять:** в VS Code открой файл `CMakeLists.txt` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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
# Скриншот: 02-build.png — успешная сборка графического приложения FLTK.
echo "$DISPLAY"
xhost +local:docker
docker run -it --rm -e DISPLAY="$DISPLAY" -v /tmp/.X11-unix:/tmp/.X11-unix:rw fltk-demo
# Скриншот: 03-window.png — открытое окно FLTK с кнопкой; снимок сделай до закрытия окна.
~~~

Если WSLg и передача графического дисплея настроены, откроется окно FLTK с кнопкой. Закрой окно обычным способом. Команда xhost временно разрешает локальным Docker-клиентам подключение к X-серверу.


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Оконное приложение на C++ и FLTK](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cpp_fltk.md)

[← Ко всем лабораторным Dockerfile](../README.md)
