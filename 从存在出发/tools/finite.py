"""Independent finite cross-checks. No Lean output is read by this script."""
from itertools import product, combinations
from collections import Counter
import json


def require(condition, case):
    if not condition:
        raise AssertionError(case)


def indices(k):
    while k:
        bit = k & -k
        yield bit.bit_length() - 1
        k ^= bit


def rooted(max_n=5):
    """All rooted DAGs on a fixed topological order, every marking and
    nonempty set of observations. Routes are actual paths, not covers."""
    totals = Counter()
    for n in range(1, max_n + 1):
        size = 1 << n
        full = size - 1
        # Each positive vertex has a nonempty set of earlier prerequisites.
        for links in product(*(range(1, 1 << i) for i in range(1, n))):
            totals["ordered_graphs"] += 1
            paths = [{1}]
            for i, before in enumerate(links, 1):
                paths.append({r | (1 << i) for j in indices(before) for r in paths[j]})
            for obs in range(1, size):
                runs = {r for i in indices(obs) for r in paths[i]}
                always = full
                for r in runs:
                    always &= r
                for mark in range(size):
                    masks = {r & mark for r in runs}
                    cross = all(a & b for a in masks for b in masks)
                    common = always & mark
                    case = (n, links, obs, mark, masks)
                    require(bool(common) == cross, case)
                    if cross:
                        totals["pairwise_crossing"] += 1
                        first = [x for x in indices(common) if
                                 all(p & (1 << x) for y in indices(common) for p in paths[y])]
                        require(first == [next(indices(common))], case)
                    # Check complementary teams by evaluation, independently of common.
                    win = [all(team & p for p in masks) for team in range(size)]
                    dual = all(win[t] != win[t ^ full] for t in range(size // 2))
                    sole = any((1 << i) in masks for i in indices(common))
                    require(dual == sole, case)
                    if dual:
                        totals["dual"] += 1
                        require(common.bit_count() == 1 and
                                all(w == bool(t & common) for t, w in enumerate(win)), case)
                    totals["graph_cases"] += 1
    return dict(totals)


def voting():
    """All 256 binary rules on three inputs and all 512 square boards."""
    totals = Counter()
    winners = []
    matrix = [([k >> (3 * i) & 7 for i in range(3)],
               [sum(((k >> (3 * i + j)) & 1) << i for i in range(3)) for j in range(3)])
              for k in range(512)]
    for rule in range(256):
        def vote(s):
            return (rule >> s) & 1

        def twice(v):
            return vote(sum(vote(t) << i for i, t in enumerate(v)))

        mono = all(vote(u) <= vote(v) for u in range(8) for v in range(8) if u | v == v)
        dual = all(vote(s) != vote(s ^ 7) for s in range(8))
        diff = sum(twice(a) != twice(b) for a, b in matrix)
        active = [i for i in range(3) if all(vote(t) == ((t >> i) & 1) for t in range(8))]
        require((mono and dual and not diff) == (len(active) == 1), rule)
        totals["rules"] += 1
        totals["rule_board_pairs"] += len(matrix)
        totals["monotone"] += int(mono)
        totals["mono_and_dual"] += int(mono and dual)
        totals["commuting"] += int(not diff)
        if active:
            winners.append(active[0])
    require(winners and sorted(winners) == [0, 1, 2], winners)
    return {**totals, "all_three": len(winners)}


def identities(n=4):
    """Four tokens, each pair can be linked, barred, both, or neither.
    Enumerate every assignment to four labels, hence every partition."""
    pairs = list(combinations(range(n), 2))
    same = {sum((p[i] == p[j]) << k for k, (i, j) in enumerate(pairs))
            for p in product(range(n), repeat=n)}
    count = 0
    results = Counter()
    for same_mask, no in product(range(1 << len(pairs)), repeat=2):
        allowed = [s for s in same if same_mask & s == same_mask and not no & s]
        reach = [[i == j for i in range(n)] for j in range(n)]
        for k in indices(same_mask):
            i, j = pairs[k]
            reach[i][j] = reach[j][i] = True
        for k, i, j in product(range(n), repeat=3):
            reach[i][j] |= reach[i][k] and reach[k][j]
        bars = [pairs[i] for i in indices(no)]
        require(bool(allowed) == all(not reach[i][j] for i, j in bars), (same_mask, no))
        if allowed:
            count += 1
            for k, (a, b) in enumerate(pairs):
                blocked = any((reach[a][i] and reach[b][j]) or (reach[b][i] and reach[a][j])
                              for i, j in bars)
                must = all(s & (1 << k) for s in allowed)
                cannot = all(not s & (1 << k) for s in allowed)
                require(must == reach[a][b] and cannot == blocked, (same_mask, no, k))
                results["equal" if must else "distinct" if cannot else "open"] += 1
    return {"assignments": n ** n, "partitions": len(same),
            "evidence_tables": 4 ** len(pairs), "consistent": count, **results}


def calendars(n=7):
    """Directly compare the intersection and union of all admissible lives
    with the algebraic bounds in Coverage. Individually impossible sets
    of conditions are counted separately."""
    full = (1 << n) - 1
    # Check every single-output mask and every allowed upper mask. Start alive,
    # dead in slot 1. No other checked fact forces life.
    results = Counter()
    for speech, ceiling in product(range(full + 1), repeat=2):
        if not ceiling & 1 or ceiling & 2:
            continue
        legal = [x for x in range(full + 1) if x & 1 and not (x & 2)
                 and (speech & x == speech) and x & ceiling == x]
        results["input_tables"] += 1
        if not legal:
            require(speech & ~ceiling, (speech, ceiling))
            continue
        lo, hi = full, 0
        for x in legal:
            lo &= x
            hi |= x
        require(lo == (speech | 1) and hi == ceiling and lo in legal and hi in legal,
                (speech, ceiling, lo, hi))
        require(bool(lo >> 2) == all(x >> 2 for x in legal), "return test")
        results["consistent"] += 1
        results["legal_histories"] += len(legal)
    return {"slots": n, **results}


def run():
    return dict(graph=rooted(), votes=voting(), names=identities(), life=calendars())


if __name__ == "__main__":
    print(json.dumps(run(), indent=2))
