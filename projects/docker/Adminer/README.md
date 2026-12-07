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

### Пример проверки (официальный скриншот)

![Интерфейс Adminer](https://www.adminer.org/static/images/adminer.webp)

[Источник: официальный сайт Adminer](https://www.adminer.org/en/). Изображение не является результатом локального запуска.

## Очистка

```bash
docker rm -f lab-adminer
```


Статус: учебная инструкция, запуск не проверен.
