# Stage 1: Build
# Usa una combinazione Maven/Temurin supportata ufficialmente
FROM maven:3.9.6-eclipse-temurin-21 AS build
WORKDIR /app

COPY pom.xml .
RUN mvn dependency:go-offline -B

COPY src ./src
RUN mvn clean package -DskipTests

# 2. Stage 2: Runtime leggero
# Usa un JRE 21 leggero e compatibile con ARM (Alpine)
FROM eclipse-temurin:21-jre-alpine AS runtime
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","app.jar"]