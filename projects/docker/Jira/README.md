# Система управления задачами

Цель: изучить Jira в рамках практики контейнеризации.

## Подготовка

```bash
docker --version
docker pull atlassian/jira-software:latest
```

## Проверка

```bash
docker run -d --name lab-jira -p 127.0.0.1:8086:8080 atlassian/jira-software:latest
docker ps --filter name=lab-jira
```

Откройте интерфейс настройки; потребуется лицензия и достаточная память.

## Очистка

```bash
docker rm -f lab-jira
```


Статус: учебная инструкция, запуск не проверен.
