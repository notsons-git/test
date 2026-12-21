<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Qt5 / C++

**Qt Widgets · CMake · графическое окно через WSLg**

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
mkdir -p ~/docker-projects/qt5-docker-app && cd ~/docker-projects/qt5-docker-app
touch Dockerfile main.cpp CMakeLists.txt
code .
# Скриншот: 01-project.png — Dockerfile, main.cpp и CMakeLists.txt в VS Code.
~~~

## 2. main.cpp

**Куда вставлять:** в VS Code открой файл `main.cpp` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~cpp
#include <QApplication>
#include <QLabel>
int main(int argc, char *argv[])
{
    QApplication app(argc, argv);
    QLabel label("Привет из Docker + Qt5!");
    label.setAlignment(Qt::AlignCenter);
    label.resize(400, 200);
    label.show();
    return app.exec();
}
~~~

## 3. CMakeLists.txt

**Куда вставлять:** в VS Code открой файл `CMakeLists.txt` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~cmake
cmake_minimum_required(VERSION 3.10)
project(QtDockerApp)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)
set(CMAKE_AUTOUIC ON)
find_package(Qt5 COMPONENTS Widgets REQUIRED)
add_executable(app main.cpp)
target_link_libraries(app Qt5::Widgets)
~~~

## 4. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~dockerfile
FROM ubuntu:22.04
ENV DEBIAN_FRONTEND=noninteractive
RUN apt-get update && apt-get install -y build-essential cmake qtbase5-dev libgl1-mesa-glx libxkbcommon-x11-0 libxcb-icccm4 libxcb-image0 libxcb-keysyms1 libxcb-randr0 libxcb-render-util0 libxcb-xinerama0 libxcb-xfixes0 x11-xkb-utils xkb-data && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY . .
RUN cmake -S . -B build && cmake --build build
CMD ["./build/app"]
~~~

## 5. Сборка и запуск с WSLg

~~~bash
docker build -t qt5-docker-app .
# Скриншот: 02-build.png — сборка Qt5-приложения и создание образа.
echo "$DISPLAY"
xhost +local:docker
docker run --rm -it -e DISPLAY="$DISPLAY" -e QT_X11_NO_MITSHM=1 -v /tmp/.X11-unix:/tmp/.X11-unix:rw qt5-docker-app
# Скриншот: 03-window.png — открытое окно Qt5; снимок сделай до закрытия приложения.
~~~

Если WSLg и передача графического дисплея настроены, откроется окно Qt5. Закрой его, чтобы завершить контейнер.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Qt5 / C++](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/cppQt5.md)

[← Ко всем лабораторным Dockerfile](../README.md)
