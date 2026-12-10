# Stage 1: Build the WAR with Maven
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests
# Stage 2: Deploy to Apache Tomcat
FROM tomcat:10.1-jdk17-temurin
COPY --from=build /app/target/techstore.war \
    /usr/local/tomcat/webapps/techstore.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
