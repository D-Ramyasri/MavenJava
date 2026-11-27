FROM maven:3.9-eclipse-temurin-17 AS build

WORKDIR /app

COPY . .

RUN mvn clean package

CMD ["java", "-cp", "target/classes", "com.example1.javamaven1.App"]