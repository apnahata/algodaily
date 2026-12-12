# AlgoDaily curriculum audit

443 unique LeetCode problems · 1,005 exercises · 20 primary topics · 70 subpatterns

410 strategy decisions, 443 problem-specific follow-ups, 94 Python completions and 58 retained scenario reviews. The new exercises use two choices and a shared explanation contrasting them. Retained reviews use three choices with individual explanations.

## Difficulty

| Level | Problems | Exercises |
|---|---:|---:|
| Easy | 110 | 255 |
| Medium | 267 | 598 |
| Hard | 66 | 152 |

New drills use the source problem’s difficulty as a starting point. Preserved drills retain their earlier levels. These are not empirical learner ratings.

## Curriculum overlap

| Public index | Listed references | Matched unique IDs | Unmatched unique slugs | Exercises |
|---|---:|---:|---:|---:|
| [NeetCode 250](https://raw.githubusercontent.com/siddhant1/neetcode-srs/main/data/neetcode250.json) | 250 | 243 | 7 | 583 |
| [NeetCode 150](https://raw.githubusercontent.com/neetcode-gh/leetcode/main/.problemSiteData.json) | 150 | 143 | 7 | 363 |
| [Blind 75](https://raw.githubusercontent.com/neetcode-gh/leetcode/main/.problemSiteData.json) | 75 | 69 | 6 | 180 |
| [Grind 169](https://raw.githubusercontent.com/chiaweione/leetcode-grind-169-solutions/main/README.md) | 169 | 157 | 12 | 380 |
| [LeetCode 75](https://raw.githubusercontent.com/romankurnovskii/leetcode-apps/main/data/book-sets.json) | 75 | 75 | 0 | 173 |
| [Top Interview 150](https://raw.githubusercontent.com/romankurnovskii/leetcode-apps/main/data/book-sets.json) | 150 | 150 | 0 | 366 |
| [Striver A2Z](https://takeuforward.org/strivers-a2z-dsa-course/strivers-a2z-dsa-course-sheet-2) | 289 | 253 | 21 | 595 |

Source totals overlap. Each LeetCode frontend ID is counted once in the bank. Source labels reflect public snapshots, including community mirrors. Grind uses the first 169 entries before the additional exercises section. Striver counts public LeetCode links, including repeated links, not the whole A2Z syllabus. The old implement-strstr link resolves to ID 28. Non-LeetCode entries and unmatched slugs are excluded. No supplemental set was needed for the listed primary topics.

[Source membership and excluded slugs](sources.json) · [Canonical reference table](catalog.tsv) · [Metadata source](https://github.com/neenza/leetcode-problems)

## Primary topic coverage

| Topic | Problems | Exercises |
|---|---:|---:|
| Arrays and hashing | 45 | 99 |
| Two pointers | 25 | 64 |
| Sliding windows | 19 | 44 |
| Prefix sums | 12 | 31 |
| Stacks | 25 | 55 |
| Binary search | 25 | 62 |
| Linked lists | 24 | 48 |
| Trees | 46 | 92 |
| Tries | 7 | 14 |
| Heaps | 18 | 38 |
| Backtracking | 18 | 41 |
| Graphs | 34 | 74 |
| Advanced graphs | 11 | 23 |
| Dynamic programming | 61 | 152 |
| Greedy | 18 | 47 |
| Intervals | 7 | 17 |
| Math | 15 | 35 |
| Bit manipulation | 15 | 33 |
| Sorting | 10 | 20 |
| Data structure design | 8 | 16 |

## Subpattern coverage

| Topic | Primary subpattern | Problems | Exercises |
|---|---|---:|---:|
| Advanced graphs | Bounded Bellman Ford | 1 | 2 |
| Advanced graphs | Bridges | 1 | 2 |
| Advanced graphs | Eulerian paths | 1 | 2 |
| Advanced graphs | Priority relaxation | 4 | 9 |
| Advanced graphs | Spanning trees | 2 | 4 |
| Advanced graphs | Transitive closure | 2 | 4 |
| Arrays and hashing | Frequency maps | 20 | 47 |
| Arrays and hashing | Index placement | 1 | 3 |
| Arrays and hashing | Majority cancellation | 2 | 5 |
| Arrays and hashing | Matrix operations | 6 | 12 |
| Arrays and hashing | Prefix function | 5 | 10 |
| Arrays and hashing | Sequential scan | 6 | 12 |
| Arrays and hashing | Simulation | 5 | 10 |
| Backtracking | Constrained enumeration | 18 | 41 |
| Binary search | Boundary search | 14 | 36 |
| Binary search | Divide and conquer | 2 | 4 |
| Binary search | Feasibility search | 5 | 12 |
| Binary search | Rank partition | 1 | 2 |
| Binary search | Rotated order | 3 | 8 |
| Bit manipulation | Bit operations | 10 | 21 |
| Bit manipulation | Parity cancellation | 5 | 12 |
| Data structure design | Mutable structures | 8 | 16 |
| Dynamic programming | Grid recurrence | 10 | 25 |
| Dynamic programming | Interval recurrence | 4 | 8 |
| Dynamic programming | Knapsack | 9 | 25 |
| Dynamic programming | Memoized paths | 1 | 2 |
| Dynamic programming | Optimal play | 3 | 6 |
| Dynamic programming | Palindrome intervals | 3 | 7 |
| Dynamic programming | Prefix alignment | 8 | 23 |
| Dynamic programming | Rolling recurrence | 11 | 30 |
| Dynamic programming | State machines | 5 | 10 |
| Dynamic programming | String segmentation | 4 | 9 |
| Dynamic programming | Subsequence endpoints | 3 | 7 |
| Graphs | Disjoint sets | 6 | 14 |
| Graphs | Flood fill | 7 | 14 |
| Graphs | Reachability | 4 | 8 |
| Graphs | Shortest unweighted paths | 11 | 23 |
| Graphs | Topological order | 5 | 13 |
| Graphs | Two-coloring | 1 | 2 |
| Greedy | Exchange and feasibility | 16 | 41 |
| Greedy | Reachable frontier | 2 | 6 |
| Heaps | Priority queues | 18 | 38 |
| Intervals | Interval scheduling | 7 | 17 |
| Linked lists | Cycle detection | 4 | 8 |
| Linked lists | Offset pointers | 7 | 14 |
| Linked lists | Pointer rewiring | 13 | 26 |
| Math | Coordinate geometry | 1 | 2 |
| Math | Exponentiation | 2 | 5 |
| Math | Integer arithmetic | 11 | 25 |
| Math | Prime sieve | 1 | 3 |
| Prefix sums | Event deltas | 1 | 2 |
| Prefix sums | Prefix aggregates | 11 | 29 |
| Sliding windows | Fixed window | 7 | 14 |
| Sliding windows | Monotone deque | 1 | 3 |
| Sliding windows | Variable window | 11 | 27 |
| Sorting | Bucket ranking | 3 | 6 |
| Sorting | Custom ordering | 3 | 6 |
| Sorting | Merge sort | 4 | 8 |
| Stacks | Expression and token parsing | 3 | 6 |
| Stacks | Monotonic stack | 11 | 26 |
| Stacks | Nested state | 11 | 23 |
| Trees | Depth-first traversal | 24 | 48 |
| Trees | Level order | 7 | 14 |
| Trees | Ordered tree | 13 | 26 |
| Trees | Traversal reconstruction | 2 | 4 |
| Tries | Prefix trees | 7 | 14 |
| Two pointers | Opposing ends | 13 | 34 |
| Two pointers | Read and write | 8 | 21 |
| Two pointers | Sorted anchor | 3 | 7 |
| Two pointers | Staircase search | 1 | 2 |

## Validation scope

The audit matched all IDs, titles, slugs, difficulties and source sets to the checked-in snapshots. Every URL follows the canonical problem path. There were no duplicate IDs, slugs, normalized full prompts, problem previews or follow-up question texts. Every exercise has distinct nonempty choices and an explanation. 52 follow-ups explicitly use asymptotic notation in the choices. Additional drills address cost through operation counts and storage trade-offs.

The separate Python test executes both completions for each implementation exercise against a discriminating example. It also tests binary-search probe bounds, amortized stack comparisons, zero-sum range counts, subset counts and triangular output growth on multiple sizes. The Swift suite checks the decoded bank, widget rotation and links, backup compatibility, review timing and sibling spacing. These checks do not prove arbitrary-input correctness, validate every conceptual judgment or certify that every external page is currently accessible. No live LeetCode session is required.
