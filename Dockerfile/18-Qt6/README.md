<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Qt6 / C++

**Qt6 Widgets · CMake + Ninja · графическое окно с кнопкой через WSLg**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У этой лабораторной отдельное имя.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/qt6-docker-app && cd ~/docker-projects/qt6-docker-app
touch Dockerfile main.cpp CMakeLists.txt
code .
~~~

## 2. main.cpp

~~~cpp
#include <QApplication>
#include <QWidget>
#include <QVBoxLayout>
#include <QLabel>
#include <QPushButton>
int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QWidget window;
    window.setFixedSize(400, 200);
    window.setWindowTitle("Окно Qt6");
    auto *layout = new QVBoxLayout(&window);
    auto *label = new QLabel("Привет из Docker-контейнера с Qt6!");
    label->setAlignment(Qt::AlignCenter);
    layout->addWidget(label);
    auto *button = new QPushButton("Нажми меня");
    button->setFixedSize(120, 30);
    layout->addWidget(button, 0, Qt::AlignCenter);
    window.show();
    return app.exec();
}
~~~

## 3. CMakeLists.txt

~~~cmake
cmake_minimum_required(VERSION 3.16)
project(Qt6DockerApp)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_AUTOMOC ON)
find_package(Qt6 REQUIRED COMPONENTS Core Widgets)
add_executable(qt6-app main.cpp)
target_link_libraries(qt6-app Qt6::Core Qt6::Widgets)
~~~

## 4. Dockerfile

~~~dockerfile
FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y --no-install-recommends build-essential cmake ninja-build qt6-base-dev qt6-base-dev-tools libgl1-mesa-dev libxkbcommon-x11-0 libxcb-icccm4 libxcb-image0 libxcb-keysyms1 libxcb-randr0 libxcb-render-util0 libxcb-shape0 libxcb-shm0 libxcb-sync1 libxcb-xfixes0 libxcb-xinerama0 libxcb-cursor0 libxcb-xkb1 libxcb-util1 libxkbcommon0 libxkbcommon-dev mesa-utils && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY CMakeLists.txt main.cpp ./
RUN cmake -B build -S . -G Ninja && cmake --build build --parallel
ENV QT_QPA_PLATFORM=xcb
CMD ["./build/qt6-app"]
~~~

## 5. Сборка и запуск с WSLg

~~~bash
docker build -t qt6-app .
echo "$DISPLAY"
xhost +local:docker
docker run -it --rm -e DISPLAY="$DISPLAY" -v /tmp/.X11-unix:/tmp/.X11-unix:rw qt6-app
~~~

Если WSLg и X11-передача доступны, появится окно Qt6 с надписью и кнопкой. Закрой окно, чтобы завершить работу.

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Dockerfile, main.cpp и CMakeLists.txt |
| 02-build.png | Сборка Qt6 с помощью CMake и Ninja |
| 03-window.png | Окно Qt6 с надписью и кнопкой |
| 04-terminal.png | Команда запуска графического контейнера из Ubuntu WSL |

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Qt6 / C++](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cppQt6.md)

[← Ко всем лабораторным Dockerfile](../README.md)
