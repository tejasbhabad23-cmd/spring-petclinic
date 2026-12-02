# Stage 1: Build
FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /app

COPY pom.xml .
COPY src ./src

RUN mvn clean package -DskipTests

# Stage 2: Run
FROM eclipse-temurin:21-jre

WORKDIR /demo

COPY --from=build /app/target/*.jar petclinic.jar

EXPOSE 8080

CMD ["java", "-jar", "petclinic.jar"]

