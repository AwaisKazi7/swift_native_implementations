import ActivityKit
import WidgetKit
import SwiftUI

struct MieloLiveActivityWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: MieloAttributes.self) { context in
            // Lock Screen / Notification UI
            VStack {
                Text("🏃 \(context.attributes.title)")
                    .font(.headline)
                Text("⏱ \(context.state.time)")
                Text("📏 \(context.state.distance)")
            }
            .padding()
        } dynamicIsland: { context in
            // Dynamic Island (only visible on 14 Pro and above)
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    Text("⏱ \(context.state.time)")
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("📏 \(context.state.distance)")
                }
                DynamicIslandExpandedRegion(.bottom) {
                    Text("🏃 \(context.attributes.title)")
                }
            } compactLeading: {
                Text("⏱")
            } compactTrailing: {
                Text(context.state.time)
            } minimal: {
                Text("🏃")
            }
        }
    }
}

