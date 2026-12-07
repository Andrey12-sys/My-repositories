# HTTP-сервер Python

Цель: изучить HTTPserverFiles в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull python:3.12-alpine
```

## Проверка

```bash
docker run -d --name lab-httpserverfiles -p 127.0.0.1:8085:8000 -v "$PWD/site:/data:ro" -w /data python:3.12-alpine python -m http.server 8000
docker ps --filter name=lab-httpserverfiles
```

Создайте каталог site с тестовыми файлами.

## Очистка

```bash
docker rm -f lab-httpserverfiles
```


Статус: учебная инструкция, запуск не проверен.
