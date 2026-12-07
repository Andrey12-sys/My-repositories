# Реляционная СУБД

Цель: изучить PostgreSQL в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull postgres:16
```

## Проверка

```bash
docker run -d --name lab-postgresql -e POSTGRES_PASSWORD=local-demo-only postgres:16
docker ps --filter name=lab-postgresql
```

docker exec lab-postgresql pg_isready -U postgres

## Очистка

```bash
docker rm -f lab-postgresql
```


Статус: учебная инструкция, запуск не проверен.
