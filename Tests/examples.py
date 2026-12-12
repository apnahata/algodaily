"""Run trusted, locally authored Python drills. No downloads or package installs."""
import copy
import json
import signal
import math
from pathlib import Path

bank = Path(__file__).resolve().parents[1] / 'Bank'
def timeout(*_):
    raise TimeoutError("example exceeded one second")
signal.signal(signal.SIGALRM, timeout)
count = 0
failed = []
for topic in json.loads((bank/'topics.json').read_text()):
    for p in json.loads((bank/(topic.lower().replace(' ', '-')+'.json')).read_text()):
        if 'implementation' not in p:
            continue
        d = p['implementation']
        template = d['question'].split('\n\n')[-1]
        example = p['example']
        assert template.count('___') == 1
        for option in ('correct', 'incorrect'):
            code = template.replace('___', d[option])
            if option == 'correct':
                assert code == p['code']
            namespace = {}
            try:
                signal.alarm(1)
                exec(compile(code, f"LC{p['id']}", 'exec'), namespace)
                result = namespace['solve'](*copy.deepcopy(example['input']))
                if (result == example['expected']) != (option == 'correct'):
                    failed.append((p['id'], option, result))
            except Exception as exc:
                failed.append((p['id'], option, str(exc)))
            finally:
                signal.alarm(0)
        count += 1
print(count, "implementation drills checked, failures", failed)
assert not failed

# Check concrete operation counts against the bounds taught by these drills.
def solve(number, *args):
    scope = {}
    exec(snippets[number], scope)
    return scope['solve'](*args)

class Probes(list):
    probes = 0
    def __getitem__(self, index):
        self.probes += 1
        return super().__getitem__(index)

snippets = {p["id"]:p["code"] for file in bank.glob("*.json") if file.stem != "topics"
            for p in json.loads(file.read_text()) if "code" in p}
for n in [1, 2, 3, 7, 16, 63, 256, 1023]:
    for cut in {0, n//2, n-1}:
        flags = Probes([False]*cut + [True]*(n-cut))
        assert solve(278, flags) == cut+1
        assert flags.probes <= math.ceil(math.log2(n))
    assert solve(560, [0]*n, 0) == n*(n+1)//2
    bars = Probes(range(n, 0, -1))
    assert solve(739, bars) == [0]*n and bars.probes <= 2*n
    bars = Probes(list(range(n, 0, -1)) + [n+1])
    assert solve(739, bars) == list(range(n, 0, -1)) + [0] and bars.probes <= 2*n
for n in range(1, 9):
    assert len(solve(78, list(range(n)))) == 2**n
    assert sum(map(len, solve(118, n))) == n*(n+1)//2
print("Passed five representative growth and operation-count checks.")
