#!/usr/bin/env bash
# Vercel's build image has no Flutter SDK, so this bootstraps a pinned
# version (matching what the app is developed against) instead of
# tracking the "stable" branch — a moving target would make builds
# non-reproducible and could break silently on a future rebuild.
set -euo pipefail

FLUTTER_VERSION="3.38.3"
FLUTTER_HOME="$HOME/flutter"

if [ ! -d "$FLUTTER_HOME" ]; then
  # Cloning the tag directly via --branch (rather than a two-step
  # clone-then-fetch) is what actually leaves a local tag ref in place —
  # the Flutter tool computes its own version with `git describe`, and
  # without that ref it silently reports "0.0.0-unknown", which then
  # fails pub's SDK version solving for every dependency.
  git clone https://github.com/flutter/flutter.git \
    --branch "$FLUTTER_VERSION" \
    --depth 1 \
    "$FLUTTER_HOME"
fi

export PATH="$PATH:$FLUTTER_HOME/bin"

flutter --version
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
