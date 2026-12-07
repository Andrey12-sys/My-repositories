# Интерфейс управления БД

Цель: изучить Adminer в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull adminer:4
```

## Проверка

```bash
docker run -d --name lab-adminer -p 127.0.0.1:8081:8080 adminer:4
docker ps --filter name=lab-adminer
```

Откройте http://localhost:8081; для входа потребуется отдельная база.

## Очистка

```bash
docker rm -f lab-adminer
```


Статус: учебная инструкция, запуск не проверен.
