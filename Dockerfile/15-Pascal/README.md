<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Pascal

**Free Pascal · компиляция исходного кода · запуск программы**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/pascal-app && cd ~/docker-projects/pascal-app
touch Dockerfile hello.pas
code .
~~~
![Dockerfile и hello.pas в VS Code](img/01-project.png)

## 2. hello.pas

~~~pascal
program Hello;
begin
  Writeln('Hello from Pascal in Docker!');
end.
~~~

## 3. Dockerfile

~~~dockerfile
FROM primeimages/freepascal:3.2.2
WORKDIR /app
COPY hello.pas .
RUN fpc hello.pas
CMD ["./hello"]
~~~

## 4. Сборка и запуск

~~~bash
docker build -t pascal-app .
~~~
![компиляция hello.pas при сборке Docker-образа](img/02-build.png)
~~~bash
docker run --rm pascal-app
~~~
![вывод Hello from Pascal in Docker!](img/03-run.png)

Ожидаемый вывод: **Hello from Pascal in Docker!**.

## Результат

Программа на Pascal компилируется с помощью Free Pascal внутри контейнера и запускается из Docker-образа.

[← Ко всем лабораторным Dockerfile](../README.md)