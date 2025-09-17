import WidgetKit
import SwiftUI

// MARK: - Shared Data Model
struct RaceEntry: TimelineEntry {
    let date: Date
    let time: String
    let distance: String
}

// MARK: - Provider
struct RaceProvider: TimelineProvider {
    func placeholder(in context: Context) -> RaceEntry {
        RaceEntry(date: Date(), time: "00:00", distance: "0.00 mi")
    }

    func getSnapshot(in context: Context, completion: @escaping (RaceEntry) -> Void) {
        let entry = RaceEntry(date: Date(), time: "00:00", distance: "0.00 mi")
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<RaceEntry>) -> Void) {
        // 🚀 Read latest values from shared storage (App Groups)
        let defaults = UserDefaults(suiteName: "group.com.hbox.mielo") // 👈 must match App Group
        let time = defaults?.string(forKey: "race_time") ?? "00:00"
        let distance = defaults?.string(forKey: "race_distance") ?? "0.00 mi"

        let entry = RaceEntry(date: Date(), time: time, distance: distance)

        // Refresh every 5 minutes
        let timeline = Timeline(entries: [entry], policy: .after(Date().addingTimeInterval(300)))
        completion(timeline)
    }
}

// MARK: - View
struct RaceWidgetEntryView : View {
    var entry: RaceProvider.Entry

    var body: some View {
        VStack {
            Text("🏃 Race Progress")
                .font(.headline)
            Text("⏱ \(entry.time)")
                .font(.title2)
            Text("📏 \(entry.distance)")
                .font(.subheadline)
        }
        .padding()
    }
}

// MARK: - Widget
@main
struct MieloRaceWidget: Widget {
    let kind: String = "MieloRaceWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: RaceProvider()) { entry in
            RaceWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Race Progress")
        .description("See your current race time and distance.")
        .supportedFamilies([.systemSmall, .systemMedium]) // Lock screen uses small
    }
}
