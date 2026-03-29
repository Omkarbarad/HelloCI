@echo off
echo === Starting Build ===
if not exist out mkdir out
javac -d out src\com\example\HelloWorld.java
if %errorlevel% neq 0 (
    echo BUILD FAILED
    exit /b 1
)
jar cfe HelloWorld.jar com.example.HelloWorld -C out .
echo === Build Successful ===
java -jar HelloWorld.jar