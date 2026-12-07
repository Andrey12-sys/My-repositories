# Реляционная база

Цель: изучить MySQL в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull mysql:8
```

## Проверка

```bash
docker run -d --name lab-mysql -e MYSQL_RANDOM_ROOT_PASSWORD=yes mysql:8
docker ps --filter name=lab-mysql
```

Проверьте docker logs lab-mysql; дождитесь готовности сервера.

## Очистка

```bash
docker rm -f lab-mysql
```


Статус: учебная инструкция, запуск не проверен.
