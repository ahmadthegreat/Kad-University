FROM maven:3.9.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml ./pom.xml
COPY backend/*.java ./src/main/java/
COPY backend/data/ ./src/main/resources/data/
RUN mvn -q -DskipTests package

FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/kad-universiti-1.0.0.jar /app/app.jar
COPY frontend/ /app/frontend/
COPY backend/data/ /app/data/
ENV KAD_DATA_DIR=/tmp/kad-data
ENV KAD_FRONTEND_DIR=/app/frontend
EXPOSE 10000
CMD ["java", "-jar", "/app/app.jar"]
