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
docker run -d --name dotnet-lab -p 8085:80 myapp
docker ps
~~~

Открой **http://localhost:8085/** — должно отобразиться приветствие приложения.

## 6. Завершение

~~~bash
docker stop dotnet-lab
docker rm dotnet-lab
~~~

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Dockerfile, Program.cs и MyApp.csproj |
| 02-build.png | Этапы restore и publish при сборке |
| 03-browser.png | ASP.NET Core по адресу localhost:8085 |
| 04-container.png | Контейнер dotnet-lab в docker ps |

## Результат

Покажи структуру проекта, сборку Docker-образа и успешный запуск приложения. Для веб-приложений добавь страницу в браузере, для графических — открытое окно.

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Приложение на C# (.NET)](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/dotNet.md)

[← Ко всем лабораторным Dockerfile](../README.md)
