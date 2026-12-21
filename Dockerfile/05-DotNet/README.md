<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — ASP.NET Core (.NET 8)

**Многоэтапная сборка .NET · публикация · веб-проверка**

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
mkdir -p ~/docker-projects/MyApp
cd ~/docker-projects/MyApp
touch Dockerfile MyApp.csproj Program.cs
code .
# Скриншот: 01-project.png — Dockerfile, Program.cs и MyApp.csproj в VS Code.
~~~

## 2. MyApp.csproj

**Куда вставлять:** в VS Code открой файл `MyApp.csproj` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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

**Куда вставлять:** в VS Code открой файл `Program.cs` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~csharp
var app = WebApplication.Create(args);
app.MapGet("/", () => "Hello from Docker! Привет из Docker!");
app.Run("http://*:80");
~~~

## 4. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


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
docker rm dotnet-lab
# Скриншот: 05-cleanup.png — контейнер dotnet-lab остановлен и удалён.
~~~


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Приложение на C# (.NET)](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/dotNet.md)

[← Ко всем лабораторным Dockerfile](../README.md)
