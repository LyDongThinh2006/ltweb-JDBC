FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app

COPY pom.xml ./
COPY src/ ./src/
RUN mvn --batch-mode package

FROM tomcat:10.1-jre21-temurin-noble

RUN apt-get update \
    && apt-get install -y --no-install-recommends postgresql-client \
    && rm -rf /var/lib/apt/lists/* \
    && sed -i 's/port="8080"/port="${PORT}" address="0.0.0.0"/' "$CATALINA_HOME/conf/server.xml" \
    && printf '\n%s\n' 'org.apache.tomcat.util.digester.PROPERTY_SOURCE=org.apache.tomcat.util.digester.EnvironmentPropertySource' >> "$CATALINA_HOME/conf/catalina.properties"

COPY --from=build /app/target/JDBC/ "$CATALINA_HOME/webapps/ROOT/"
RUN mv "$CATALINA_HOME"/webapps/ROOT/WEB-INF/lib/postgresql-*.jar "$CATALINA_HOME/lib/"

COPY docker/start.sh docker/init-render.sql docker/render-web.xml docker/tomcat-users.xml sql/murach.sql /opt/jdbc/

ENV PORT=10000
EXPOSE 10000
CMD ["sh", "/opt/jdbc/start.sh"]
