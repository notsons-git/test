<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Java-приложение

**Maven · Java 17 · многоэтапная сборка JAR и запуск в JRE**

</div>

## 1. Создание структуры

~~~bash
mkdir -p ~/docker-projects/my-java-app/src/main/java/com/example
cd ~/docker-projects/my-java-app
touch Dockerfile pom.xml src/main/java/com/example/MyApp.java
code .
~~~
![Dockerfile, pom.xml и MyApp.java в VS Code](img/01-project.png)

## 2. src/main/java/com/example/MyApp.java

~~~java
package com.example;
public class MyApp {
    public static void main(String[] args) {
        System.out.println("Hello, World! from Dockerized Java!");
    }
}
~~~

## 3. pom.xml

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
~~~
![сборка Maven, создание JAR и финального JRE-образа](img/02-build.png)
~~~bash
docker run --rm my-java-app
~~~
![вывод Hello, World! from Dockerized Java!](img/03-run.png)

Ожидаемый вывод: **Hello, World! from Dockerized Java!**.

## Результат

Java-приложение собирается Maven в JAR-файл и запускается в отдельном JRE-образе.

[← Ко всем лабораторным Dockerfile](../README.md)