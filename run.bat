@echo off
echo Checking environment...

:: Check if Docker is running
docker info >nul 2>&1
if %errorlevel% == 0 (
    echo [INFO] Docker is running. Starting with Docker Compose...
    docker-compose up --build
) else (
    echo [WARN] Docker is NOT running. Falling back to local Java execution...
    if exist "target\java-chat-kube-0.0.1-SNAPSHOT.jar" (
        java -jar target\java-chat-kube-0.0.1-SNAPSHOT.jar
    ) else (
        echo [ERROR] JAR file not found. Please run 'mvn clean package' first.
        pause
    )
)
