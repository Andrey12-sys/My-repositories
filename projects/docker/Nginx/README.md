# Веб-сервер

Цель: изучить Nginx в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull nginx:alpine
```

## Проверка

```bash
docker run -d --name lab-nginx -p 127.0.0.1:8087:80 nginx:alpine
docker ps --filter name=lab-nginx
```

curl http://localhost:8087

## Очистка

```bash
docker rm -f lab-nginx
```


Статус: учебная инструкция, запуск не проверен.
