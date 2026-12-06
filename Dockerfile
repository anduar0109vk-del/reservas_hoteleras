FROM eclipse-temurin:25-jdk AS build
WORKDIR /workspace

COPY pom.xml ./
COPY .mvn .mvn
COPY mvnw mvnw
RUN chmod +x mvnw

COPY src src
RUN ./mvnw -q -DskipTests package

FROM eclipse-temurin:25-jre
WORKDIR /app

COPY --chown=10001:10001 --from=build /workspace/target/*.jar app.jar
EXPOSE 39000

USER 10001:10001
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
