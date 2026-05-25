# Simple Console Chat

Python chat prototype with a console socket client/server entry point and a Tkinter GUI launcher. The project can also run the Tkinter interface inside Docker through noVNC, so it is usable from a browser on macOS and Linux without configuring a local X server.

Русская версия ниже.

---

## English

### What Is Included

- `main.py` - console chat prototype based on Python sockets.
- `gui-tkinter.py` - Tkinter connection window.
- `Dockerfile` - Docker image with Python, Tkinter, Xvfb, x11vnc and noVNC.
- `docker-compose.yml` - starts the GUI on `localhost:6080` and can run `main.py` interactively.
- `start.sh` - starts the virtual display, VNC bridge and Tkinter app inside the container.

### Requirements

For local Python launch:

- Python 3
- Tkinter installed on your system

For Docker launch:

- Docker
- Docker Compose

No XQuartz or local X11 setup is required for the Docker workflow.

### Run Locally

Console mode:

```bash
python main.py
```

Tkinter GUI mode:

```bash
python gui-tkinter.py
```

### Run With Docker

Build and start the Tkinter GUI container:

```bash
docker-compose up --build
```

Open the GUI in a browser:

```text
http://localhost:6080/vnc.html?autoconnect=true&resize=scale
```

Stop the container:

```bash
docker-compose down
```

Run the console chat from `main.py` interactively:

```bash
docker-compose run --rm --service-ports console
```

Example server session:

```text
Выбор (s / c): s
Ваш ник в чате (Enter = You): Server
Хост [Enter = 127.0.0.1]: 0.0.0.0
Порт [Enter = 9999]:
Server> hello
Server> /exit
```

Use `0.0.0.0` as the host when starting a server inside Docker, so the port published by Compose is reachable from outside the container.

In another terminal, connect a second local client:

```bash
nc localhost 9999
```

Then type messages and press Enter. Exit the Docker chat prompt with `/exit`.

### Notes

The Tkinter window is currently a GUI launcher/demo screen. The real socket chat logic lives in `main.py`; the GUI connection flow is not fully wired into the console chat yet.

---

## Русский

### Что Входит В Проект

- `main.py` - прототип консольного чата на Python sockets.
- `gui-tkinter.py` - окно подключения на Tkinter.
- `Dockerfile` - Docker-образ с Python, Tkinter, Xvfb, x11vnc и noVNC.
- `docker-compose.yml` - запускает GUI на `localhost:6080` и умеет интерактивно запускать `main.py`.
- `start.sh` - запускает виртуальный дисплей, VNC-мост и Tkinter-приложение внутри контейнера.

### Требования

Для локального запуска через Python:

- Python 3
- Tkinter, установленный в системе

Для запуска через Docker:

- Docker
- Docker Compose

Для Docker-запуска не нужен XQuartz на macOS и не нужна ручная настройка X11 на Linux.

### Локальный Запуск

Консольный режим:

```bash
python main.py
```

GUI на Tkinter:

```bash
python gui-tkinter.py
```

### Запуск Через Docker

Собрать и запустить контейнер с Tkinter GUI:

```bash
docker-compose up --build
```

Открыть GUI в браузере:

```text
http://localhost:6080/vnc.html?autoconnect=true&resize=scale
```

Остановить контейнер:

```bash
docker-compose down
```

Интерактивно запустить консольный чат из `main.py`:

```bash
docker-compose run --rm --service-ports console
```

Пример запуска сервера:

```text
Выбор (s / c): s
Ваш ник в чате (Enter = You): Server
Хост [Enter = 127.0.0.1]: 0.0.0.0
Порт [Enter = 9999]:
Server> hello
Server> /exit
```

При запуске сервера внутри Docker указывайте хост `0.0.0.0`, чтобы опубликованный Compose порт был доступен снаружи контейнера.

Во втором терминале можно подключить еще одного локального клиента:

```bash
nc localhost 9999
```

После подключения вводите сообщения и нажимайте Enter. Выйти из Docker-чата можно командой `/exit`.

### Примечания

Окно Tkinter сейчас работает как экран подключения/демо интерфейса. Реальная socket-логика чата находится в `main.py`; GUI-подключение пока не полностью связано с консольным чатом.

---

## Project Structure / Структура Проекта

```text
.
├── .dockerignore
├── Dockerfile
├── docker-compose.yml
├── gui-tkinter.py
├── main.py
├── README.md
└── start.sh
```

## License / Лицензия

MIT License
