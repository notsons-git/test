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
docker run --rm rust-app
~~~

Ожидаемый вывод: **Hello from Rust inside Docker!**

## 7. Проверка внутри контейнера

~~~bash
docker run -it --rm --entrypoint sh rust-app
/usr/local/bin/rust-app
exit
~~~

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Cargo.toml, src/main.rs и Dockerfile |
| 02-build.png | Сборка Rust-проекта в Docker |
| 03-run.png | Вывод приложения Rust |
| 04-shell.png | Запуск бинарника из оболочки контейнера |

## Результат

Покажи структуру проекта, сборку Docker-образа и успешный запуск приложения. Для веб-приложений добавь страницу в браузере, для графических — открытое окно.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Приложение на Rust](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Rust.md)

[← Ко всем лабораторным Dockerfile](../README.md)
