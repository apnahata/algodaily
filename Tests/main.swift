import Foundation

let now = Date()
assert(Set(deck.map(\.id)).count == deck.count)
assert(Set((0..<deck.count).map { scheduledCard(now.addingTimeInterval(Double($0 * 1800))).id }).count == deck.count)
for card in deck {
    assert(card.preview.count <= 48 && card.prompt.count > card.preview.count, card.id)
    assert(!["Trace", "Python"].contains(card.kind))
    assert((card.answers + card.reasons).allSatisfy { !$0.isEmpty })
    assert((1...3).contains(card.level))
    assert(linkedCard(card.url)?.id == card.id)
    assert((2...3).contains(card.answers.count) && Set(card.answers).count == card.answers.count)
    assert(card.problem.url.host == "leetcode.com")
}
assert(Set(problems.map(\.id)).count == problems.count)
for topic in topics.indices {
    assert(!deck.filter { $0.topic == topic }.isEmpty)
}

// Simulate a complete original deck, including reviews for retired skills.
var original = ProgressLog()
let originalTopics = ["two-sum", "longest-substring-without-repeating-characters",
                      "search-insert-position", "daily-temperatures", "rotting-oranges",
                      "house-robber", "subarray-sum-equals-k", "kth-largest-element-in-an-array"]
for slug in originalTopics {
    for suffix in ["code", "1", "2", "3"] {
        let id = "\(slug)-\(suffix)"
        let retired = suffix == "code" || (suffix == "1" && !["two-sum", "rotting-oranges"].contains(slug))
        assert(deck.contains { $0.id == id } == !retired)
        original.records[id] = Record(attempts: 1, hits: 1, stage: 1, due: retired ? .distantPast : .distantFuture)
    }
}
original.days[original.day(now)] = 32
let restored = try JSONDecoder().decode(ProgressLog.self, from: JSONEncoder().encode(original))
assert(restored.records.count == 32 && restored.activeRecords.count == 18)
assert(restored.activeRecords.allSatisfy { $0.stage == 1 && $0.due > now })
assert(restored.days[restored.day(now)] == 32 && restored.streak(now) == 1)
assert(restored.records[restored.next().id] == nil)
var log = ProgressLog()
let first = log.next()
assert(first.level == 1)
log.answer(first, correct: false, now: now)
assert(log.next(now: now).id != first.id)
let later = now.addingTimeInterval(600)
assert(log.next(now: later).problem.id != first.problem.id)
var practice = log
for _ in 0..<10 {
    let next = practice.next(now: later)
    assert(!practice.recent.contains { byID[$0]?.problem.id == next.problem.id })
    practice.answer(next, correct: true, now: later)
}
assert(practice.next(now: later).id == first.id)
log.answer(first, correct: true, now: later)
log.answer(first, correct: true, now: later.addingTimeInterval(1))
assert(log.records[first.id]?.stage == 1)
let tomorrow = Calendar.current.date(byAdding: .day, value: 1, to: later)!
log.answer(first, correct: true, now: tomorrow)
let saved = try JSONEncoder().encode(log)
let copy = try JSONDecoder().decode(ProgressLog.self, from: saved)
assert(copy.streak(tomorrow) >= 2)
assert(copy.stats(first.topic).hits == 3)
for i in topics.indices { assert(copy.next(topic: i).topic == i) }
print("Passed learning, backup, widget rotation and routing checks for \(deck.count) cards.")
