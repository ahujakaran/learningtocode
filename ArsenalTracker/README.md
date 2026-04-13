# ArsenalTracker (iOS, Phase 1)

A tiny SwiftUI app for tracking Arsenal FC.

**Phase 1 features**
- **Fixtures** — next scheduled Arsenal matches across all competitions.
- **Chatter** — hot posts from [r/Gunners](https://reddit.com/r/Gunners).

Later phases will add injury news, pundit analysis, and odds/title
probability. Phase 1 is deliberately tiny so the project stays easy to
understand.

## Setup (first time)

You'll need a Mac with Xcode 15 or later.

### 1. Get a free football-data.org API key

1. Go to https://www.football-data.org/client/register
2. Sign up (email + password).
3. Copy the API token they email you.

### 2. Create your `Secrets.swift`

From the repo root:

```bash
cp ArsenalTracker/ArsenalTracker/Secrets.swift.example \
   ArsenalTracker/ArsenalTracker/Secrets.swift
```

Open `Secrets.swift` in any editor and replace `YOUR_KEY_HERE` with the
token from step 1. This file is git-ignored — it will not be committed.

### 3. Create the Xcode project

Phase 1 ships the Swift source files but not an `.xcodeproj` (Xcode
projects are binary-ish and hard to author without Xcode itself). So
on your Mac:

1. Open Xcode → **File → New → Project**.
2. Choose **iOS → App**, click Next.
3. Name it `ArsenalTracker`, interface **SwiftUI**, language **Swift**.
4. Save it **inside** the `ArsenalTracker/` folder of this repo, replacing
   the default files Xcode creates.
5. In the Xcode project navigator, drag the `Views`, `Services`, `Models`,
   and `DesignSystem` folders from Finder into the project. Check
   "Create groups". Also drag in `Secrets.swift`.
6. Delete Xcode's auto-generated `ContentView.swift` and its own
   `ArsenalTrackerApp.swift` — ours replaces them.

### 4. Run it

- Pick the **iPhone 15** simulator in the toolbar.
- Press **⌘R**.
- The Fixtures tab should load within a second or two. Switch to Chatter
  and the Reddit posts should load the same way.
- Pull down on either list to refresh.

## Troubleshooting

- **"Access denied (403)" on Fixtures.** Your API key is missing or
  wrong — double-check `Secrets.swift`.
- **Chatter is empty or fails.** Reddit rate-limits aggressively. Wait a
  minute and pull to refresh.
- **Nothing happens when I press ⌘R.** Make sure the iOS simulator is
  selected, not "My Mac".

## Project layout

```
ArsenalTracker/
  ArsenalTrackerApp.swift   App entry point (the TabView)
  Views/                    One file per screen
  Services/                 HTTP clients, one per data source
  Models/                   Codable types + clean UI models
  DesignSystem/             Tokens, card modifier, empty/loading/error views
```

The whole app is ~250 lines of Swift. If you're new to iOS, start reading
from `ArsenalTrackerApp.swift` and follow the references.
