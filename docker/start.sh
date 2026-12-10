#!/bin/sh
set -eu

: "${DB_USER:?}" "${DB_PASSWORD:?}"

if [ -n "${DATABASE_URL:-}" ]; then
    : "${GATEWAY_USER:?}" "${GATEWAY_PASSWORD:?}"
    export DB_URL="jdbc:postgresql://${DATABASE_URL##*@}"
    PGCONNECT_TIMEOUT=10 psql -X --set=ON_ERROR_STOP=1 \
        --dbname="$DATABASE_URL" --file=/opt/jdbc/init-render.sql
    cp /opt/jdbc/render-web.xml "$CATALINA_HOME/webapps/ROOT/WEB-INF/web.xml"
    cp /opt/jdbc/tomcat-users.xml "$CATALINA_HOME/conf/tomcat-users.xml"
fi

: "${DB_URL:?}"
exec catalina.sh run
