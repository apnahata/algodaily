import Foundation

struct Record: Codable {
    var attempts = 0, hits = 0, stage = 0
    var due = Date.distantPast
}

struct ProgressLog: Codable {
    var records = [String: Record]()
    var days = [String: Int]()
    var recent = [String]()

    // Retired questions stay in backups and lifetime totals, never in the review queue.
    var activeRecords: [Record] { deck.compactMap { records[$0.id] } }

    func day(_ date: Date) -> String {
        let parts = Calendar.current.dateComponents([.year, .month, .day], from: date)
        return "\(parts.year!)-\(parts.month!)-\(parts.day!)"
    }

    func streak(_ now: Date) -> Int {
        let calendar = Calendar.current
        var cursor = calendar.startOfDay(for: now)
        if days[day(cursor)] == nil { cursor = calendar.date(byAdding: .day, value: -1, to: cursor)! }
        var count = 0
        while days[day(cursor)] != nil {
            count += 1
            cursor = calendar.date(byAdding: .day, value: -1, to: cursor)!
        }
        return count
    }

    func stats(_ topic: Int) -> (hits: Int, attempts: Int) {
        let rows = deck.filter { $0.topic == topic }.compactMap { records[$0.id] }
        return (rows.map(\.hits).reduce(0,+), rows.map(\.attempts).reduce(0,+))
    }

    func accuracy(_ topic: Int) -> Double {
        let s = stats(topic)
        return s.attempts == 0 ? 0.5 : Double(s.hits) / Double(s.attempts)
    }

    mutating func answer(_ card: Card, correct: Bool, now: Date = .now) {
        var r = records[card.id] ?? Record()
        r.attempts += 1
        if correct { r.hits += 1 }
        // Extra practice cannot fast-forward a scheduled review.
        if !correct || now >= r.due {
            r.stage = correct ? min(6, r.stage + 1) : 0
            r.due = now.addingTimeInterval([600, 86400, 259200, 604800, 1209600, 2592000, 5184000][r.stage])
        }
        records[card.id] = r
        days[day(now), default: 0] += 1
        recent = Array(([card.id] + recent).prefix(10))
    }

    func next(topic: Int? = nil, excluding: String? = nil, now: Date = .now) -> Card {
        let candidates = deck.filter { (topic == nil || $0.topic == topic) && $0.id != excluding }
        let last = excluding ?? recent.first
        let previousProblem = last.flatMap { byID[$0]?.problem.id }
        let blocked = Set(recent.compactMap { byID[$0]?.problem.id })
        let other = candidates.filter { $0.problem.id != previousProblem }
        let spaced = other.filter { !blocked.contains($0.problem.id) }
        let pool = spaced.isEmpty ? (other.isEmpty ? candidates : other) : spaced
        let due = pool.filter { (records[$0.id]?.due ?? .distantFuture) <= now }
        if let oldest = due.min(by: { records[$0.id]!.due < records[$1.id]!.due }) { return oldest }
        let fresh = pool.filter { !recent.contains($0.id) }
        let summaries = topics.indices.map { stats($0) }
        func score(_ card: Card) -> Double {
            let s = summaries[card.topic]
            let rate = s.attempts == 0 ? 0.5 : Double(s.hits) / Double(s.attempts)
            let level = s.attempts == 0 || rate < 0.5 ? 1 : (s.hits >= 2 && rate >= 0.75 ? 3 : 2)
            return (records[card.id] == nil ? 4 : 0) - Double(abs(level - card.level)) - rate
        }
        return (fresh.isEmpty ? pool : fresh).shuffled().max { score($0) < score($1) }!
    }
}
