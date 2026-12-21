<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Rust

**Cargo · многоэтапная сборка · запуск release-бинарника**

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
mkdir -p ~/docker-projects/rust-docker/src
cd ~/docker-projects/rust-docker
touch Dockerfile Cargo.toml .dockerignore src/main.rs
code .
# Скриншот: 01-project.png — Cargo.toml, src/main.rs и Dockerfile в VS Code.
~~~

## 2. src/main.rs

**Куда вставлять:** в VS Code открой файл `src/main.rs` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~rust
fn main() {
    println!("Hello from Rust inside Docker!");
}
~~~

## 3. Cargo.toml

**Куда вставлять:** в VS Code открой файл `Cargo.toml` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~toml
[package]
name = "rust-app"
version = "0.1.0"
edition = "2021"

[[bin]]
name = "rust-app"
path = "src/main.rs"

[profile.release]
opt-level = "z"
lto = true
strip = true
~~~

## 4. .dockerignore

**Куда вставлять:** в VS Code открой файл `.dockerignore` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~text
target/
.git/
.gitignore
Dockerfile
.dockerignore
*.md
~~~

## 5. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~dockerfile
FROM rust:1-slim AS build
WORKDIR /app
COPY Cargo.toml ./
COPY src ./src
RUN cargo build --release

FROM debian:bookworm-slim
COPY --from=build /app/target/release/rust-app /usr/local/bin/rust-app
CMD ["rust-app"]
~~~

## 6. Сборка и запуск

~~~bash
docker build -t rust-app .
# Скриншот: 02-build.png — компиляция Rust и создание образа.
docker run --rm rust-app
# Скриншот: 03-run.png — вывод Hello from Rust inside Docker!.
~~~

Ожидаемый вывод: **Hello from Rust inside Docker!**

## 7. Проверка внутри контейнера

~~~bash
docker run -it --rm --entrypoint sh rust-app
# Скриншот: 04-shell.png — оболочка контейнера и запуск бинарного файла rust-app.
/usr/local/bin/rust-app
exit
~~~


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Приложение на Rust](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Rust.md)

[← Ко всем лабораторным Dockerfile](../README.md)
