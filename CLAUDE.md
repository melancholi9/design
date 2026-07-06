# HPデザインフォーマット集

業種別ホームページ制作の起点となるデザインフォーマットを管理するリポジトリ。
このファイルは全セッション共通の設計原則。**構造やルールの変更はユーザー承認を得てから行うこと。**

## アーキテクチャ（3層）

1. **`tokens/`** — 共通デザイントークン。全業種の見た目の語彙（色・字・余白・形・影）の既定値。
2. **`templates/base/`** — 業種非依存のベーステンプレート。セマンティックHTML＋CSSで、全セクションの母体。
3. **`industries/<業種id>/`** — 業種プロファイル。トークン上書き・セクション構成・コピーガイドだけを持つ薄い層。

**原則: 業種差分は必ずプロファイル層に閉じ込める。** 構造・スタイルの改善が必要になったら
業種側にCSSを書くのではなく、`templates/base/` にバリアントとして還元する。

## ディレクトリ構造

```
design/
├── CLAUDE.md              # このファイル（設計の憲法）
├── docs/
│   └── requirements.md    # 要件定義（業種リスト・品質基準の唯一の情報源）
├── tokens/
│   ├── base.css           # 共通トークン（CSSカスタムプロパティ）
│   └── schema.json        # トークンの機械可読マニフェスト（上書き可否・役割）
├── templates/
│   └── base/
│       ├── index.html     # 全セクションを含む業種非依存テンプレート
│       └── style.css      # トークンだけを参照するセクションスタイル
└── industries/
    └── <業種id>/
        ├── profile.yaml   # 業種仕様（唯一の仕様書）
        ├── overrides.css  # トークン上書き【のみ】
        └── sample/
            └── index.html # profile.yaml から組んだ検証用サンプル
```

## 命名規則

- 業種ID: 英小文字ケバブケース（`clinic`, `law-office`, `restaurant`）
- CSSクラス: BEM風（`.hero`, `.hero__title`, `.button--primary`）
- トークン: `--color-*` / `--font-*` / `--text-*` / `--space-*` / `--radius-*` / `--shadow-*`
- セクションは `<section data-section="hero">` の `data-section` 属性で識別する

## 業種プロファイルのルール

- `overrides.css` に書いてよいのは **`:root { --トークン: 値; }` の上書きだけ**。
  要素・クラスセレクタへの直接スタイルは禁止。必要になったらそれはベース側のトークンか
  バリアントの不足なので、`templates/base/` を拡張してから使う。
- `profile.yaml` が業種の唯一の仕様。`sample/` はそこから組んだ検証用ページであり、
  仕様とサンプルが食い違ったら profile.yaml が正。
- ブレークポイントは規約で固定: **768px（タブレット）/ 900px（2カラム化）/ 1280px（最大）**。
  CSS変数はメディアクエリに使えないため、この数値をハードコードしてよい。

## 新業種の追加手順

1. `docs/requirements.md` の対象業種表に行を追加し、要件（トーン・セクション構成・CTA・KPI）を書く
2. `industries/<id>/profile.yaml` を作成（`industries/clinic/profile.yaml` をコピーして編集）
3. `industries/<id>/overrides.css` にトークン上書きを定義
4. `industries/<id>/sample/index.html` を組む（ベーステンプレートのセクションを取捨選択して充填）
5. 下記の検証方法で 375 / 768 / 1280px の3幅を確認する

## 品質基準

`docs/requirements.md` の「品質基準」が正。要点: コントラスト比 本文4.5:1 以上・
3幅レスポンシブ・セマンティックHTML・外部CDN/Webフォント非依存。

## 検証方法（スクリーンショット）

768px / 1280px は直接撮影できる:

```bash
/opt/pw-browsers/chromium --headless=new --disable-gpu --no-sandbox \
  --screenshot=/tmp/shot.png --window-size=1280,4000 \
  "file://$PWD/industries/clinic/sample/index.html"
```

**⚠️ 375pxの罠**: ヘッドレスChromiumはウィンドウ幅の最小値が500pxのため、
`--window-size=375,...` は実際には500pxでレイアウトされ、スクリーンショットだけが
375pxに切り取られる（＝偽の横はみ出しに見える）。375pxの検証は幅375のiframeに
対象ページを埋めたハーネス経由で撮影する:

```bash
cat > /tmp/frame375.html <<EOF
<!DOCTYPE html><html><head><meta charset="UTF-8">
<style>body{margin:0}iframe{border:0;display:block}</style></head>
<body><iframe src="file://$PWD/industries/clinic/sample/index.html"
  width="375" height="4600"></iframe></body></html>
EOF
/opt/pw-browsers/chromium --headless=new --disable-gpu --no-sandbox \
  --screenshot=/tmp/shot-375.png --window-size=500,4600 "file:///tmp/frame375.html"
```
