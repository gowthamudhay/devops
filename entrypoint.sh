#!/bin/sh

set -e

if [! -f /app/instances/flaskr.sqlite ]; then
    flask -app flaskr init-db
fi

exec gunicorn --bind 0.0.0.0:5000 'flaskr:create_app()'