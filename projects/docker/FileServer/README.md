# Раздача файлов

Цель: изучить FileServer в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull nginx:alpine
```

## Проверка

```bash
docker run -d --name lab-fileserver -p 127.0.0.1:8084:80 -v "$PWD/site:/usr/share/nginx/html:ro" nginx:alpine
docker ps --filter name=lab-fileserver
```

Создайте site/index.html и тестовый файл; проверьте доступ через браузер.

## Очистка

```bash
docker rm -f lab-fileserver
```


Статус: учебная инструкция, запуск не проверен.
