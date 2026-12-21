<div align="center">

[![BACK TO DOCKERFILE LABS](https://img.shields.io/badge/←_DOCKERFILE_LABS-98CB00?style=for-the-badge&labelColor=161A13)](../README.md)

# Dockerfile — Hello, World

**Первый Dockerfile · Alpine Linux · запуск команды в контейнере**

![WIP](https://img.shields.io/badge/STATUS-WIP-D9A441?style=flat-square&labelColor=161A13)

</div>

**Среда:** Ubuntu в WSL с интеграцией Docker Desktop. Команды вводи в терминале Ubuntu, файлы редактируй в VS Code, открытом из WSL.

> Не удаляй другие контейнеры и образы ради этой работы. У каждой лабораторной свои имена. Для веб-приложений используется отдельный порт — проверь, что он свободен.

## 0. Подключение Docker Desktop к Ubuntu WSL

Сейчас ты работаешь в Ubuntu внутри WSL. Команда `docker` появится там только после включения интеграции Docker Desktop.

1. Запусти **Docker Desktop** в Windows и дождись состояния **Engine running**.
2. Открой **Settings → Resources → WSL Integration**.
3. Включи **Enable integration with my default WSL distro** и отдельно включи переключатель напротив той Ubuntu, в которой открыт этот терминал.
4. Нажми **Apply & Restart**.
5. Закрой Ubuntu-терминал и открой его снова.

Проверь, что Docker доступен:

~~~bash
docker --version
docker info
~~~

Если первая команда всё ещё отвечает `docker: command not found`, не переходи к сборке. Проверь в PowerShell Windows, что Ubuntu работает как WSL 2:

~~~powershell
wsl -l -v
~~~

Напротив нужной Ubuntu в столбце VERSION должно быть `2`. Если интеграция не отображается в настройках Docker Desktop, проверь, что Docker переключён на **Linux containers**, а не Windows containers.

Официальная инструкция: [Docker Desktop и WSL 2](https://docs.docker.com/desktop/features/wsl/).

## Как работать с этой инструкцией

- Блоки с пометкой `bash` или `powershell` — это **команды для терминала**.
- Блоки с пометкой `dockerfile`, `python`, `cpp`, `html`, `json` и другими языками — это **содержимое файлов**. Их не вводят в терминал.
- Для каждого файла ниже написано, какой файл открыть в VS Code. Вставь туда весь соответствующий блок и нажми **Ctrl+S**.
- Когда создашь и сохранишь все файлы, вернись в терминал Ubuntu. Команду `docker build` выполняй из папки проекта, указанной в первом шаге.

## 1. Создание проекта

~~~bash
mkdir -p ~/docker-projects/hello-world
cd ~/docker-projects/hello-world
touch Dockerfile
code .
# Скриншот: 01-project.png — открытый в VS Code проект с Dockerfile.
~~~

## 2. Dockerfile

**Куда вставлять:** в VS Code открой файл `Dockerfile` в панели Explorer. Полностью вставь следующий код в этот файл и сохрани его клавишами **Ctrl+S**. Код ниже не вводи в терминал.


~~~dockerfile
FROM alpine:latest
CMD ["echo", "Привет, Docker!"]
~~~

FROM выбирает базовый образ Alpine, а CMD задаёт команду, которая выполнится при запуске контейнера.

## 3. Сборка и запуск

~~~bash
docker build -t hello-world .
# Скриншот: 02-build.png — успешная сборка образа hello-world.
docker run --rm hello-world
# Скриншот: 03-run.png — команда и вывод «Привет, Docker!».
~~~

В терминале должна появиться строка приветствия. Параметр --rm удаляет контейнер после завершения, но сохраняет образ.


**Статус:** WIP — инструкция подготовлена, выполнение и скриншоты ещё не добавлены.

**Исходное задание:** [Привет, Docker!](https://github.com/rurewa/imfua/blob/main/content/Docker/Dockerfile/hello-world.md)

[← Ко всем лабораторным Dockerfile](../README.md)
