#!/bin/bash

echo "Общее количество документов:"
docker compose exec -T mongos_router mongosh --port 27020 --quiet <<EOF
use somedb;
db.helloDoc.countDocuments();
exit();
EOF

echo
echo
echo "====="
echo

echo "Количество реплик в первом шарде:"
docker compose exec -T shard1-1 mongosh --port 27018 --quiet <<EOF
print(rs.status().members.length);
exit();
EOF

echo "Типы реплик:"
docker compose exec -T shard1-1 mongosh --port 27018 --quiet <<EOF
rs.status().members.forEach(function(member) {
  print(member.name + " - " + member.stateStr);
});
EOF

echo "Количество документов в первом шарде:"
docker compose exec -T shard1-1 mongosh --port 27018 --quiet <<EOF
use somedb;
db.helloDoc.countDocuments();
exit();
EOF

echo
echo
echo "====="
echo

echo "Количество реплик во втором шарде:"
docker compose exec -T shard2-1 mongosh --port 27019 --quiet <<EOF
print(rs.status().members.length);
exit();
EOF

echo "Типы реплик:"
docker compose exec -T shard2-1 mongosh --port 27019 --quiet <<EOF
rs.status().members.forEach(function(member) {
  print(member.name + " - " + member.stateStr);
});
EOF

echo "Количество документов во втором шарде:"
docker compose exec -T shard2-1 mongosh --port 27019 --quiet <<EOF
use somedb;
db.helloDoc.countDocuments();
exit();
EOF
echo