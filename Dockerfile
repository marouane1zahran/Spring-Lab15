# Utilisation d'une image légère de Java 17
FROM eclipse-temurin:17-jdk-alpine

# Dossier de travail interne au conteneur
WORKDIR /opt/app

# Copie du JAR (ajuste le nom si ta version diffère)
COPY target/springdocker-0.0.1-SNAPSHOT.jar application.jar

# Port d'écoute
EXPOSE 8080

# Commande de lancement
ENTRYPOINT ["java", "-jar", "application.jar"]