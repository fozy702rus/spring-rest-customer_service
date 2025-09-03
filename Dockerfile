# build-stage
FROM maven:3.9.6-eclipse-temurin-21 AS customer-service-app
WORKDIR /app
COPY pom.xml .
COPY keystore.p12 .
COPY src ./src
RUN mvn package -DskipTests #/app/target/customer-service-0.0.1-SNAPSHOT.jar

# run-stage
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=customer-service-app /app/target/*.jar customer-service.jar
COPY --from=customer-service-app /app/keystore.p12 .
EXPOSE 8080
EXPOSE 8443
EXPOSE 5005
ENTRYPOINT ["java","-jar","customer-service.jar"]