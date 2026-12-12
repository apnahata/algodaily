import SwiftUI
import WidgetKit

struct Entry: TimelineEntry {
    let date: Date
    var card: Card { scheduledCard(date) }
}

struct Rotation: TimelineProvider {
    func placeholder(in context: Context) -> Entry { Entry(date: .now) }
    func getSnapshot(in context: Context, completion: @escaping (Entry) -> Void) {
        completion(Entry(date: .now))
    }
    func getTimeline(in context: Context, completion: @escaping (Timeline<Entry>) -> Void) {
        let start = floor(Date.now.timeIntervalSince1970 / 1800) * 1800
        let entries = (0..<48).map { Entry(date: Date(timeIntervalSince1970: start + Double($0 * 1800))) }
        completion(Timeline(entries: entries, policy: .atEnd))
    }
}

struct Prompt: View {
    @Environment(\.widgetFamily) var family
    let card: Card
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            if family != .accessoryRectangular {
                Label(card.kind.uppercased(), systemImage: "bolt.fill")
                    .font(.caption2.bold()).foregroundStyle(.mint)
                Spacer(minLength: 2)
            }
            Text(card.preview).font(family == .systemMedium ? .title3.bold() : .subheadline.bold())
                .minimumScaleFactor(0.73).lineLimit(family == .accessoryRectangular ? 3 : 5)
            if family != .accessoryRectangular {
                Spacer(minLength: 2)
                Text("Tap to answer →").font(.caption)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .foregroundStyle(family == .accessoryRectangular ? Color.primary : .white)
        .containerBackground(for: .widget) { Color(red: 0.05, green: 0.15, blue: 0.19) }
        .widgetURL(card.url)
    }
}

@main
struct DailyPrompt: Widget {
    var body: some WidgetConfiguration {
        StaticConfiguration(kind: "DailyPrompt", provider: Rotation()) { Prompt(card: $0.card) }
            .configurationDisplayName("Quick question")
            .description("Think it through, then tap to answer.")
            .supportedFamilies([.systemSmall, .systemMedium, .accessoryRectangular])
    }
}
