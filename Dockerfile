FROM maven:3.9.3-eclipse-temurin-20 AS build
WORKDIR /app

# Copy only pom.xml first to leverage Docker cache
COPY pom.xml .

# Skip go-offline and just build
RUN mvn -B -DskipTests package

# Copy source code
COPY src ./src

# Build again to include src (optional)
RUN mvn -B -DskipTests package

# Set the runtime
FROM eclipse-temurin:20-jdk
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8081
CMD ["java", "-jar", "app.jar"]
