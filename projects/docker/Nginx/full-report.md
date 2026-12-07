# Практическая работа — Nginx в Docker

## Цель

Разобраться с готовыми Docker-образами, запустить веб-сервер Nginx, освоить команды управления контейнерами и заменить стандартную веб-страницу собственной.

## 1. Подготовка Docker

Перед началом нужно запустить Docker Desktop и проверить доступность Docker:

```bash
docker version
docker ps -a
docker images
```

Первая команда показывает версии клиента и сервера, вторая — все контейнеры, третья — загруженные образы. Если остались ненужные учебные контейнеры, их можно остановить и удалить по имени командами `docker stop ИМЯ` и `docker rm ИМЯ`. Остальные проекты удалять не нужно.

![Демонстрационный пример ожидаемого вывода](screenshots/01-docker.svg)

## 2. Загрузка и запуск Nginx

```bash
docker search nginx
docker run -d --name nginx-lab -p 127.0.0.1:80:80 nginx:latest
docker ps -a
docker images
```

Docker скачивает образ, если его нет локально, и создаёт контейнер. Флаг `-d` запускает его в фоне, `--name` задаёт имя, `-p` связывает порт компьютера с портом контейнера. Привязка к 127.0.0.1 ограничивает доступ локальным компьютером.

Проверка сервера через терминал (в Windows можно использовать `curl.exe`):

```bash
curl http://localhost/
```

Также нужно открыть [localhost](http://localhost/) в браузере. Ожидаемый результат — стандартная страница Welcome to nginx!.

![Демонстрационный пример ожидаемого вывода](screenshots/02-nginx.svg)

## 3. Управление контейнерами

```bash
docker stop nginx-lab
docker restart nginx-lab
docker ps
docker stop nginx-lab
docker rm nginx-lab
```

Остановка не удаляет контейнер, restart запускает его снова, а rm удаляет остановленный контейнер.

Из того же образа создаём другой контейнер с портом 81:

```bash
docker run -d --name nginx-second -p 127.0.0.1:81:80 nginx:latest
docker ps
```

Проверяем [localhost:81](http://localhost:81/). Затем удаляем учебный контейнер и образ (если он не используется другими контейнерами):

```bash
docker stop nginx-second
docker rm nginx-second
docker rmi nginx:latest
```

![Демонстрационный пример ожидаемого вывода](screenshots/03-port.svg)

## 4. Повторный запуск сервера

```bash
docker run -d --name nginx-lab -p 127.0.0.1:80:80 nginx:latest
docker images
docker ps
docker ps -a
```

При отсутствии образа Docker загрузит его заново. В списке работающих контейнеров ожидается nginx-lab со статусом Up.

## 5. Мониторинг и работа внутри контейнера

```bash
docker stats --no-stream nginx-lab
docker logs nginx-lab
docker exec -it nginx-lab bash
```

Stats показывает использование процессора и памяти, logs — сообщения сервера и HTTP-запросы, exec позволяет открыть оболочку внутри контейнера.

Внутри контейнера проверяем информацию о системе:

```bash
uname -a
cat /etc/os-release
```

Для знакомства с консольными утилитами в Debian-варианте образа:

```bash
apt update
apt install -y htop inxi cmatrix caca-utils mc micro
apt install -y fastfetch hollywood
```

Доступность fastfetch и hollywood зависит от версии Debian и подключённых репозиториев. Если пакет отсутствует, фиксируем это в отчёте, а не считаем установку успешной.

```bash
fastfetch
htop
cmatrix
cacafire
hollywood
```

- fastfetch — сведения о системе;
- htop — мониторинг процессов;
- cmatrix и cacafire — терминальные анимации;
- hollywood — демонстрация нескольких терминальных панелей;
- inxi — информация о системе, mc и micro — файловый менеджер и редактор.

Выход из интерактивных программ зависит от программы (например, q, F10 или Ctrl+C). Для выхода из оболочки контейнера:

```bash
exit
```

![Демонстрационный пример ожидаемого вывода](screenshots/04-monitor.svg)

## 6. Собственная страница

Стандартный HTML-файл Nginx расположен по адресу `/usr/share/nginx/html/index.html`. Создан отдельный файл [index.html](index.html) с тёмным оформлением, информацией о проекте и адаптивной разметкой.

Из папки с этим README выполняем:

```bash
docker cp index.html nginx-lab:/usr/share/nginx/html/index.html
docker exec nginx-lab cat /usr/share/nginx/html/index.html
curl http://localhost/
```

После обновления [страницы в браузере](http://localhost/) должен отображаться новый дизайн. Перезапуск Nginx для изменения статического HTML не требуется.

![Демонстрационный пример ожидаемого вывода](screenshots/05-page.svg)

## 7. Результаты проверки

После выполнения команд необходимо добавить собственные скриншоты: версия Docker, список контейнеров и образов, стандартная страница, второй контейнер, stats и logs, сведения об ОС и консольные утилиты, изменённая страница.

Встроенные изображения — демонстрационные схемы ожидаемого вывода, не скриншоты фактического запуска Docker. Реальные результаты пока не проверены.

## Вывод

Работа демонстрирует использование готового образа Nginx, создание и удаление контейнеров, проброс портов, просмотр логов и ресурсов, выполнение команд внутри контейнера и замену стандартной страницы собственной.

## Полезные ссылки

- [Docker — документация](https://docs.docker.com/)
- [Официальный образ Nginx](https://hub.docker.com/_/nginx)
- [Документация Nginx](https://nginx.org/en/docs/)
- [Пример задания](https://github.com/lokifarm13/lokifarm12/blob/main/dockerwork/nginx/README.md)
