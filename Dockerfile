# ขั้นตอนที่ 1: Build ไฟล์ WAR ด้วย Maven (ใช้ JDK 21 รองรับทั้งโปรเจกต์ Java 17 และ 21)
FROM maven:3.9-eclipse-temurin-21-alpine AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn clean package -DskipTests

# ขั้นตอนที่ 2: รันแอปด้วย JRE ขนาดเบาและคุม RAM ไม่ให้เกินโควตาฟรี 512 MB ของ Render
FROM eclipse-temurin:21-jre-alpine
WORKDIR /app
COPY --from=build /app/target/*.war app.war
#EXPOSE 8080
EXPOSE 4000
ENTRYPOINT ["java", "-Xmx300m", "-XX:+UseSerialGC", "-jar", "app.war"]