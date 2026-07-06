# 品質チェックリスト

業種サンプル・生成サイトを公開レベルとみなすための必須項目。
新業種の追加時（CLAUDE.md 手順5）と `/new-hp` での生成時に全項目を確認する。

## 1. コントラスト比（WCAG AA）

`scripts/contrast.py` で機械的に確認する。**業種の `overrides.css` を変えたら毎回再実行。**

```bash
python3 scripts/contrast.py '#1e293b' '#ffffff' --min 4.5
```

| # | 検証ペア（fg on bg） | 基準 | 対象 |
|---|---|---|---|
| ☐ | `--color-text` on `--color-bg` | 4.5:1 | 本文 |
| ☐ | `--color-text` on `--color-surface` | 4.5:1 | 交互セクションの本文 |
| ☐ | `--color-text-muted` on `--color-bg` | 4.5:1 | 補足文 |
| ☐ | `--color-text-muted` on `--color-surface` | 4.5:1 | 交互セクションの補足文 |
| ☐ | `--color-primary` on `--color-bg` / `--color-surface` | 4.5:1 | キッカー・リンク・menu価格 |
| ☐ | `--color-on-accent` on `--color-accent` | 4.5:1 | 主要CTAボタン |
| ☐ | `--color-on-primary` on `--color-primary` | 4.5:1 | 表ヘッダ・バッジ・CTAバンド |
| ☐ | `--color-on-dark` on 暗幕合成後の写真 | 4.5:1 | hero--overlay（目視＋濃いめのscrimで担保） |

大見出し（24px以上）だけに使う色は 3:1 まで許容。

## 2. レスポンシブ（375 / 768 / 1280px）

```bash
scripts/shots.sh industries/<id>/sample/index.html /tmp/shots
```

| # | 項目 |
|---|---|
| ☐ | 3幅すべてで横スクロールが発生しない（375は必ずiframeハーネス経由で撮る。CLAUDE.md「375pxの罠」） |
| ☐ | 曜日テーブル等の幅広要素は `.table-scroll` で包まれている |
| ☐ | 375pxでCTAボタンが折返し・はみ出しなく押せるサイズである |
| ☐ | 900px以上で2カラム化するセクション（hero/proof/access）が意図通り並ぶ |

## 3. セマンティックHTML / アクセシビリティ

| # | 項目 |
|---|---|
| ☐ | `<html lang="ja">`・`<meta name="viewport">`・`<title>`・`<meta name="description">` がある |
| ☐ | `h1` は1つ。見出しレベルが飛んでいない（h1→h2→h3） |
| ☐ | landmark: `header` / `main` / `footer`、`nav` に `aria-label` |
| ☐ | スキップリンク（`.skip-link`）が先頭にある |
| ☐ | 画像プレースホルダに `role="img"` と内容を表す `aria-label` |
| ☐ | FAQは `details/summary`（キーボード操作可能） |
| ☐ | 電話番号は `tel:` リンク |

## 4. 自己完結・その他

| # | 項目 |
|---|---|
| ☐ | 外部CDN・Webフォント・外部画像への参照がない: `grep -nE 'https?://' <html>` が0件 |
| ☐ | `overrides.css` が `:root` のトークン上書きのみ（セレクタ直スタイル禁止） |
| ☐ | 使用バリアントが `templates/base/variants.md` に載っている名前である |
| ☐ | `profile.yaml` の `tokens:` と `overrides.css` の値が一致している |

## 検証フローまとめ（新業種・生成時）

1. `scripts/shots.sh` で3幅撮影 → 目視確認（レイアウト破綻・折返し）
2. `scripts/contrast.py` で上記ペアを一括確認（1つでもFAILなら色を調整）
3. セクション3・4の項目を目視・grepで確認
4. スクリーンショットを確認記録として残す（コミットには含めない）
