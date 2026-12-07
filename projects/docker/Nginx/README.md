# Nginx в Docker

[← Все лабораторные работы Docker](../../../DOCKER-LABS.md) · [← Все практические проекты](../../README.md)

**Материалы этой работы:** [Подробный отчёт](./full-report.md) · [Скриншоты и список необходимых кадров](./screenshots/README.md) · [Собственная HTML-страница](./index.html)

## Цель

Изучить запуск веб-сервера Nginx в Docker, проброс портов и замену стандартной страницы.

## Подготовка

```bash
docker --version
docker pull nginx:alpine
```

## Проверка

```bash
docker run -d --name lab-nginx -p 127.0.0.1:8087:80 nginx:alpine
docker ps --filter name=lab-nginx
curl http://localhost:8087
```

## Очистка

```bash
docker rm -f lab-nginx
```

> Статус: учебная инструкция, запуск не проверен. Не удаляйте контейнеры и образы, которые используются другими проектами.
