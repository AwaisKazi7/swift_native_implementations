import ActivityKit

// Attributes = static info about the activity
struct MieloAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var time: String
        var distance: String
    }

    // Static data (doesn't change during activity)
    var title: String
}

