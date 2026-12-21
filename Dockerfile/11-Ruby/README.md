<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — приложение на Ruby

**Ruby · Bundler · установка gem-зависимости и запуск скрипта**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У этой лабораторной отдельное имя.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/ruby-app && cd ~/docker-projects/ruby-app
touch Dockerfile Gemfile app.rb
code .
~~~

## 2. Gemfile

~~~ruby
source "https://rubygems.org"
gem "httparty"
~~~

## 3. app.rb

~~~ruby
require "httparty"
begin
  response = HTTParty.get("https://catfact.ninja/fact", timeout: 10)
  if response.success?
    puts "Случайный факт о котах: #{response.parsed_response["fact"]}"
  else
    puts "Сервер вернул ошибку: #{response.code}"
  end
rescue StandardError => e
  puts "Не удалось получить факт: #{e.message}"
end
~~~

Для запроса нужен доступ контейнера к интернету. Если внешний сервис временно недоступен, скрипт покажет сообщение об ошибке.

## 4. Dockerfile

~~~dockerfile
FROM ruby:3.3-slim
RUN apt-get update && apt-get install -y --no-install-recommends build-essential && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY Gemfile ./
RUN bundle install
COPY . .
CMD ["ruby", "app.rb"]
~~~

## 5. Сборка и запуск

~~~bash
docker build -t ruby-app .
docker run --rm ruby-app
~~~

В терминале должен появиться случайный факт о котах или диагностическое сообщение, если внешний API недоступен.

## Скриншоты для отчёта

Сохраняй изображения в папку `img/` рядом с этим README.

| Файл | Что должно быть видно |
|:--|:--|
| 01-project.png | Dockerfile, Gemfile и app.rb |
| 02-build.png | Установка зависимостей Bundler при сборке |
| 03-run.png | Результат выполнения Ruby-скрипта |

**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Приложение на Ruby](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/Ruby.md)

[← Ко всем лабораторным Dockerfile](../README.md)
