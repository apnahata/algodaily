import Foundation

struct Guide {
    let name, slug, idea, cost, python: String
    var link: URL { URL(string: "https://leetcode.com/problems/\(slug)/")! }
}

let guides = [
    Guide(name: "Pairs", slug: "two-sum", idea: "Keep earlier values in a set. Look for the missing partner before adding the current value.", cost: "O(n) expected time · O(n) space", python: "seen = set()\nfor x in nums:\n    if target - x in seen:\n        return True\n    seen.add(x)\nreturn False"),
    Guide(name: "Window", slug: "longest-substring-without-repeating-characters", idea: "Keep a window with no duplicates. A repeat inside it pushes the left edge past its last occurrence.", cost: "O(n) time · O(distinct symbols) space", python: "last = {}\nleft = best = 0\nfor i, c in enumerate(s):\n    left = max(left, last.get(c, -1) + 1)\n    best = max(best, i - left + 1)\n    last[c] = i\nreturn best"),
    Guide(name: "Bounds", slug: "search-insert-position", idea: "Search a sorted array for the first value at least x. Keep the right endpoint exclusive.", cost: "O(log n) time · O(1) space", python: "lo, hi = 0, len(a)\nwhile lo < hi:\n    mid = (lo + hi) // 2\n    if a[mid] < x:\n        lo = mid + 1\n    else:\n        hi = mid\nreturn lo"),
    Guide(name: "Stack", slug: "daily-temperatures", idea: "Keep unresolved indices. A higher value resolves every smaller value on top.", cost: "O(n) time · O(n) space", python: "out = [0] * len(a)\nstack = []\nfor i, x in enumerate(a):\n    while stack and a[stack[-1]] < x:\n        j = stack.pop()\n        out[j] = i - j\n    stack.append(i)\nreturn out"),
    Guide(name: "Routes", slug: "rotting-oranges", idea: "Seed a queue with all sources at distance zero. Mark cells on enqueue so the first arrival wins.", cost: "O(rows × cols) time and space", python: "from collections import deque\n# neighbors yields passable adjacent cells\ndist = {p: 0 for p in sources}\nq = deque(dist)\nwhile q:\n    p = q.popleft()\n    for v in neighbors(p):\n        if v not in dist:\n            dist[v] = dist[p] + 1\n            q.append(v)\nreturn dist"),
    Guide(name: "Plans", slug: "house-robber", idea: "For each nonadjacent reward, compare skipping it with taking it plus the best two steps back.", cost: "O(n) time · O(1) space", python: "older = best = 0\nfor x in rewards:\n    older, best = best, max(best, older + x)\nreturn best"),
    Guide(name: "Balance", slug: "subarray-sum-equals-k", idea: "Count earlier prefix totals equal to current total minus k. Seed zero for ranges starting at index zero.", cost: "O(n) expected time · O(n) space", python: "freq = {0: 1}\ntotal = count = 0\nfor x in nums:\n    total += x\n    count += freq.get(total - k, 0)\n    freq[total] = freq.get(total, 0) + 1\nreturn count"),
    Guide(name: "Ranking", slug: "kth-largest-element-in-an-array", idea: "Keep the largest k values in a min-heap. Its smallest survivor is the threshold.", cost: "O(n log(k+1)) time · O(k) space", python: "import heapq\nheap = []\nfor x in nums:\n    heapq.heappush(heap, x)\n    if len(heap) > k:\n        heapq.heappop(heap)\nreturn heap[0]"),
    Guide(name: "Two pointers", slug: "container-with-most-water", idea: "For nonnegative heights, a pair holds its width times its shorter height. After scoring the endpoints, discard the shorter endpoint because every narrower pair using it is bounded by that score.", cost: "O(n) time · O(1) space", python: "l, r = 0, len(h) - 1\nbest = 0\nwhile l < r:\n    best = max(best, (r-l)*min(h[l], h[r]))\n    if h[l] <= h[r]:\n        l += 1\n    else:\n        r -= 1\nreturn best"),
    Guide(name: "Intervals", slug: "non-overlapping-intervals", idea: "To keep the most unweighted, nonoverlapping jobs, finish the first job as early as possible. Any optimal first job can be exchanged for that choice.", cost: "O(n log n) time · O(n) sorting space", python: "end = float('-inf')\nkept = 0\nfor a, b in sorted(jobs, key=lambda p: p[1]):\n    if a >= end:\n        kept += 1\n        end = b\nreturn len(jobs) - kept"),
    Guide(name: "Linked lists", slug: "linked-list-cycle-ii", idea: "Advance one pointer twice as fast. If they meet, the slow pointer traveled a multiple of the cycle length. Restart one pointer at the head and advance both one step to find the entry.", cost: "O(n) time · O(1) space", python: "slow = fast = head\nwhile fast and fast.next:\n    slow = slow.next\n    fast = fast.next.next\n    if slow is fast:\n        slow = head\n        while slow is not fast:\n            slow, fast = slow.next, fast.next\n        return slow\nreturn None"),
    Guide(name: "Binary trees", slug: "binary-tree-maximum-path-sum", idea: "For a nonempty tree, score a path through each node using both profitable branches. Return only one arm to the parent so the path cannot fork.", cost: "O(n) time · O(height) call stack", python: "def solve(root):\n    best = float('-inf')\n    def arm(node):\n        nonlocal best\n        if not node: return 0\n        a = max(0, arm(node.left))\n        b = max(0, arm(node.right))\n        best = max(best, node.val + a + b)\n        return node.val + max(a, b)\n    arm(root)\n    return best"),
    Guide(name: "Backtracking", slug: "combination-sum-ii", idea: "Sort positive values. Try each position once per path. Skip equal siblings at one depth, while allowing the same value again deeper in a path.", cost: "Exponential worst case · O(n) working space excluding output", python: "a = sorted(values)\nout = []\ndef visit(start, left, path):\n    if left == 0:\n        out.append(path.copy())\n        return\n    for i in range(start, len(a)):\n        if a[i] > left: break\n        if i > start and a[i] == a[i-1]: continue\n        path.append(a[i])\n        visit(i+1, left-a[i], path)\n        path.pop()\nvisit(0, target, [])\nreturn out"),
    Guide(name: "Dependencies", slug: "course-schedule", idea: "For each prerequisite edge u → v count one blocker for v. Removing a ready task releases its outgoing edges. If no task is ready and work remains, a cycle blocks completion.", cost: "O(V + E) time and space for V tasks and E edges", python: "from collections import deque\nadj = [[] for _ in range(n)]\ndegree = [0] * n\nfor v, u in prerequisites:\n    adj[u].append(v)\n    degree[v] += 1\nq = deque(i for i in range(n) if not degree[i])\ndone = 0\nwhile q:\n    u = q.popleft()\n    done += 1\n    for v in adj[u]:\n        degree[v] -= 1\n        if not degree[v]: q.append(v)\nreturn done == n"),
    Guide(name: "Union-find", slug: "redundant-connection", idea: "For undirected edges, a shared root means there is already a path. Link smaller components under larger ones and shorten parent chains during lookups.", cost: "Near-linear total time · O(n) space for n labels", python: "parent = list(range(n+1))\nsize = [1] * (n+1)\ndef root(x):\n    while parent[x] != x:\n        parent[x] = parent[parent[x]]\n        x = parent[x]\n    return x\nfor u, v in edges:\n    a, b = root(u), root(v)\n    if a == b: return [u, v]\n    if size[a] < size[b]: a, b = b, a\n    parent[b] = a\n    size[a] += size[b]"),
    Guide(name: "Capacity DP", slug: "partition-equal-subset-sum", idea: "For positive integers, equal partition requires a subset totaling half the sum. Descending updates ensure each item is used at most once.", cost: "O(nT) time · O(T) space for target T", python: "total = sum(nums)\nif total % 2: return False\nt = total // 2\ncan = [True] + [False] * t\nfor x in nums:\n    for j in range(t, x-1, -1):\n        can[j] = can[j] or can[j-x]\nreturn can[t]"),
    Guide(name: "Tries", slug: "implement-trie-prefix-tree", idea: "Follow one edge per symbol. Reaching a node proves a prefix exists. A terminal marker distinguishes complete stored words. Here None is reserved for that marker.", cost: "O(L) expected time per L-letter word · space proportional to stored prefixes", python: "root = {}\ndef insert(word):\n    node = root\n    for c in word:\n        node = node.setdefault(c, {})\n    node[None] = True\ndef contains(word):\n    node = root\n    for c in word:\n        if c not in node: return False\n        node = node[c]\n    return None in node"),
    Guide(name: "Bit masks", slug: "single-number-iii", idea: "With two unique integers and all others paired, XOR cancels duplicates. Split on one bit where the two survivors differ, then XOR each group.", cost: "O(n) time · O(1) words for fixed-width integers", python: "diff = 0\nfor x in nums: diff ^= x\nbit = diff & -diff\na = 0\nfor x in nums:\n    if x & bit: a ^= x\nreturn [a, diff ^ a]"),
    Guide(name: "Sequence DP", slug: "longest-common-subsequence", idea: "Compare two prefixes. Matching final symbols can extend an optimal diagonal solution. Otherwise at least one final symbol must be skipped.", cost: "O(mn) time · O(n) space for strings of lengths m and n", python: "prev = [0] * (len(b)+1)\nfor x in a:\n    row = [0]\n    for j, y in enumerate(b, 1):\n        row.append(prev[j-1]+1 if x == y else max(prev[j], row[-1]))\n    prev = row\nreturn prev[-1]")
]

struct Review: Decodable {
    let id, kind, preview, prompt: String
    let level: Int
    let answers, reasons: [String]
}

struct Drill: Decodable {
    let question, correct, incorrect, reason: String
}

struct Problem: Decodable {
    let id: Int
    let title, difficulty, topic, subpattern, slug, summary: String
    let url: URL
    let sources: [String]
    let decision, trap, why, preview: String
    let practiceDecision: Bool
    let reviews: [Review]?
    let follow: Drill
    let code: String?
    let implementation: Drill?
    var level: Int { difficulty == "Easy" ? 1 : difficulty == "Medium" ? 2 : 3 }
}

struct Card {
    let problem: Problem
    let topic: Int
    let id, kind, preview, prompt: String
    let level: Int
    let answers, reasons: [String]
    var url: URL { URL(string: "algodaily://question/\(id)")! }
}

private let bankURL: URL = {
    #if os(iOS)
    return Bundle.main.resourceURL!.appendingPathComponent("Bank")
    #else
    return URL(fileURLWithPath: FileManager.default.currentDirectoryPath).appendingPathComponent("Bank")
    #endif
}()

private func readBank<T: Decodable>(_ name: String) -> T {
    do {
        let data = try Data(contentsOf: bankURL.appendingPathComponent(name))
        return try JSONDecoder().decode(T.self, from: data)
    } catch { fatalError("Invalid bundled curriculum \(name): \(error)") }
}

let topics: [String] = readBank("topics.json")
let problems: [Problem] = topics.flatMap { topic -> [Problem] in
    readBank(topic.lowercased().replacingOccurrences(of: " ", with: "-") + ".json")
}

let deck: [Card] = problems.flatMap { problem -> [Card] in
    let topic = topics.firstIndex(of: problem.topic)!
    var cards = (problem.reviews ?? []).map {
        Card(problem: problem, topic: topic, id: $0.id, kind: $0.kind, preview: $0.preview,
             prompt: $0.prompt, level: $0.level, answers: $0.answers, reasons: $0.reasons)
    }
    func append(_ key: String, _ kind: String, _ drill: Drill) {
        cards.append(Card(problem: problem, topic: topic, id: "lc-\(problem.id)-\(key)",
                          kind: kind, preview: problem.preview,
                          prompt: problem.summary + "\n\n" + drill.question,
                          level: problem.level, answers: [drill.correct, drill.incorrect],
                          reasons: [drill.reason]))
    }
    if problem.practiceDecision {
        append("decision", "Strategy", Drill(question: "Which approach meets the requirements?",
               correct: problem.decision, incorrect: problem.trap, reason: problem.why))
    }
    append("detail", "Reasoning", problem.follow)
    if let drill = problem.implementation { append("build", "Implementation", drill) }
    return cards
}

let byID = Dictionary(uniqueKeysWithValues: deck.map { ($0.id, $0) })

func linkedCard(_ url: URL) -> Card? {
    guard url.scheme == "algodaily", url.host == "question" else { return nil }
    return byID[url.lastPathComponent]
}

// Deal one exercise per problem per round. Interleave topic queues in each round.
private let rotation: [Card] = {
    let groups = Dictionary(grouping: deck, by: { $0.problem.id })
    let queues = topics.map { name in
        problems.filter { $0.topic == name }.compactMap { groups[$0.id] }
    }
    var result = [Card]()
    for round in 0..<(groups.values.map(\.count).max() ?? 0) {
        for i in 0..<(queues.map(\.count).max() ?? 0) {
            for queue in queues where i < queue.count && round < queue[i].count {
                result.append(queue[i][round])
            }
        }
    }
    return result
}()

func scheduledCard(_ date: Date) -> Card {
    let slot = Int(date.timeIntervalSince1970 / 1800)
    return rotation[(slot % rotation.count + rotation.count) % rotation.count]
}
