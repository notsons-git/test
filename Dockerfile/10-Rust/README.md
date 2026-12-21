<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Rust

**Cargo · многоэтапная сборка · запуск release-бинарника**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/rust-docker/src
cd ~/docker-projects/rust-docker
touch Dockerfile Cargo.toml .dockerignore src/main.rs
code .
# Скриншот: 01-project.png — Cargo.toml, src/main.rs и Dockerfile в VS Code.
~~~

## 2. src/main.rs

~~~rust
fn main() {
    println!("Hello from Rust inside Docker!");
}
~~~

## 3. Cargo.toml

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

~~~text
target/
.git/
.gitignore
Dockerfile
.dockerignore
*.md
~~~

## 5. Dockerfile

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
