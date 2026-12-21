<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Qt5 / C++

**Qt Widgets · CMake · графическое окно через WSLg**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/qt5-docker-app && cd ~/docker-projects/qt5-docker-app
touch Dockerfile main.cpp CMakeLists.txt
code .
~~~
![Dockerfile, main.cpp и CMakeLists.txt в VS Code](img/01-project.png)

## 2. main.cpp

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
~~~
![сборка Qt5-приложения и создание образа](img/02-build.png)
~~~bash
echo "$DISPLAY"
xhost +local:docker
docker run --rm -it -e DISPLAY="$DISPLAY" -e QT_X11_NO_MITSHM=1 -v /tmp/.X11-unix:/tmp/.X11-unix:rw qt5-docker-app
~~~
![открытое окно Qt5; снимок сделай до закрытия приложения](img/03-window.png)

Если WSLg и передача графического дисплея настроены, откроется окно Qt5. Закрой его, чтобы завершить контейнер.

## Результат

Приложение Qt5 Widgets собрано внутри контейнера и отображает графическое окно через WSLg.

[← Ко всем лабораторным Dockerfile](../README.md)