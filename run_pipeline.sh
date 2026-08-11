#!/bin/sh

cd /Applications/data_engineering/tutorials/project-2 || exit 1

/usr/local/bin/docker compose run --rm elt_script

if [ $? -eq 0 ]; then
    /usr/local/bin/docker compose run --rm dbt
fi