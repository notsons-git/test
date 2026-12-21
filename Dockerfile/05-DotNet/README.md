<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — ASP.NET Core (.NET 8)

**Многоэтапная сборка .NET · публикация · веб-проверка**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/MyApp
cd ~/docker-projects/MyApp
touch Dockerfile MyApp.csproj Program.cs
code .
# Скриншот: 01-project.png — Dockerfile, Program.cs и MyApp.csproj в VS Code.
~~~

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
# Скриншот: 02-build.png — сборка и публикация ASP.NET Core на этапе build.
docker run -d --name dotnet-lab -p 8085:80 myapp
docker ps
# Скриншот: 03-container.png — запущенный dotnet-lab и порт 8085.
# Открой http://localhost:8085/ и сделай скриншот: 04-browser.png — страница приложения ASP.NET Core.
~~~

Открой **http://localhost:8085/** — должно отобразиться приветствие приложения.

## 6. Завершение

~~~bash
docker stop dotnet-lab
# Скриншот: 05-cleanup.png — контейнер dotnet-lab остановлен и удалён.
docker rm dotnet-lab
~~~


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Приложение на C# (.NET)](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/dotNet.md)

[← Ко всем лабораторным Dockerfile](../README.md)
