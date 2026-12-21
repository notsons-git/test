<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Rust

**Cargo · многоэтапная сборка · запуск release-бинарника**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/rust-docker/src
cd ~/docker-projects/rust-docker
touch Dockerfile Cargo.toml .dockerignore src/main.rs
code .
~~~
![Cargo.toml, src/main.rs и Dockerfile в VS Code](img/01-project.png)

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
~~~
![компиляция Rust и создание образа](img/02-build.png)
~~~bash
docker run --rm rust-app
~~~
![вывод Hello from Rust inside Docker!](img/03-run.png)

Ожидаемый вывод: **Hello from Rust inside Docker!**

## 7. Проверка внутри контейнера

~~~bash
docker run -it --rm --entrypoint sh rust-app
~~~
![оболочка контейнера и запуск бинарного файла rust-app](img/04-shell.png)
~~~bash
/usr/local/bin/rust-app
exit
~~~

## Результат

Rust-приложение собрано с помощью Cargo в многоэтапной Docker-сборке и запускается из итогового образа.

[← Ко всем лабораторным Dockerfile](../README.md)