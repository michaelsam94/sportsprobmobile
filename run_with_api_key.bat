@echo off
REM Script to run Flutter app with API key on Windows
REM Usage: run_with_api_key.bat [device_id]

set API_KEY=sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw
set BASE_URL=http://13.61.32.82

if "%1"=="" (
    flutter run --dart-define=API_KEY=%API_KEY% --dart-define=BASE_URL=%BASE_URL%
) else (
    flutter run -d %1 --dart-define=API_KEY=%API_KEY% --dart-define=BASE_URL=%BASE_URL%
)

