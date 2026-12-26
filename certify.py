"""Turn solved scales into Lean theorems (Tunes/Results/*.lean + certs/*.lrat).

The solver writes a certificate that length+1 is impossible; Lean re-checks it.
usage: certify.py --cadical PATH results.json [--limit SECONDS] [--max-mb MB] [--lanes N] [--only 0,3,6,9] [--proved]
"""
import argparse, json, subprocess, tempfile, time
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent


def dimacs(A, n):
    """Same clauses in the same order as `Tunes.clauses` in Tunes/Basic.lean."""
    k, r = len(A), range(len(A))
    c = [[t * k + i + 1 for i in r] for t in range(n)]
    bad = [(i, j, h) for i in r for j in r for h in r if (A[i] + A[h]) % 12 == 2 * A[j] % 12]
    c += [[-(t * k + i + 1), -((t + L) * k + j + 1), -((t + 2 * L) * k + h + 1)]
          for t in range(n) for L in range(1, n) if t + 2 * L < n for i, j, h in bad]
    return "p cnf %d %d\n" % (n * k, len(c)) + "".join(" ".join(map(str, x)) + " 0\n" for x in c)


def one(a, row):
    A, n, t0 = row["scale"], row["length"], time.time()
    name = "S" + "_".join(map(str, A))
    cert, lean = HERE / "certs" / (name + ".lrat"), HERE / "Tunes/Results" / (name + ".lean")
    if cert.exists() and lean.exists():
        return name + " already done"
    with tempfile.TemporaryDirectory() as d:
        Path(d, "x.cnf").write_text(dimacs(A, n + 1))
        out = Path(d, "x.lrat")
        p = subprocess.Popen([a.cadical, "-q", "-t", str(a.limit), "--lrat", "--no-binary", d + "/x.cnf", str(out)],
                             stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        size = lambda: out.stat().st_size / 1e6 if out.exists() else 0
        while p.poll() is None:  # stop early, so a huge certificate cannot fill the disk
            if size() > a.max_mb:
                p.kill()
                p.wait()
                return "%s n=%d NOT certified: certificate passed %.0f MB after %ds" % (name, n, a.max_mb, time.time() - t0)
            time.sleep(0.2)
        size = size()
        if p.returncode != 20 or size > a.max_mb:
            return "%s n=%d NOT certified: solver exit %d, %.0f MB after %ds" % (name, n, p.returncode, size, time.time() - t0)
        cert.write_bytes(Path(d, "x.lrat").read_bytes())
    lean.write_text("""import Tunes.Basic

namespace Tunes

theorem %s : IsLongest %s %d :=
  isLongest %s (include_str "../../certs/%s.lrat") (by decide) (by native_decide)

end Tunes
""" % (name, A, n, row["tune"], name))
    return "%s n=%d certificate %.1f MB in %ds" % (name, n, size, time.time() - t0)


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("results")
    p.add_argument("--cadical", required=True)
    p.add_argument("--limit", type=int, default=600)
    p.add_argument("--max-mb", type=float, default=100)
    p.add_argument("--lanes", type=int, default=4)
    p.add_argument("--only", action="append")
    p.add_argument("--proved", action="store_true", help="only scales that already have a theorem here")
    a = p.parse_args()
    (HERE / "Tunes/Results").mkdir(parents=True, exist_ok=True)
    (HERE / "certs").mkdir(exist_ok=True)
    rows = [r for r in json.load(open(a.results))["rows"] if r["exact"]]
    if a.only:
        rows = [r for r in rows if ",".join(map(str, r["scale"])) in a.only]
    if a.proved:
        rows = [r for r in rows if (HERE / "Tunes/Results" / ("S%s.lean" % "_".join(map(str, r["scale"])))).exists()]
    with ThreadPoolExecutor(a.lanes) as ex:
        for line in ex.map(lambda r: one(a, r), rows):
            print(line, flush=True)
