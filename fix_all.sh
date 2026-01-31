#!/bin/bash
# 1. Clear the failing stack
docker stack rm shopstream
sleep 10

# 2. Reset the MariaDB user in your init file
# Make sure your init.sql has 'appuser'@'%' 

# 3. Clean the volumes (The "Clean Slate")
docker volume rm mariadb-data redis-data || true
docker volume create mariadb-data
docker volume create redis-data

# 4. Redeploy
docker stack deploy -c docker-stack.yml shopstream
