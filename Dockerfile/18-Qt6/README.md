<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Qt6 / C++

**Qt6 Widgets · CMake + Ninja · графическое окно с кнопкой через WSLg**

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
mkdir -p ~/docker-projects/qt6-docker-app && cd ~/docker-projects/qt6-docker-app
touch Dockerfile main.cpp CMakeLists.txt
code .
# Скриншот: 01-project.png — Dockerfile, main.cpp и CMakeLists.txt в VS Code.
~~~

## 2. main.cpp

**Куда вставлять:** в VS Code открой файл `main.cpp` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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

**Куда вставлять:** в VS Code открой файл `CMakeLists.txt` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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
# Скриншот: 02-build.png — сборка Qt6 через CMake и Ninja.
echo "$DISPLAY"
xhost +local:docker
docker run -it --rm -e DISPLAY="$DISPLAY" -v /tmp/.X11-unix:/tmp/.X11-unix:rw qt6-app
# Скриншот: 03-window.png — открытое окно Qt6 с надписью и кнопкой; снимок сделай до закрытия.
~~~

Если WSLg и X11-передача доступны, появится окно Qt6 с надписью и кнопкой. Закрой окно, чтобы завершить работу.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Qt6 / C++](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cppQt6.md)

[← Ко всем лабораторным Dockerfile](../README.md)
