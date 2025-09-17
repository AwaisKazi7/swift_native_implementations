import ActivityKit
import WidgetKit
import SwiftUI

struct MieloAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var time: String
        var distance: String
    }

    // Static data
    var title: String
}

struct MieloLiveActivityView: View {
    let context: ActivityViewContext<MieloAttributes>

    var body: some View {
        VStack {
            Text("🏃 \(context.attributes.title)")
                .font(.headline)
            Text("⏱ \(context.state.time)")
                .font(.title2)
            Text("📏 \(context.state.distance)")
                .font(.title3)
        }
        .padding()
    }
}

@available(iOSApplicationExtension 16.1, *)
struct MieloLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: MieloAttributes.self) { context in
            // Lock Screen view
            MieloLiveActivityView(context: context)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.center) {
                    VStack {
                        Text("🏃 Race in Progress")
                        Text("⏱ \(context.state.time)")
                        Text("📏 \(context.state.distance)")
                    }
                }
            } compactLeading: {
                Text("🏃")
            } compactTrailing: {
                Text(context.state.time)
            } minimal: {
                Text("⏱")
            }
        }
    }
}

@main
struct MieloLiveActivityBundle: WidgetBundle {
    var body: some Widget {
        if #available(iOSApplicationExtension 16.1, *) {
            MieloLiveActivity()
        }
    }
}

