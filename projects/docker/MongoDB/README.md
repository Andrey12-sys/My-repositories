# Документная база

Цель: изучить MongoDB в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull mongo:7
```

## Проверка

```bash
docker run -d --name lab-mongodb mongo:7
docker ps --filter name=lab-mongodb
```

docker exec lab-mongodb mongosh --eval 'db.runCommand({ping:1})'

## Очистка

```bash
docker rm -f lab-mongodb
```


Статус: учебная инструкция, запуск не проверен.
