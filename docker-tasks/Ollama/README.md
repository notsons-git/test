<div align="center">

[![BACK TO DOCKER](https://img.shields.io/badge/←_DOCKER_TASKS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Ollama и Open WebUI в Docker

**Локальная языковая модель · API Ollama · веб-интерфейс**

</div>

**Цель:** запустить Ollama, загрузить небольшую языковую модель и отправить ей запрос через терминал или Open WebUI.

> Загрузка модели требует места на диске и интернет-трафика. Для компьютеров с ограниченными ресурсами начни с небольшой модели, например `llama3.2:1b`. На CPU генерация может быть медленной.

## 1. Создание Docker-сети и тома

```bash
docker network create ollama-net
docker volume create ollama_data
docker volume create openwebui_data
# Скриншот: ollama-resources.png — созданные сеть и тома
```

## 2. Запуск Ollama

```bash
docker run -d --name ollama --network ollama-net \
  -v ollama_data:/root/.ollama \
  -p 11434:11434 \
  ollama/ollama:latest
docker ps
# Скриншот: ollama-run.png — работающий контейнер Ollama
```

Загрузить модель:

```bash
docker exec -it ollama ollama pull llama3.2:1b
docker exec ollama ollama list
# Скриншот: ollama-model.png — модель llama3.2:1b в списке
```

## 3. Проверка модели

```bash
docker exec -it ollama ollama run llama3.2:1b "Кратко объясни, что такое Docker."
# Скриншот: ollama-answer.png — ответ локальной модели в терминале
```

## 4. Запуск Open WebUI

```bash
docker run -d --name open-webui --network ollama-net \
  -p 3000:8080 \
  -v openwebui_data:/app/backend/data \
  -e OLLAMA_BASE_URL=http://ollama:11434 \
  ghcr.io/open-webui/open-webui:main
docker ps
# Скриншот: openwebui-run.png — контейнер Open WebUI запущен
```

Открой **http://localhost:3000/**, создай локальную учётную запись и выбери загруженную модель.

<!-- Скриншот: img/openwebui-chat.png — диалог с локальной моделью в браузере -->

## 5. Завершение

```bash
docker stop open-webui ollama
docker rm open-webui ollama
docker network rm ollama-net
# Скриншот: cleanup.png — контейнеры и сеть остановлены и удалены
```

Тома с моделями и настройками оставлены. Их можно использовать при следующем запуске.

## Результат

Запущена Ollama, загружена модель, проверена генерация ответа в терминале и через веб-интерфейс Open WebUI.

[← Ко всем Docker-практическим работам](../README.md)