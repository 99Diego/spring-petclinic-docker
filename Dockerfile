# Multi-stage build: build and run PetClinic app
FROM hlebsur/pet_clinic_not_full:latest as build

FROM eclipse-temurin:17-jre-jammy as production

WORKDIR /app

# Copy the JAR built in previous stage
COPY --from=build /app/target/spring-petclinic-*.jar spring-petclinic.jar

EXPOSE 8080

# Healthcheck using Spring Actuator
HEALTHCHECK --interval=30s --timeout=20s --start-period=60s --retries=5 \
  CMD curl -f http://localhost:8080/actuator/health || exit 1

# Run the app
CMD ["java", "-Djava.security.egd=file:/dev/urandom", "-jar", "spring-petclinic.jar"]

