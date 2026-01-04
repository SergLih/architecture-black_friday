# mongo-sharding-repl

## Как запустить

Запускаем mongodb и приложение

```shell
docker compose up -d
```

Инициализируем конфигурационный сервер и шарды

```shell
./scripts/mongo-sharding-repl-init.sh
```

## Как проверить

Запускаем вывод количества записей на шардах

```shell
./scripts/mongo-sharding-repl-test.sh
```

Вывод отобразит общее количество записей, 492 и 508 - количество записей на шардах, а также количество реплик на каждом шарде и их типы.

```log
Общее количество документов:
[direct: mongos] test> switched to db somedb
[direct: mongos] somedb> 1000
[direct: mongos] somedb> 

=====

Количество реплик в первом шарде:
shard1 [direct: secondary] test> 3

shard1 [direct: secondary] test> Типы реплик:
shard1 [direct: secondary] test> ... ... shard1-1:27018 - SECONDARY
shard1-2:27021 - SECONDARY
shard1-3:27022 - PRIMARY

shard1 [direct: secondary] test> Количество документов в первом шарде:
shard1 [direct: secondary] test> switched to db somedb
shard1 [direct: secondary] somedb> 492
shard1 [direct: secondary] somedb> 

=====

Количество реплик во втором шарде:
shard2 [direct: primary] test> 3

shard2 [direct: primary] test> Типы реплик:
shard2 [direct: primary] test> ... ... shard2-1:27019 - PRIMARY
shard2-2:27023 - SECONDARY
shard2-3:27024 - SECONDARY

shard2 [direct: primary] test> Количество документов во втором шарде:
shard2 [direct: primary] test> switched to db somedb
shard2 [direct: primary] somedb> 508
shard2 [direct: primary] somedb>
```

### Удаление контейнеров

После выполнения задания можно полностью остановить и удалить все контейнеры, сети и тома, связанные с текущим проектом (если сохранять данные в контейнерах - убрать `-v`)

```shell
docker compose down -v --remove-orphans
```