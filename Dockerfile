FROM gradle:8.7-jdk-21-and-22 AS build
WORKDIR /app
COPY . .
RUN gradle build --no-daemon

FROM eclipse-temurin:21-jdk-alpine
WORKDIR /app
COPY --from=build  /app/build/libs/*.jar app/notificacao.jar
EXPOSE 8083
CMD ["java", "-jar", "/app/notificacao.jar"]
