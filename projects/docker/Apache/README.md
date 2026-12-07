# HTTP-сервер Apache

Цель: изучить Apache в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull httpd:2.4
```

## Проверка

```bash
docker run -d --name lab-apache -p 127.0.0.1:8082:80 httpd:2.4
docker ps --filter name=lab-apache
```

Откройте http://localhost:8082.

## Очистка

```bash
docker rm -f lab-apache
```


Статус: учебная инструкция, запуск не проверен.
