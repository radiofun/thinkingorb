# thinkingorb

A SwiftUI ambient animation that mimics an AI "thinking" state — softly pulsing, rotating blurred shapes that form a glowing orb.

## What it does

Three blurred rounded rectangles rotate in opposite directions around a shared center, driven by a sinusoidal timer. The counter-rotating shapes blend together to create an organic, breathing glow effect against a dark indigo background — evocative of a model processing a query.

## Features

- Smooth sinusoidal animation loop at 100 fps via `Timer.publish`
- Counter-rotating blur layers to produce a dynamic orb form
- No external dependencies — pure SwiftUI

## Tech Stack

- **SwiftUI** — `ZStack`, `blur`, `rotationEffect`, `Timer`
- **Combine** — `Timer.publish` for the animation loop

## Requirements

- Xcode 15+
- iOS 17+ / macOS 14+

## How to Run

1. Add `thinkingorb.swift` to an Xcode project or Swift Playground.
2. Set `ThinkingOrb()` as the root view.
3. Build and run.

## License

Apache License 2.0 — see [LICENSE](LICENSE) for details.
