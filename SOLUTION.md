# Результаты выполнения task01–task15

Стенд запущен локально в Docker. Все артефакты опубликованы в репозиторий `myapp-local`, а требуемые выводы и скриншоты сохранены в `evidence/`.

Пароль администратора в файлы не записан. Для повторного запуска скриптов нужно задать его через окружение:

```bash
export ARTIFACTORY_PASSWORD='ваш_пароль'
```

| Задание | Результат |
|---|---|
| task01 | [Контейнеры `artifactory` и `artifactory-postgres` запущены](evidence/task01.txt) |
| task02 | [Health API и UI возвращают HTTP 200](evidence/task02.txt) |
| task03 | [Вход в Artifactory после смены пароля](evidence/task03.png) |
| task04 | [Репозиторий `myapp-local` создан через UI](evidence/task04.png) |
| task05 | [Список репозиториев через REST API](evidence/task05.txt) |
| task06 | [Содержимое архива `myapp-1.0.0.tar.gz`](evidence/task06.txt) |
| task07 | [JSON после публикации версии 1.0.0](evidence/task07.txt) |
| task08 | [Файл и контрольные суммы в UI](evidence/task08.png) |
| task09 | [Скачанный `myapp-1.0.0.tar.gz`](evidence/task09.txt) |
| task10 | [Совпадающие суммы до повреждения, новая сумма после него и восстановление файла](evidence/task10.txt) |
| task11 | [Публикация 1.0.1](evidence/task11.txt), [две версии в дереве артефактов](evidence/task11.png) |
| task12 | [Паспорт файла и список версий в папке](evidence/task12.txt) |
| task13 | [Готовый конвейер](task13-pipe/info.sh), [полученный SHA-256](evidence/task13.txt) |
| task14 | [HTTP 201 с верной суммой и HTTP 409 с неверной](evidence/task14.txt) |
| task15 | [Оба AQL-запроса и их результаты](evidence/task15.txt) |

Конвейер из задания 13:

```bash
curl -s -u "admin:$ARTIFACTORY_PASSWORD" \
  http://localhost:8081/artifactory/api/storage/myapp-local/myapp/1.0.0/myapp-1.0.0.tar.gz \
  | grep "sha256" | cut -d'"' -f4 | sort -u
```

Итоговый запрос из задания 15, возвращающий только файл версии 1.0.0:

```text
items.find({"repo": "myapp-local", "path": {"$match": "myapp/1.0.0*"}})
```
