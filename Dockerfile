FROM openjdk:17-jdk-slim

ENV APP_HOME=/usr/src/app

WORKDIR $APP_HOME

COPY app/*.jar app.jar

EXPOSE 800

ENTRYPOINT ["java", "-jar", "app.jar"]
