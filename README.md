# design — 業種別HPデザインフォーマット集

業種別ホームページ制作の起点となるデザインフォーマット。
**「共通デザイントークン → ベーステンプレート → 業種プロファイル」の3層構成**で、
業種差分はトークン上書きとセクション構成だけの薄い層に閉じ込めています。

| 層 | 場所 | 役割 |
|---|---|---|
| ① トークン | [`tokens/`](./tokens/) | 色・字・余白・形・影の既定値（`schema.json` に上書き可否を定義） |
| ② ベーステンプレート | [`templates/base/`](./templates/base/) | 業種非依存のセマンティックHTML＋CSS。バリアント一覧は [`variants.md`](./templates/base/variants.md) |
| ③ 業種プロファイル | [`industries/`](./industries/) | `profile.yaml`（仕様）＋ `overrides.css`（トークン上書きのみ）＋ `sample/` |

## 実装済み業種

| 業種 | id | トーンの要点 |
|---|---|---|
| 医療クリニック | [`clinic`](./industries/clinic/) | ブルーグリーン・角丸大・医療広告GL配慮 |
| 士業 | [`law-office`](./industries/law-office/) | ネイビー×金茶・明朝見出し・角形 |
| 飲食店 | [`restaurant`](./industries/restaurant/) | ダークテーマ・金茶×朱・hero写真全面 |
| 美容サロン | [`beauty-salon`](./industries/beauty-salon/) | ローズ×オフホワイト・余白広め |

サンプルはブラウザで直接開けます: `industries/<id>/sample/index.html`

## 使い方

### 1. スターターサイトを生成する（Claude Code）

```
/new-hp clinic ひかり内科クリニック #2e7d5b
```

業種・屋号・ブランドカラー（任意）から `sites/<slug>/` に自己完結の一式
（index.html + assets/）を生成し、コントラストと3幅レイアウトまで検証します。
詳細: [`.claude/skills/new-hp/SKILL.md`](./.claude/skills/new-hp/SKILL.md)

### 2. 新しい業種を追加する

1. [`docs/requirements.md`](./docs/requirements.md) の対象業種表に行を追加し、要件（トーン・セクション構成・CTA・KPI）を書く
2. `industries/<id>/profile.yaml` を作成（`industries/clinic/profile.yaml` をコピーして編集）
3. `industries/<id>/overrides.css` にトークン上書きを定義
4. `industries/<id>/sample/index.html` を組む（セクションとバリアントは [`variants.md`](./templates/base/variants.md) から選択）
5. [`docs/checklist.md`](./docs/checklist.md) の全項目で検証

### 3. 検証する

```bash
# 3幅スクリーンショット（375pxはiframeハーネスで正しく撮影される）
scripts/shots.sh industries/clinic/sample/index.html /tmp/shots

# コントラスト比（WCAG AA）
python3 scripts/contrast.py '#0e7490' '#ffffff' --min 4.5
```

チェック項目の全量は [`docs/checklist.md`](./docs/checklist.md)。

## 設計ルール（要点）

- **業種の `overrides.css` に書いてよいのは `:root` のトークン上書きだけ。**
  見た目の不足を感じたら業種側にCSSを書かず、`templates/base/` にバリアントとして追加する。
- `profile.yaml` が業種の唯一の仕様。サンプルと食い違ったら profile.yaml が正。
- ブレークポイントは規約で固定: 768px / 900px / 1280px。
- 外部CDN・Webフォント非依存（自己完結）。
- ダークテーマ業種はニュートラル系トークンの上書きで実現する
  （[`variants.md` の注意書き](./templates/base/variants.md)参照）。

全ルールの原本: [`CLAUDE.md`](./CLAUDE.md)

## ディレクトリ

```
design/
├── CLAUDE.md               # 設計の憲法（全セッション共通ルール）
├── README.md               # このファイル（利用ガイド）
├── docs/
│   ├── requirements.md     # 要件定義（業種リスト・品質基準の唯一の情報源）
│   └── checklist.md        # 品質チェックリスト
├── tokens/                 # ① 共通デザイントークン
├── templates/base/         # ② ベーステンプレート＋バリアントカタログ
├── industries/<id>/        # ③ 業種プロファイル
├── scripts/                # 検証スクリプト（shots.sh / contrast.py）
├── .claude/skills/new-hp/  # スターター生成スキル
└── sites/                  # /new-hp の生成先（フォーマット集の管理対象外）
```
