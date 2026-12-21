<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — консольное приложение C++ / FTXUI

**CMake · FTXUI · интерактивное меню в терминале**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/cpp-ftxui
cd ~/docker-projects/cpp-ftxui
touch Dockerfile main.cpp CMakeLists.txt
code .
~~~

## 2. main.cpp

~~~cpp
#include <iostream>
#include <string>
#include <vector>
#include <ftxui/component/component.hpp>
#include <ftxui/component/component_options.hpp>
#include <ftxui/component/screen_interactive.hpp>

int main() {
  using namespace ftxui;
  auto screen = ScreenInteractive::TerminalOutput();
  std::vector<std::string> entries = {"Файл", "Правка", "Вид", "Справка"};
  int selected = 0;
  MenuOption option;
  option.on_enter = screen.ExitLoopClosure();
  auto menu = Menu(&entries, &selected, option);
  screen.Loop(menu);
  std::cout << "Вы выбрали пункт " << selected + 1 << std::endl;
  return 0;
}
~~~

## 3. CMakeLists.txt

~~~cmake
cmake_minimum_required(VERSION 3.10)
project(ftxui_demo)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
include(FetchContent)
FetchContent_Declare(ftxui
  GIT_REPOSITORY https://github.com/ArthurSonzogni/FTXUI.git
  GIT_TAG v5.0.0
)
FetchContent_MakeAvailable(ftxui)
add_executable(ftxui_demo main.cpp)
target_link_libraries(ftxui_demo PRIVATE ftxui::component ftxui::dom ftxui::screen)
~~~

## 4. Dockerfile

~~~dockerfile
FROM ubuntu:22.04 AS build
RUN apt-get update && apt-get install -y build-essential cmake git && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY main.cpp CMakeLists.txt ./
RUN cmake -S . -B build && cmake --build build

FROM ubuntu:22.04
RUN apt-get update && apt-get install -y libstdc++6 && rm -rf /var/lib/apt/lists/*
COPY --from=build /app/build/ftxui_demo /usr/local/bin/ftxui_demo
CMD ["ftxui_demo"]
~~~

## 5. Сборка и запуск

~~~bash
docker build -t ftxui-demo .
docker run -it --rm ftxui-demo
~~~

Перемещайся по меню стрелками и выбери пункт клавишей Enter. После выбора приложение выведет номер пункта.

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | main.cpp, CMakeLists.txt и Dockerfile |
| 02-build.png | Сборка FTXUI и создание образа |
| 03-menu.png | Интерактивное меню FTXUI в терминале |
| 04-result.png | Выбранный пункт и вывод результата после Enter |

## Результат

Покажи структуру проекта, сборку Docker-образа и успешный запуск приложения. Для веб-приложений добавь страницу в браузере, для графических — открытое окно.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Консольное приложение на C++ и FTXUI](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/ftxui.md)

[← Ко всем лабораторным Dockerfile](../README.md)
