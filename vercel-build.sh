#!/usr/bin/env bash
# Vercel's build image has no Flutter SDK, so this bootstraps a pinned
# version (matching what the app is developed against) instead of
# tracking the "stable" branch — a moving target would make builds
# non-reproducible and could break silently on a future rebuild.
set -euo pipefail

FLUTTER_VERSION="3.38.3"
FLUTTER_HOME="$HOME/flutter"

if [ ! -d "$FLUTTER_HOME" ]; then
  git clone https://github.com/flutter/flutter.git --depth 1 "$FLUTTER_HOME"
  (
    cd "$FLUTTER_HOME"
    git fetch --depth 1 origin "refs/tags/$FLUTTER_VERSION"
    git checkout FETCH_HEAD
  )
fi

export PATH="$PATH:$FLUTTER_HOME/bin"

flutter config --enable-web --no-analytics
flutter pub get

# Fail fast with a clear message rather than baking empty strings into
# the build and hitting EnvConfig's confusing runtime error later.
: "${SUPABASE_URL:?SUPABASE_URL is not set — add it in Vercel Project Settings → Environment Variables}"
: "${SUPABASE_ANON_KEY:?SUPABASE_ANON_KEY is not set — add it in Vercel Project Settings → Environment Variables}"

flutter build web --release \
  --dart-define=SUPABASE_URL="$SUPABASE_URL" \
  --dart-define=SUPABASE_ANON_KEY="$SUPABASE_ANON_KEY" \
  --dart-define=LIVEKIT_URL="${LIVEKIT_URL:-}"
