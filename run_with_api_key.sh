#!/bin/bash
# Script to run Flutter app with API key
# Usage: ./run_with_api_key.sh [device_id]

API_KEY="sk_aHfO6Kqej7ZySCzwKIqS3ycnMgqdCYKrd5uYZDitfpw"
BASE_URL="http://13.61.32.82"

if [ -z "$1" ]; then
    flutter run --dart-define=API_KEY=$API_KEY --dart-define=BASE_URL=$BASE_URL
else
    flutter run -d "$1" --dart-define=API_KEY=$API_KEY --dart-define=BASE_URL=$BASE_URL
fi

