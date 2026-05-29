#!/usr/bin/env bash
set -e

echo "Building Angular web app..."
cd web
npm run build

echo "Validating Flutter mobile app..."
cd ../mobile
flutter pub get
flutter build ios --simulator --no-pub || flutter build apk --debug

echo "Scaffolding validation successful."
