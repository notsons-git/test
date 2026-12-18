<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Ollama и Open WebUI в Docker

**Локальная языковая модель · генерация ответа · веб-интерфейс**

</div>

**Цель:** развернуть Ollama, загрузить локальную модель и проверить её работу через терминал и Open WebUI.

## 1. Подготовка Docker-ресурсов

Созданы два тома для хранения модели и данных веб-интерфейса, а также отдельная сеть:

~~~bash
docker volume create ollama_data
docker volume create openwebui_data
docker network create ollama-net
~~~

![Создание томов Ollama и Open WebUI](<img/ollama-resources (1).png>)

![Создание сети ollama-net](<img/ollama-resources (2).png>)

## 2. Запуск Ollama и загрузка модели

Контейнер Ollama запущен с подключённым томом и опубликованным API-портом:

~~~bash
docker run -d --name ollama --network ollama-net \
  -v ollama_data:/root/.ollama \
  -p 11434:11434 \
  ollama/ollama:latest
docker ps
~~~

![Запущенный контейнер Ollama](img/ollama-run.png)

Загружена модель <code>llama3.2:1b</code> и проверен её список:

~~~bash
docker exec -it ollama ollama pull llama3.2:1b
docker exec ollama ollama list
~~~

![Модель llama3.2:1b в списке Ollama](img/ollama-model.png)

## 3. Проверка генерации ответа

Модель обработала тестовый запрос из командной строки:

~~~bash
docker exec -it ollama ollama run llama3.2:1b "Кратко объясни, что такое Docker."
~~~

![Ответ локальной модели в терминале](img/ollama-answer.png)

## 4. Запуск Open WebUI

Веб-интерфейс подключён к Ollama через внутреннюю Docker-сеть:

~~~bash
docker run -d --name open-webui --network ollama-net \
  -p 3000:8080 \
  -v openwebui_data:/app/backend/data \
  -e OLLAMA_BASE_URL=http://ollama:11434 \
  ghcr.io/open-webui/open-webui:main
docker ps
~~~

Веб-интерфейс доступен по адресу **http://localhost:3000/**. На снимке отображается главная страница Open WebUI, выбранная модель <code>llama3.2:1b</code> и запись об активности модели.

![Главная страница Open WebUI](img/openwebui-run.png)

## 5. Завершение работы

Оба контейнера остановлены и удалены, после чего удалена созданная сеть:

~~~bash
docker stop open-webui ollama
docker rm open-webui ollama
docker network rm ollama-net
~~~

![Остановка контейнеров и удаление сети](img/cleanup.png)

Тома <code>ollama_data</code> и <code>openwebui_data</code> сохранены, поэтому данные модели и интерфейса не удалены вместе с контейнерами.

## Результат

В Docker запущена Ollama, загружена модель <code>llama3.2:1b</code>, проверена генерация ответа через CLI и открыт интерфейс Open WebUI. Контейнеры и сеть удалены после проверки, тома с данными сохранены.

[← Ко всем Docker-практическим работам](../README.md)
