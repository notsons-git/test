<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — FTXUI WOW

**C++ · CMake · псевдографический интерфейс с анимированной шкалой**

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
mkdir -p ~/docker-projects/ftxui-wow
cd ~/docker-projects/ftxui-wow
touch Dockerfile main.cpp CMakeLists.txt
code .
# Скриншот: 01-project.png — main.cpp, CMakeLists.txt и Dockerfile в VS Code.
~~~

## 2. main.cpp

**Куда вставлять:** в VS Code открой файл `main.cpp` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~cpp
#include <atomic>
#include <chrono>
#include <thread>
#include <ftxui/component/component.hpp>
#include <ftxui/component/screen_interactive.hpp>
#include <ftxui/dom/elements.hpp>

using namespace ftxui;
using namespace std::chrono_literals;

int main() {
  auto screen = ScreenInteractive::TerminalOutput();
  std::atomic<float> value{0.0f};
  std::atomic<bool> running{true};

  std::thread update([&] {
    bool increasing = true;
    while (running.load()) {
      std::this_thread::sleep_for(50ms);
      float v = value.load();
      v += increasing ? 0.02f : -0.02f;
      if (v >= 1.0f) increasing = false;
      if (v <= 0.0f) increasing = true;
      value.store(v);
      screen.PostEvent(Event::Custom);
    }
  });

  auto quit = Button("Exit", screen.ExitLoopClosure());
  auto component = Renderer(quit, [&] {
    return vbox({
      text("Hello from FTXUI!") | bold | color(Color::Cyan),
      separator(),
      hbox({text("Gauge:"), gauge(value.load()) | size(WIDTH, EQUAL, 30) | color(Color::Green)}),
      separator(),
      quit->Render(),
    }) | border;
  });

  screen.Loop(component);
  running.store(false);
  update.join();
  return 0;
}
~~~

## 3. CMakeLists.txt

**Куда вставлять:** в VS Code открой файл `CMakeLists.txt` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~cmake
cmake_minimum_required(VERSION 3.10)
project(ftxui_wow)
set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
include(FetchContent)
FetchContent_Declare(ftxui
  GIT_REPOSITORY https://github.com/ArthurSonzogni/FTXUI.git
  GIT_TAG v5.0.0
)
FetchContent_MakeAvailable(ftxui)
add_executable(ftxui_wow main.cpp)
target_link_libraries(ftxui_wow PRIVATE ftxui::component ftxui::dom ftxui::screen)
~~~

## 4. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~dockerfile
FROM ubuntu:22.04 AS build
RUN apt-get update && apt-get install -y build-essential cmake git && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY main.cpp CMakeLists.txt ./
RUN cmake -S . -B build && cmake --build build

FROM ubuntu:22.04
RUN apt-get update && apt-get install -y libstdc++6 && rm -rf /var/lib/apt/lists/*
COPY --from=build /app/build/ftxui_wow /usr/local/bin/ftxui_wow
CMD ["ftxui_wow"]
~~~

## 5. Сборка и запуск

~~~bash
docker build -t ftxui-wow .
# Скриншот: 02-build.png — успешная сборка образа ftxui-wow.
docker run -it --rm ftxui-wow
# Скриншот: 03-interface.png — интерфейс FTXUI WOW с анимированной шкалой, пока приложение открыто.
~~~

Должно открыться псевдографическое окно с заголовком, анимированной шкалой и кнопкой Exit. Для выхода нажми кнопку. В этом варианте поток анимации останавливается и завершается вместе с интерфейсом.


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Wow — консольное псевдографическое приложение на C++ и FTXUI](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/ftxui_wow.md)

[← Ко всем лабораторным Dockerfile](../README.md)
