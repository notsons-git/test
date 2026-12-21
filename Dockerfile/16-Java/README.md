<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Java-приложение

**Maven · Java 17 · многоэтапная сборка JAR и запуск в JRE**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У этой лабораторной отдельное имя.

## Перед началом

Перед сборкой запусти Docker Desktop в Windows, дождись состояния **Engine running** и открой Ubuntu WSL. Проверь команды `docker --version` и `docker info`. Если Docker не найден, сначала выполни [настройку интеграции Docker Desktop с WSL из первой лабораторной](../01-HelloWorld/README.md#0-подключение-docker-desktop-к-ubuntu-wsl).

## Как работать с файлами

Блоки `bash` — команды для терминала Ubuntu. Все остальные блоки — содержимое файлов проекта: открой файл с указанным ниже именем в VS Code, вставь туда весь код и нажми **Ctrl+S**. Не вводи содержимое файлов в терминал. После сохранения всех файлов вернись в терминал и выполняй команды сборки из папки проекта.

## 1. Создание структуры

~~~bash
mkdir -p ~/docker-projects/my-java-app/src/main/java/com/example
cd ~/docker-projects/my-java-app
touch Dockerfile pom.xml src/main/java/com/example/MyApp.java
code .
# Скриншот: 01-project.png — Dockerfile, pom.xml и MyApp.java в VS Code.
~~~

## 2. src/main/java/com/example/MyApp.java

**Куда вставлять:** в VS Code открой файл `src/main/java/com/example/MyApp.java` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~java
package com.example;
public class MyApp {
    public static void main(String[] args) {
        System.out.println("Hello, World! from Dockerized Java!");
    }
}
~~~

## 3. pom.xml

**Куда вставлять:** в VS Code открой файл `pom.xml` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~xml
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 https://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>
    <groupId>com.example</groupId>
    <artifactId>my-java-app</artifactId>
    <version>1.0.0</version>
    <packaging>jar</packaging>
    <properties>
        <maven.compiler.source>17</maven.compiler.source>
        <maven.compiler.target>17</maven.compiler.target>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
    </properties>
    <build><plugins><plugin>
        <groupId>org.apache.maven.plugins</groupId>
        <artifactId>maven-jar-plugin</artifactId>
        <version>3.3.0</version>
        <configuration><archive><manifest><mainClass>com.example.MyApp</mainClass></manifest></archive></configuration>
    </plugin></plugins></build>
</project>
~~~

## 4. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~dockerfile
FROM maven:3.8.5-eclipse-temurin-17 AS builder
WORKDIR /build
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests
FROM eclipse-temurin:17-jre-alpine
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
WORKDIR /app
COPY --from=builder --chown=appuser:appgroup /build/target/*.jar app.jar
USER appuser
ENTRYPOINT ["java", "-jar", "app.jar"]
~~~

## 5. Сборка и запуск

~~~bash
docker build -t my-java-app .
# Скриншот: 02-build.png — сборка Maven, создание JAR и финального JRE-образа.
docker run --rm my-java-app
# Скриншот: 03-run.png — вывод Hello, World! from Dockerized Java!.
~~~

Ожидаемый вывод: **Hello, World! from Dockerized Java!**.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Java](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/java.md)

[← Ко всем лабораторным Dockerfile](../README.md)
