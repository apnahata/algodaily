"""Validate the local snapshots and print a reproducible Markdown coverage report."""
from collections import Counter, defaultdict
from pathlib import Path
import json
import re

root = Path(__file__).resolve().parents[1]
bank = root / "Bank"
sources = json.loads((root / "Curriculum/sources.json").read_text())
catalog = {}
for line in (root / "Curriculum/catalog.tsv").read_text().splitlines():
    number, slug, title, difficulty = line.split("\t")
    assert int(number) not in catalog
    catalog[int(number)] = (slug, title, difficulty)

topics = json.loads((bank / 'topics.json').read_text())
assert len(topics) == len(set(topics))
problems = {}
exercises = {}
prompts = set()
previews = set()
details = set()
subpatterns = defaultdict(list)
categories = defaultdict(list)
exercise_difficulty = Counter()
types = Counter()
complexity = []
levels = ['Easy', 'Medium', 'Hard']

def record(p, key, kind, level, prompt, choices, reasons):
    normalized = " ".join(prompt.lower().split())
    assert normalized not in prompts and key not in exercises, key
    assert len(choices) == len({x.strip().lower() for x in choices}) >= 2, key
    assert reasons and all(s.strip() for s in choices + reasons), key
    assert not re.search(r'\b(?:TODO|FIXME)\b', prompt)
    assert p["url"] not in prompt
    prompts.add(normalized)
    exercises[key] = p["id"]
    types[kind] += 1
    exercise_difficulty[level] += 1

for topic in topics:
    path = bank / (topic.lower().replace(" ", "-") + ".json")
    for p in json.loads(path.read_text()):
        i = p['id']
        assert i not in problems and i in catalog, i
        assert catalog[i] == (p["slug"], p["title"], p["difficulty"]), i
        assert p['url'] == f"https://leetcode.com/problems/{p['slug']}/", i
        assert p['difficulty'] in levels and p['topic'] == topic
        assert p['preview'] not in previews and 0 < len(p['preview']) <= 48, i
        previews.add(p['preview'])
        assert p['sources'] and sorted(p['sources']) == sorted(k for k,v in sources.items() if i in v['ids']), i
        assert all(p[k].strip() for k in ["summary","decision","trap","why","subpattern"])
        problems[i] = p
        subpatterns[topic,p["subpattern"]].append(i)
        categories[topic].append(i)
        for r in p.get('reviews', []):
            record(p, r['id'], 'Preserved reviews', levels[r['level']-1], r['prompt'], r['answers'], r['reasons'])
        if p['practiceDecision']:
            record(p, f'lc-{i}-decision', 'Strategy', p['difficulty'], p['summary'], [p['decision'],p['trap']], [p['why']])
        for field, suffix in [('follow','detail'), ('implementation','build')]:
            if field not in p: continue
            d = p[field]
            if field == 'follow':
                assert d['question'] not in details, i
                details.add(d['question'])
                if re.search(r'[ΘΩ]\(|\bO\(', d['correct'] + d['incorrect']):
                    complexity.append(i)
            record(p, f'lc-{i}-{suffix}', field.title(), p['difficulty'], p['summary']+' '+d['question'],
                   [d['correct'],d['incorrect']], [d['reason']])
assert set(problems) == set(catalog) == set().union(*(s['ids'] for s in sources.values()))
assert len({p['slug'] for p in problems.values()}) == len(problems)
assert types["Preserved reviews"] == 58
counts = Counter(exercises.values())
assert set(counts) == set(problems)
def tally(ids):
    return sum(counts[i] for i in ids)

print("# AlgoDaily curriculum audit\n")
print(f"{len(problems)} unique LeetCode problems · {len(exercises):,} exercises · {len(topics)} primary topics · {len(subpatterns)} subpatterns\n")
print(f"{types['Strategy']} strategy decisions, {types['Follow']} problem-specific follow-ups, {types['Implementation']} Python completions and {types['Preserved reviews']} retained scenario reviews. The new exercises use two choices and a shared explanation contrasting them. Retained reviews use three choices with individual explanations.\n")
print("## Difficulty\n\n| Level | Problems | Exercises |\n|---|---:|---:|")
for level in levels:
    print(f"| {level} | {sum(p['difficulty']==level for p in problems.values())} | {exercise_difficulty[level]} |")
print("\nNew drills use the source problem’s difficulty as a starting point. Preserved drills retain their earlier levels. These are not empirical learner ratings.\n")
print("## Curriculum overlap\n\n| Public index | Listed references | Matched unique IDs | Unmatched unique slugs | Exercises |\n|---|---:|---:|---:|---:|")
for k,v in sources.items():
    print(f"| [{k}]({v['url']}) | {v['entries']} | {len(v['ids'])} | {len(v['unmatched'])} | {tally(v['ids'])} |")
print("""
Source totals overlap. Each LeetCode frontend ID is counted once in the bank. Source labels reflect public snapshots, including community mirrors. Grind uses the first 169 entries before the additional exercises section. Striver counts public LeetCode links, including repeated links, not the whole A2Z syllabus. The old implement-strstr link resolves to ID 28. Non-LeetCode entries and unmatched slugs are excluded. No supplemental set was needed for the listed primary topics.

[Source membership and excluded slugs](sources.json) · [Canonical reference table](catalog.tsv) · [Metadata source](https://github.com/neenza/leetcode-problems)

## Primary topic coverage

| Topic | Problems | Exercises |
|---|---:|---:|""")
for t,ids in categories.items():
    print(f"| {t} | {len(ids)} | {tally(ids)} |")
print("\n## Subpattern coverage\n\n| Topic | Primary subpattern | Problems | Exercises |\n|---|---|---:|---:|")
for (t,s),ids in sorted(subpatterns.items()):
    print(f"| {t} | {s} | {len(ids)} | {tally(ids)} |")
print(f"""
## Validation scope

The audit matched all IDs, titles, slugs, difficulties and source sets to the checked-in snapshots. Every URL follows the canonical problem path. There were no duplicate IDs, slugs, normalized full prompts, problem previews or follow-up question texts. Every exercise has distinct nonempty choices and an explanation. {len(complexity)} follow-ups explicitly use asymptotic notation in the choices. Additional drills address cost through operation counts and storage trade-offs.

The separate Python test executes both completions for each implementation exercise against a discriminating example. It also tests binary-search probe bounds, amortized stack comparisons, zero-sum range counts, subset counts and triangular output growth on multiple sizes. The Swift suite checks the decoded bank, widget rotation and links, backup compatibility, review timing and sibling spacing. These checks do not prove arbitrary-input correctness, validate every conceptual judgment or certify that every external page is currently accessible. No live LeetCode session is required.
""")
