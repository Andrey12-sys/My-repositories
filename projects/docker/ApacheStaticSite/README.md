# Статический сайт Apache

Цель: изучить ApacheStaticSite в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull httpd:2.4
```

## Проверка

```bash
docker run -d --name lab-apachestaticsite -p 127.0.0.1:8083:80 -v "$PWD/site:/usr/local/apache2/htdocs:ro" httpd:2.4
docker ps --filter name=lab-apachestaticsite
```

Создайте site/index.html перед запуском. Откройте http://localhost:8083.

## Очистка

```bash
docker rm -f lab-apachestaticsite
```


Статус: учебная инструкция, запуск не проверен.
