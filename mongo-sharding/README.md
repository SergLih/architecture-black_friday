# mongo-sharding

## Как запустить

Запускаем mongodb и приложение

```shell
docker compose up -d
```

Инициализируем конфигурационный сервер и шарды

```shell
./scripts/mongo-sharding-init.sh
```

## Как проверить

Запускаем вывод количества записей на шардах

```shell
./scripts/mongo-sharding-test.sh
```

Вывод отобразится в таком виде, где 492 и 508 - количество записей на шардах

```log
shard1 [direct: primary] test> switched to db somedb
shard1 [direct: primary] somedb> 492
shard1 [direct: primary] somedb> 
shard2 [direct: primary] test> switched to db somedb
shard2 [direct: primary] somedb> 508
shard2 [direct: primary] somedb>
```

### Удаление контейнеров

После выполнения задания можно полностью остановить и удалить все контейнеры, сети и тома, связанные с текущим проектом (если сохранять данные в контейнерах - убрать `-v`)

```shell
docker compose down -v --remove-orphans
```