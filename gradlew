#!/usr/bin/env sh
set -eu
GRADLE_VERSION=8.9
GRADLE_BASE="${GRADLE_USER_HOME:-$HOME/.gradle}/chx-gradle"
GRADLE_HOME="$GRADLE_BASE/gradle-$GRADLE_VERSION"
GRADLE_ZIP="$GRADLE_BASE/gradle-$GRADLE_VERSION-bin.zip"
if [ ! -x "$GRADLE_HOME/bin/gradle" ]; then
  echo "[CHX] Gradle $GRADLE_VERSION belum tersedia. Mengunduh Gradle resmi..."
  mkdir -p "$GRADLE_BASE"
  if command -v curl >/dev/null 2>&1; then
    curl -fL "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip" -o "$GRADLE_ZIP"
  elif command -v wget >/dev/null 2>&1; then
    wget "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip" -O "$GRADLE_ZIP"
  else
    echo "Perlu curl atau wget untuk mengunduh Gradle." >&2
    exit 1
  fi
  unzip -q -o "$GRADLE_ZIP" -d "$GRADLE_BASE"
fi
exec "$GRADLE_HOME/bin/gradle" "$@"
