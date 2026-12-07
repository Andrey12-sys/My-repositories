# Хранилище ключей

Цель: изучить Redis в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull redis:7-alpine
```

## Проверка

```bash
docker run -d --name lab-redis redis:7-alpine
docker ps --filter name=lab-redis
```

docker exec lab-redis redis-cli ping

## Очистка

```bash
docker rm -f lab-redis
```


Статус: учебная инструкция, запуск не проверен.
