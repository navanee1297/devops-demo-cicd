
# Use Java 21 runtime
FROM eclipse-temurin:21-jre

# Set working directory inside the container
WORKDIR /app

# Copy Maven-generated JAR into the container
COPY target/devops-demo-0.0.1-SNAPSHOT.jar app.jar

# Application runs on port 8080
EXPOSE 8080

# Start the Spring Boot application
ENTRYPOINT ["java", "-jar", "app.jar"]
