import WidgetKit
import SwiftUI
import Intents

struct ApodEntry: TimelineEntry {
    let date: Date
    let title: String
    let image: UIImage?
}

struct Provider: TimelineProvider {
    func placeholder(in context: Context) -> ApodEntry {
        ApodEntry(date: Date(), title: "Rigel Voyager", image: nil)
    }

    func getSnapshot(in context: Context, completion: @escaping (ApodEntry) -> ()) {
        let entry = ApodEntry(date: Date(), title: "Rigel Voyager", image: nil)
        completion(entry)
    }

    func getTimeline(in context: Context, completion: @escaping (Timeline<ApodEntry>) -> ()) {
        let entry = ApodEntry(date: Date(), title: "Rigel Voyager", image: nil)
        let timeline = Timeline(entries: [entry], policy: .atEnd)
        completion(timeline)
    }
}

struct ApodWidgetEntryView : View {
    var entry: Provider.Entry

    var body: some View {
        VStack {
            if let uiImage = entry.image {
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
            }
            Text(entry.title)
                .font(.caption)
        }
    }
}

@main
struct ApodWidget: Widget {
    let kind: String = "ApodWidget"

    var body: some WidgetConfiguration {
        StaticConfiguration(kind: kind, provider: Provider()) { entry in
            ApodWidgetEntryView(entry: entry)
        }
        .configurationDisplayName("Image of the Day")
        .description("Shows the latest image of the day.")
    }
}
