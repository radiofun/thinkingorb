import thinkingorb
import SwiftUI


@main
struct ThinkingApp: App {
    var body: some Scene {
        WindowGroup {
            ThinkingOrb()
                .onDisappear {
                    exit(0)
                }
        }
        .windowStyle(.plain)
        .windowLevel(.desktop)
        .windowResizability(.contentSize)
        .defaultWindowPlacement({ content, context in
            let rect = context.defaultDisplay

            return .init(.zero, size: .init(content.sizeThatFits(.init(rect.bounds.size))))
         })
         .restorationBehavior(.disabled)
    }
}
