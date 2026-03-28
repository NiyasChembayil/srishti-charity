#!/usr/bin/env bash
# Exit on error
set -o errexit

# Clone flutter (stable) if it doesn't exist
if [ ! -d "flutter" ]; then
    git clone https://github.com/flutter/flutter.git -b stable flutter
fi

# Add flutter to path
export PATH="$PATH:`pwd`/flutter/bin"

# Enable web support
flutter config --enable-web

# Install dependencies
flutter pub get

# Build web application with API URL from environment variable
if [ -z "$API_URL" ]; then
    echo "Warning: API_URL environment variable is not set. Using default."
    flutter build web
else
    echo "Building flutter web with API_URL=$API_URL"
    flutter build web --dart-define=API_URL=$API_URL
fi
