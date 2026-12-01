FROM maven:latest AS bulid
WORKDIR /app
COPY pom.xml
COPY src ./src
RUN mvn clean package -DskipTests
FROM eclipse-temurin:117-jdk
NORKDIR /demo
COPY --frombuild /opp/target/t.jar petcliniLe.jar
CMD ["java", "-jar","petclinic.jar"]
