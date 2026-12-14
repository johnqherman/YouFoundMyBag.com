#!/bin/bash
set -e

cd /var/www/youfoundmybag

git fetch origin
git reset --hard origin/master

docker compose pull app
docker compose up -d

docker image prune -f
