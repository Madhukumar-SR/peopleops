FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src src
RUN set -eu; for delay in 0 20 60; do \
    if [ "$delay" -gt 0 ]; then sleep "$delay"; fi; \
    if mvn -B -U -Dmaven.wagon.http.retryHandler.count=3 -DskipTests package; then exit 0; fi; \
  done; exit 1
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/employee-management-1.0.0.jar app.jar
ENV PORT=8080
ENTRYPOINT ["java","-jar","app.jar"]
