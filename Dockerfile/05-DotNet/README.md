<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — ASP.NET Core (.NET 8)

**Многоэтапная сборка .NET · публикация · веб-проверка**

</div>

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/MyApp
cd ~/docker-projects/MyApp
touch Dockerfile MyApp.csproj Program.cs
code .
~~~
![Dockerfile, Program.cs и MyApp.csproj в VS Code](img/01-project.png)

## 2. MyApp.csproj

~~~xml
<Project Sdk="Microsoft.NET.Sdk.Web">
  <PropertyGroup>
    <TargetFramework>net8.0</TargetFramework>
    <Nullable>enable</Nullable>
    <ImplicitUsings>enable</ImplicitUsings>
  </PropertyGroup>
</Project>
~~~

## 3. Program.cs

~~~csharp
var app = WebApplication.Create(args);
app.MapGet("/", () => "Hello from Docker! Привет из Docker!");
app.Run("http://*:80");
~~~

## 4. Dockerfile

~~~dockerfile
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src
COPY ["MyApp.csproj", "."]
RUN dotnet restore "MyApp.csproj"
COPY . .
RUN dotnet publish "MyApp.csproj" -c Release -o /app/publish

FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app
COPY --from=build /app/publish .
EXPOSE 80
ENTRYPOINT ["dotnet", "MyApp.dll"]
~~~

Первый этап собирает и публикует проект, второй содержит только среду выполнения ASP.NET Core и опубликованные файлы.

## 5. Сборка и запуск

~~~bash
docker build -t myapp .
~~~
![сборка и публикация ASP.NET Core на этапе build](img/02-build.png)
~~~bash
docker run -d --name dotnet-lab -p 8085:80 myapp
docker ps
~~~
![запущенный dotnet-lab и порт 8085](img/03-container.png)
![страница приложения ASP.NET Core](img/04-browser.png)

Открой **http://localhost:8085/** — должно отобразиться приветствие приложения.

## 6. Завершение

~~~bash
docker stop dotnet-lab
docker rm dotnet-lab
~~~
![контейнер dotnet-lab остановлен и удалён](img/05-cleanup.png)

## Результат

ASP.NET Core-приложение собрано с помощью многоэтапного Dockerfile и запущено в контейнере. Веб-страница доступна через порт `8085`.

[← Ко всем лабораторным Dockerfile](../README.md)