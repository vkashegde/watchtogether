# WatchTogether

A realtime watch-together web app: a host shares their screen and others
join a room link to watch along, chat, and send emoji reactions.

This is **Phase 1** — project foundation and room UI. Screen sharing itself
(LiveKit) is wired as a clean integration boundary but not "live" yet — see
[Media / LiveKit status](#media--livekit-status) below.

## Tech stack

- Flutter Web + Dart, Cubit (`flutter_bloc`) for state management
- Supabase: Postgres, Realtime, anonymous auth
- LiveKit Cloud for WebRTC (integration boundary only in this phase)
- Clean architecture: `UI → Cubit → Repository → Data source`, one
  `data/domain/presentation` split per feature under `lib/features/`

## Required environment variables

Copy `env/dev.json.example` to `env/dev.json` (gitignored) and fill in:

| Key | Required | Description |
| --- | --- | --- |
| `SUPABASE_URL` | Yes | Your Supabase project URL |
| `SUPABASE_ANON_KEY` | Yes | Supabase anon/publishable key |
| `LIVEKIT_URL` | No | LiveKit Cloud WebSocket URL. Leave empty — without a token-minting endpoint (next phase), the video area just shows an "isn't configured yet" placeholder either way. |

## Running locally

```bash
flutter pub get
flutter run -d chrome --dart-define-from-file=env/dev.json
```

## Database setup

Apply the migrations in `supabase/migrations/` in order (via the Supabase
CLI, `supabase db push`, or by running each `.sql` file against your
project in the SQL editor). They create `rooms`, `participants`,
`messages`, `reactions`, enable Row Level Security on all four, and add
them to the `supabase_realtime` publication.

## Media / LiveKit status

Screen sharing needs a LiveKit access token, and minting one requires the
project's API secret — that can't live in a Flutter web build, so it needs
a small signing service (a Supabase Edge Function is the natural fit).
That's explicitly out of scope for this phase. `MediaRepository` and
`MediaCubit` are fully implemented against `livekit_client`, and the room
screen reflects an honest "not configured" state; wiring in a real token
source is additive work, not a rewrite.

## Project structure

```
lib/
  core/           # config, network, session, errors, theme, DI — shared infra
  features/
    home/         # landing page, create/join room
    room/         # room shell, participants, responsive layout
    chat/         # realtime chat
    reactions/    # emoji reactions + floating animation
    media/        # LiveKit integration boundary
  routing/
supabase/migrations/
```
