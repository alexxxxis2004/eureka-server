FROM eclipse-temurin:17-jdk-alpine

WORKDIR /app

COPY target/*.jar app.jar

ENV PORT=8761
EXPOSE 8761

CMD ["sh", "-c", "java -jar -Dserver.port=$PORT app.jar"]
