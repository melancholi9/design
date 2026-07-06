#!/usr/bin/env python3
"""WCAGコントラスト比の計算。

使い方:
  scripts/contrast.py '#1e293b' '#ffffff'            # 比を表示
  scripts/contrast.py '#64748b' '#f8fafc' --min 4.5  # 基準未満なら exit 1

基準（docs/checklist.md）: 本文 4.5:1 以上 / 大見出し(24px以上) 3:1 以上
"""
import argparse
import sys


def srgb_to_linear(c: float) -> float:
    return c / 12.92 if c <= 0.04045 else ((c + 0.055) / 1.055) ** 2.4


def luminance(hex_color: str) -> float:
    h = hex_color.lstrip("#")
    if len(h) == 3:
        h = "".join(ch * 2 for ch in h)
    r, g, b = (int(h[i:i + 2], 16) / 255 for i in (0, 2, 4))
    return (0.2126 * srgb_to_linear(r)
            + 0.7152 * srgb_to_linear(g)
            + 0.0722 * srgb_to_linear(b))


def ratio(fg: str, bg: str) -> float:
    l1, l2 = sorted((luminance(fg), luminance(bg)), reverse=True)
    return (l1 + 0.05) / (l2 + 0.05)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(
        description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("fg", help="文字色 (#rrggbb / #rgb)")
    parser.add_argument("bg", help="背景色 (#rrggbb / #rgb)")
    parser.add_argument("--min", type=float, default=None,
                        help="この比を下回ったら exit 1（例: 4.5）")
    ns = parser.parse_args()

    r = ratio(ns.fg, ns.bg)
    verdict = ""
    if ns.min is not None:
        verdict = "  PASS" if r >= ns.min else f"  FAIL (< {ns.min})"
    print(f"{ns.fg} on {ns.bg} = {r:.2f}:1{verdict}")
    if ns.min is not None and r < ns.min:
        sys.exit(1)
