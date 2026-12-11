#!/usr/bin/env python3
"""Analisa benchmarks da 2a unidade: media, desvio padrao e IC 95% (t de Student).

Uso:
  python3 analisar_benchmark.py resultados_2a_unidade/benchmark_unidade2_1024.csv
  python3 analisar_benchmark.py resultados_2a_unidade/*.csv --out resumo.md
"""
from __future__ import annotations
import argparse
import csv
import math
import glob
import os
from collections import defaultdict

# t critico (bicaudal, alfa=0.05) para df comuns. Para df > 120 usa aproximacao normal.
T_975 = {
    1: 12.706, 2: 4.303, 3: 3.182, 4: 2.776, 5: 2.571, 6: 2.447, 7: 2.365,
    8: 2.306, 9: 2.262, 10: 2.228, 11: 2.201, 12: 2.179, 13: 2.160, 14: 2.145,
    15: 2.131, 16: 2.120, 17: 2.110, 18: 2.101, 19: 2.093, 20: 2.086, 21: 2.080,
    22: 2.074, 23: 2.069, 24: 2.064, 25: 2.060, 26: 2.056, 27: 2.052, 28: 2.048,
    29: 2.045, 30: 2.042, 31: 2.040, 32: 2.037, 33: 2.035, 34: 2.032, 35: 2.030,
    40: 2.021, 45: 2.014, 50: 2.009, 60: 2.000, 80: 1.990, 100: 1.984, 120: 1.980,
}


def t_crit(df: int) -> float:
    if df in T_975:
        return T_975[df]
    if df < 1:
        return float("nan")
    # interpolacao linear simples entre pontos conhecidos
    keys = sorted(T_975)
    if df > keys[-1]:
        return 1.96
    for i in range(len(keys) - 1):
        if keys[i] <= df <= keys[i + 1]:
            k0, k1 = keys[i], keys[i + 1]
            t0, t1 = T_975[k0], T_975[k1]
            return t0 + (t1 - t0) * (df - k0) / (k1 - k0)
    return 1.96


def stats(values: list[float]) -> dict[str, float]:
    n = len(values)
    if n == 0:
        return {"n": 0, "mean": math.nan, "std": math.nan, "ci95": math.nan, "ci_low": math.nan, "ci_high": math.nan}
    mean = sum(values) / n
    var = sum((x - mean) ** 2 for x in values) / (n - 1) if n > 1 else 0.0
    std = math.sqrt(var)
    se = std / math.sqrt(n) if n > 0 else 0.0
    t = t_crit(n - 1) if n > 1 else 0.0
    ci = t * se
    return {"n": n, "mean": mean, "std": std, "ci95": ci, "ci_low": mean - ci, "ci_high": mean + ci}


def load_rows(paths: list[str]) -> list[dict[str, str]]:
    rows = []
    for path in paths:
        for p in glob.glob(path):
            with open(p, newline="", encoding="utf-8") as f:
                rows.extend(csv.DictReader(f))
    return rows


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("csv", nargs="+", help="Arquivos CSV de benchmark")
    ap.add_argument("--out", help="Salvar resumo em Markdown")
    args = ap.parse_args()

    rows = load_rows(args.csv)
    if not rows:
        raise SystemExit("Nenhuma linha encontrada.")

    groups: dict[tuple[str, str, str], dict[str, list[float]]] = defaultdict(lambda: {"tempo_comp_s": [], "gflops": [], "tempo_io_s": []})
    for r in rows:
        key = (r.get("maquina", "?"), r.get("variacao", "?"), r.get("dimensao", "?"))
        for metric in ("tempo_comp_s", "gflops", "tempo_io_s"):
            try:
                groups[key][metric].append(float(r[metric]))
            except (KeyError, ValueError):
                pass

    lines = []
    lines.append("# Resumo estatístico (IC 95%, t de Student)\n")
    lines.append("| Máquina | Variação | N | n | Tempo comp. médio (s) | IC95 ± | GFLOPS médio | IC95 ± | Tempo IO médio (s) |")
    lines.append("|---|---|---:|---:|---:|---:|---:|---:|---:|")
    for (maquina, variacao, dim) in sorted(groups, key=lambda x: (x[0], x[2], x[1])):
        g = groups[(maquina, variacao, dim)]
        tc = stats(g["tempo_comp_s"])
        gf = stats(g["gflops"])
        io = stats(g["tempo_io_s"])
        lines.append(
            f"| {maquina} | {variacao} | {dim} | {tc['n']} | {tc['mean']:.6f} | {tc['ci95']:.6f} | {gf['mean']:.4f} | {gf['ci95']:.4f} | {io['mean']:.6f} |"
        )

    report = "\n".join(lines) + "\n"
    print(report)
    if args.out:
        os.makedirs(os.path.dirname(args.out) or ".", exist_ok=True)
        with open(args.out, "w", encoding="utf-8") as f:
            f.write(report)
        print(f"Resumo salvo em: {args.out}")


if __name__ == "__main__":
    main()
