FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /build
COPY VirtuNexa_Task_Manager_Java_Project.zip /tmp/project.zip
RUN apt-get update \
    && apt-get install -y --no-install-recommends unzip \
    && unzip /tmp/project.zip -d /tmp/project \
    && cp -a /tmp/project/virtunexa-task-manager/. /build/ \
    && mvn -B clean package -DskipTests \
    && rm -rf /var/lib/apt/lists/* /tmp/project /tmp/project.zip

FROM eclipse-temurin:17-jre
WORKDIR /app
COPY --from=build /build/target/*.jar app.jar
ENV PORT=8080
EXPOSE 8080
ENTRYPOINT ["sh", "-c", "java -Dserver.port=${PORT:-8080} -jar app.jar"]
