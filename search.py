"""Longest tune in every scale.

A tune is a list of pitch classes (0-11) taken from a scale. It is good when no
three notes evenly spaced in time are evenly spaced in pitch: for every t and
L > 0, tune[t] + tune[t+2L] != 2*tune[t+L] (mod 12).

For each scale this looks for longer good tunes, and for a SAT solver's verdict
that length+1 is impossible. Standard library plus a `cadical` binary.
Progress is saved after every step, so a killed run can continue.
"""
import argparse, itertools, json, os, subprocess, tempfile, threading, time
from concurrent.futures import ThreadPoolExecutor

M = 12
UNITS = (1, 5, 7, 11)


def good(s):
    n = len(s)
    return all((s[t] + s[t + 2 * L] - 2 * s[t + L]) % M
               for t in range(n) for L in range(1, (n - 1 - t) // 2 + 1))


def scales():
    """One scale from each class under x -> u*x + c, which preserves the rule."""
    seen = []
    for r in range(1, M + 1):
        for A in itertools.combinations(range(M), r):
            if A == min(tuple(sorted((u * a + c) % M for a in A)) for u in UNITS for c in range(M)):
                seen.append(A)
    return seen


def symmetries(A):
    """Maps of the scale onto itself, as distinct dicts."""
    out = {}
    for u in UNITS:
        for c in range(M):
            g = {a: (u * a + c) % M for a in A}
            if set(g.values()) == set(A):
                out[tuple(sorted(g.items()))] = g
    return list(out.values())


def cnf(A, n, mirror=None, reps=None):
    """mirror: also demand tune[n-1-t] = g(tune[t]). reps: allowed middle notes."""
    k = len(A)
    at = {a: i for i, a in enumerate(A)}
    v = lambda t, i: t * k + i + 1
    c = [[v(t, i) for i in range(k)] for t in range(n)]
    c += [[-v(t, i), -v(t, j)] for t in range(n) for i in range(k) for j in range(i)]
    bad = [(at[a], at[b], at[d]) for a in A for b in A for d in A if (a + d - 2 * b) % M == 0]
    c += [[-v(t, i), -v(t + L, j), -v(t + 2 * L, h)]
          for t in range(n) for L in range(1, (n - 1 - t) // 2 + 1) for i, j, h in bad]
    if mirror:
        c += [[-v(t, at[a]), v(n - 1 - t, at[b])] for t in range(n) for a, b in mirror.items()]
    if reps:
        c.append([v(n // 2, at[a]) for a in reps])
    return "p cnf %d %d\n" % (n * k, len(c)) + "".join(" ".join(map(str, x)) + " 0\n" for x in c)


def solve(cadical, A, n, limit, seed=0, **kw):
    """Returns 'SAT' with a checked tune, 'UNSAT', or None on timeout."""
    p = subprocess.run([cadical, "-q", "-t", str(max(1, int(limit))), "--seed=%d" % seed],
                       input=cnf(A, n, **kw), capture_output=True, text=True)
    if p.returncode == 20:
        return "UNSAT", None
    if p.returncode != 10:
        if p.returncode != 0:
            raise RuntimeError("cadical exit %d: %s" % (p.returncode, p.stderr[-300:]))
        return None, None
    on = sorted(int(x) for l in p.stdout.splitlines() if l.startswith("v") for x in l.split()[1:] if int(x) > 0)
    s = [A[(x - 1) % len(A)] for x in on]
    if len(s) != n or not good(s):
        raise RuntimeError("bad model for %s n=%d" % (A, n))
    return "SAT", s


def extend(A, s):
    grew = True
    while grew:
        grew = False
        for t in [s + [a] for a in A] + [[a] + s for a in A]:
            if good(t):
                s, grew = t, True
                break
    return s


def work(cadical, row, budget):
    """Spend about `budget` seconds on one scale; returns the improved row."""
    A, best, t0 = tuple(row["scale"]), list(row["tune"]), time.time()
    if not best:
        best = extend(A, [A[0]])
    syms = symmetries(A)
    reps = sorted({min(g[a] for g in syms) for a in A})
    end = t0 + budget
    # A third of the time: mirrored tunes, which are quick to find when they exist.
    mirrors = [g for g in syms if all(g[g[a]] == a for a in A)]
    miss = 0
    while time.time() < t0 + budget / 3 and miss < 6:
        found = False
        for n in range(len(best) + 1, len(best) + 4):
            for g in mirrors:
                left = t0 + budget / 3 - time.time()
                if left <= 0:
                    break
                r, s = solve(cadical, A, n, min(left, budget / 24 + 1), seed=miss, mirror=g)
                if r == "SAT":
                    best, found = extend(A, s), True
                    break
            if found:
                break
        miss = 0 if found else miss + 1
    # The rest: the full question at length + 1, which settles the scale if UNSAT.
    exact = False
    while time.time() < end:
        r, s = solve(cadical, A, len(best) + 1, end - time.time(), seed=row["tries"], reps=reps)
        if r == "SAT":
            best = extend(A, s)
        else:
            exact = r == "UNSAT"
            break
    return dict(scale=list(A), length=len(best), exact=exact, tune=best,
                tries=row["tries"] + 1, seconds=round(row["seconds"] + time.time() - t0, 1))


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--cadical", required=True)
    p.add_argument("--out", default="results.json")
    p.add_argument("--start", help="earlier results.json to continue from")
    p.add_argument("--lanes", type=int, default=2)
    p.add_argument("--stages", default="600,7200,43200", help="seconds per scale, one pass each")
    p.add_argument("--deadline", type=float, default=0, help="stop starting work after this many seconds")
    p.add_argument("--shard", default="0/1", help="i,j/k: scales whose position mod k is i or j")
    p.add_argument("--max-notes", type=int, default=12)
    a = p.parse_args()
    t0, lock = time.time(), threading.Lock()
    rows = {A: dict(scale=list(A), length=0, exact=False, tune=[], tries=0, seconds=0) for A in scales()}
    for f in (a.start, a.out):
        if f and os.path.exists(f):
            for r in json.load(open(f))["rows"]:
                A = tuple(r["scale"])
                if not good(r["tune"]) or len(r["tune"]) != r["length"] or not set(r["tune"]) <= set(A):
                    raise SystemExit("bad row in %s: %s" % (f, A))
                old = rows[A]
                if (r["exact"], r["length"], r["tries"]) > (old["exact"], old["length"], old["tries"]):
                    rows[A] = r
    i, k = a.shard.split("/")
    i, k = set(map(int, i.split(","))), int(k)
    mine = [A for j, A in enumerate(rows) if j % k in i and len(A) <= a.max_notes]

    def save(stage):
        d = dict(updated=time.strftime("%Y-%m-%d %H:%M:%S"), stage=stage, shard=a.shard,
                 solved=sum(rows[A]["exact"] for A in mine), total=len(mine), rows=[rows[A] for A in mine])
        fd, tmp = tempfile.mkstemp(dir=os.path.dirname(os.path.abspath(a.out)))
        with os.fdopen(fd, "w") as f:
            json.dump(d, f)
        os.replace(tmp, a.out)

    def one(A, stage, budget):
        if rows[A]["exact"] or (a.deadline and time.time() - t0 > a.deadline):
            return
        r = work(a.cadical, rows[A], budget)
        with lock:
            rows[A] = r
            save(stage)
            print(time.strftime("%m-%d %H:%M"), stage, A, "=" if r["exact"] else ">=", r["length"],
                  "%ds" % r["seconds"], flush=True)

    save(0)
    for stage, budget in enumerate(map(float, a.stages.split(",")), 1):
        with ThreadPoolExecutor(a.lanes) as ex:
            for f in [ex.submit(one, A, stage, budget) for A in mine]:
                f.result()
    save("done")


if __name__ == "__main__":
    main()
