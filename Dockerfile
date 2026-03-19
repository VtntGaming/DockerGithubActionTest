# --- GIAI ĐOẠN 1: BUILD ---
FROM maven:3.9-eclipse-temurin-25 AS builder
WORKDIR /app

# Copy file pom.xml trước để cache dependencies (chỉ tải lại khi pom thay đổi)
COPY pom.xml .
RUN mvn dependency:go-offline -B

# Copy toàn bộ source code
COPY src ./src

# Biên dịch code thành file .jar (bỏ qua chạy thử test để build nhanh)
RUN mvn package -DskipTests

# --- GIAI ĐOẠN 2: RUN ---
FROM eclipse-temurin:25-jre-jammy
WORKDIR /app

# Chỉ lấy file .jar từ builder (GĐ1) - dùng tên cụ thể thay vì wildcard
COPY --from=builder /app/target/VoTatNhatThien-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8080

# Lệnh "bật công tắc" để chạy ứng dụng
ENTRYPOINT ["java", "-jar", "app.jar"]