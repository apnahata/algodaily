import SwiftUI
import UserNotifications
import UniformTypeIdentifiers

private let ink = Color(red: 0.05, green: 0.15, blue: 0.19)
private let accent = Color(red: 0.04, green: 0.52, blue: 0.43)

@main
struct AlgoDaily: App {
    var body: some Scene { WindowGroup { Home() } }
}

struct Backup: FileDocument {
    static var readableContentTypes: [UTType] { [.json] }
    var data: Data
    init(data: Data) { self.data = data }
    init(configuration: ReadConfiguration) throws {
        data = configuration.file.regularFileContents ?? Data()
    }
    func fileWrapper(configuration: WriteConfiguration) throws -> FileWrapper {
        FileWrapper(regularFileWithContents: data)
    }
}

struct Reference: View {
    let guide: Guide
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text(guide.idea)
            Text(guide.cost).font(.footnote.bold()).foregroundStyle(accent)
            ScrollView(.horizontal) {
                Text(guide.python).font(.system(.footnote, design: .monospaced))
                    .textSelection(.enabled).padding().foregroundStyle(.white)
            }.background(ink, in: RoundedRectangle(cornerRadius: 16))
            Link(destination: guide.link) {
                Label("Related LeetCode problem", systemImage: "arrow.up.right.square")
            }
        }
    }
}

struct Home: View {
    @AppStorage("progress.v1") var data = Data()
    @AppStorage("reminder") var reminder = false
    @State private var tab = 0
    @State private var card = deck[0]
    @State private var order = deck[0].answers.indices.shuffled()
    @State private var selected: Int?
    @State private var topic: Int?
    @State private var started = false
    @State private var exporting = false
    @State private var importing = false
    @State private var pending: Data?
    @State private var error = ""
    @Environment(\.scenePhase) var phase
    @State private var now = Date.now
    var log: ProgressLog { (try? JSONDecoder().decode(ProgressLog.self, from: data)) ?? ProgressLog() }

    func show(_ newCard: Card, focus: Int? = nil) {
        started = true
        card = newCard
        topic = focus
        order = newCard.answers.indices.shuffled()
        selected = nil
        tab = 0
    }

    func answer(_ index: Int) {
        guard selected == nil else { return }
        do {
            var updated = data.isEmpty ? ProgressLog() : try JSONDecoder().decode(ProgressLog.self, from: data)
            now = .now
            updated.answer(card, correct: index == 0, now: now)
            data = try JSONEncoder().encode(updated)
            selected = index
        } catch { self.error = "Couldn’t save. Export a backup before restoring progress." }
    }

    var body: some View {
        TabView(selection: $tab) {
            NavigationStack { practice }.tabItem { Label("Practice", systemImage: "bolt.fill") }.tag(0)
            NavigationStack { progress }.tabItem { Label("Progress", systemImage: "chart.bar.fill") }.tag(1)
            NavigationStack {
                List(guides.indices, id: \.self) { i in
                    DisclosureGroup(guides[i].name) { Reference(guide: guides[i]).padding(.vertical) }
                }.navigationTitle("Cheat sheets")
            }.tabItem { Label("Library", systemImage: "books.vertical.fill") }.tag(2)
        }
        .tint(accent)
        .onAppear { if !started { show(log.next()) } }
        .onChange(of: phase) { if phase == .active { now = .now } }
        .onOpenURL { if let linked = linkedCard($0) { show(linked) } }
        .alert("AlgoDaily", isPresented: Binding(get: { !error.isEmpty }, set: { _ in error = "" })) {
            Button("OK") {}
        } message: { Text(error) }
    }

    var practice: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                HStack {
                    Label("\(log.streak(now))-day streak", systemImage: "flame.fill")
                    Spacer()
                    Text("\(log.days[log.day(now), default: 0]) today")
                }.font(.subheadline.bold()).foregroundStyle(.secondary)
                VStack(alignment: .leading, spacing: 18) {
                    Text("\(card.kind.uppercased())   /   \(["EASY", "MEDIUM", "HARD"][card.level - 1])").tracking(1)
                        .font(.caption.bold()).foregroundStyle(.mint)
                    let parts = card.prompt.components(separatedBy: "\n\ndef solve(")
                    Text(parts[0])
                        .font(.system(.body, design: .rounded, weight: .medium))
                        .lineSpacing(3).fixedSize(horizontal: false, vertical: true)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    if parts.count == 2 {
                        ScrollView(.horizontal) {
                            Text("def solve(" + parts[1]).font(.system(.footnote, design: .monospaced))
                        }
                    }
                }.padding(22).foregroundStyle(.white).background(ink, in: RoundedRectangle(cornerRadius: 24))
                ForEach(order, id: \.self) { i in
                    let reveal = selected != nil
                    let color = reveal && i == 0 ? accent : selected == i ? Color.red : Color.secondary
                    Button { answer(i) } label: {
                        HStack {
                            Text(card.answers[i])
                                .font(card.kind == "Implementation" ? .system(.body, design: .monospaced) : .headline)
                                .multilineTextAlignment(.leading)
                            Spacer()
                            Image(systemName: reveal && i == 0 ? "checkmark.circle.fill" : selected == i ? "xmark.circle.fill" : "circle")
                                .foregroundStyle(color)
                        }.padding().background(color.opacity(0.09), in: RoundedRectangle(cornerRadius: 16))
                    }.buttonStyle(.plain).disabled(reveal)
                }
                if let selected {
                    Text(selected == 0 ? "Correct" : "Review in 10 minutes").font(.headline)
                    Text(card.reasons[0])
                    ForEach(Array(card.reasons.indices.dropFirst()), id: \.self) { i in
                        Text("**\(card.answers[i])** — \(card.reasons[i])").font(.subheadline).foregroundStyle(.secondary)
                    }
                    Divider()
                    let problem = card.problem
                    Text(problem.summary).font(.subheadline).foregroundStyle(.secondary)
                    Link("#\(problem.id) · \(problem.title) ↗", destination: problem.url).font(.headline)
                    Text("\(problem.topic) · \(problem.subpattern)").font(.subheadline)
                    if card.id.hasSuffix("-detail") {
                        Text(problem.decision).font(.headline)
                        Text(problem.why).font(.subheadline)
                    }
                    Text(problem.sources.joined(separator: " · ")).font(.caption).foregroundStyle(.secondary)
                    if let code = problem.code {
                        ScrollView(.horizontal) {
                            Text(code).font(.system(.footnote, design: .monospaced))
                                .textSelection(.enabled).padding().foregroundStyle(.white)
                        }.background(ink, in: RoundedRectangle(cornerRadius: 16))
                    } else if let guide = guides.first(where: { $0.slug == problem.slug }) {
                        Reference(guide: guide)
                    }
                }
            }.padding(20)
        }.id(card.id)
        .navigationTitle("AlgoDaily").navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Menu(topic.map { topics[$0] } ?? "Mixed") {
                    Button("Mixed") { show(log.next(excluding: card.id)) }
                    ForEach(topics.indices, id: \.self) { i in
                        Button(topics[i]) { show(log.next(topic: i, excluding: card.id), focus: i) }
                    }
                }
            }
        }
        .safeAreaInset(edge: .bottom) {
            if selected != nil {
                Button { show(log.next(topic: topic, excluding: card.id), focus: topic) } label: {
                    Text("Next question →").font(.headline).frame(maxWidth: .infinity).padding(8)
                }.buttonStyle(.borderedProminent).padding().background(.regularMaterial)
            }
        }
    }

    var progress: some View {
        let history = log
        return List {
            Section {
                LabeledContent("Current streak", value: "\(history.streak(now)) days")
                LabeledContent("Questions seen", value: "\(history.activeRecords.count) / \(deck.count)")
                LabeledContent("Total answers", value: "\(history.days.values.reduce(0,+))")
                LabeledContent("Due now", value: "\(history.activeRecords.filter { $0.due <= now }.count)")
            }
            Section("Lowest accuracy first · tap to practice") {
                ForEach(topics.indices.sorted { history.accuracy($0) < history.accuracy($1) }, id: \.self) { i in
                    let s = history.stats(i)
                    Button { show(history.next(topic: i), focus: i) } label: {
                        LabeledContent(topics[i], value: s.attempts == 0 ? "New" : "\(s.hits)/\(s.attempts) correct")
                    }
                }
            }
            Section {
                Toggle("Daily reminder at 9 AM", isOn: Binding(get: { reminder }, set: schedule))
                Button("Export progress") { exporting = true }.disabled(data.isEmpty)
                Button("Restore from backup") { importing = true }
            }
        }.navigationTitle("Progress")
        .onAppear { now = .now }
        .fileExporter(isPresented: $exporting, document: Backup(data: data),
                      contentType: .json, defaultFilename: "AlgoDaily") {
            if case .failure(let failure) = $0 { error = failure.localizedDescription }
        }
        .fileImporter(isPresented: $importing, allowedContentTypes: [.json]) { result in
            do {
                let url = try result.get()
                let access = url.startAccessingSecurityScopedResource()
                defer { if access { url.stopAccessingSecurityScopedResource() } }
                let bytes = try Data(contentsOf: url)
                let saved = try JSONDecoder().decode(ProgressLog.self, from: bytes)
                guard saved.records.values.allSatisfy({ (0...6).contains($0.stage) }) else { throw CocoaError(.fileReadCorruptFile) }
                pending = bytes
            } catch { self.error = "Couldn’t read this backup." }
        }
        .alert("Replace current progress?", isPresented: Binding(get: { pending != nil }, set: { if !$0 { pending = nil } })) {
            Button("Restore", role: .destructive) { if let pending { data = pending } }
            Button("Cancel", role: .cancel) {}
        }
    }

    func schedule(_ enabled: Bool) {
        let center = UNUserNotificationCenter.current()
        if !enabled {
            center.removePendingNotificationRequests(withIdentifiers: ["daily"])
            reminder = false
            return
        }
        Task { @MainActor in
            do {
                guard try await center.requestAuthorization(options: [.alert, .sound]) else {
                    error = "Enable notifications in Settings to receive reminders."
                    return
                }
                let content = UNMutableNotificationContent()
                content.title = "AlgoDaily"
                content.body = "Ready for a quick coding question?"
                let trigger = UNCalendarNotificationTrigger(dateMatching: DateComponents(hour: 9, minute: 0), repeats: true)
                try await center.add(UNNotificationRequest(identifier: "daily", content: content, trigger: trigger))
                reminder = true
            } catch { self.error = error.localizedDescription }
        }
    }
}
