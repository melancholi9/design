# セクションバリアントカタログ

ベーステンプレートの各セクションで選べるバリアントの唯一の一覧。
業種プロファイル（`profile.yaml` の `sections[].variant`）はここにある名前だけを指定できる。
**新しい見た目が必要になったら業種側にCSSを書かず、ここに追加してから使う（CLAUDE.md参照）。**

| セクション | バリアント | クラス／マークアップ | 用途の目安 |
|---|---|---|---|
| hero | `split`（既定） | `.hero`（2カラム: コピー＋メディア） | 汎用。説明が必要な業種 |
| hero | `centered` | `.hero.hero--centered`（メディアなし・中央寄せ） | メッセージ主導（士業・コーポレート） |
| hero | `overlay` | `.hero.hero--overlay`（写真全面＋暗幕） | 情緒訴求（飲食・美容・宿泊） |
| features | `cards`（既定） | `.features__grid` ＋ `.feature-card` ×3 | 強み・サービスの説明 |
| features | `menu` | `.menu-list`（品名＋点線リーダー＋価格） | お品書き・施術/サービスメニュー |
| features | `steps` | `.steps` ＋ `.step` ×3（STEP番号自動採番） | ご相談・ご利用の流れ |
| proof | `A: cases`（既定） | `.proof__grid` ＋ `.proof-card` ×3 | 事例・お客様の声 |
| proof | `B: profile` | `.proof__inner` ＋ `.profile-card` ＋ `.gallery` | 人物紹介＋施設ギャラリー（クリニック・士業・サロン） |
| pricing | `plans`（既定） | `.pricing__grid` ＋ `.price-card` ×3（中央推し） | プラン比較型の料金 |
| pricing | `list` | `.price-list` ＋ `.price-row` | 個別料金の列挙（士業・サロン） |
| access | ─（1種） | `.access__inner`（時間表＋所在地。表は `.table-scroll` 必須） | 実店舗業種 |
| faq | ─（1種） | `.faq__list` ＋ `details.faq-item` | 全業種 |
| cta | `band`（既定） | `.cta-band`（primaryグラデーション） | 最終CTA |
| cta | `light` | `.cta-band.cta-band--light`（地色・罫線） | 中間CTA・控えめなトーン |
| header / footer | ─（1種） | `.site-header` / `.site-footer` | 全業種 |

## マークアップ例

### hero--overlay（写真は CSS 変数で差す）

```html
<section class="hero hero--overlay" data-section="hero"
         style="--hero-image: url(assets/hero.jpg)">
  <div class="container hero__inner">
    <div class="hero__body"> …（.hero__title / .hero__lead / .hero__actions は共通） </div>
  </div>
</section>
```

写真未指定時は primary のグラデーションにフォールバックする。
暗幕の濃さは `--color-scrim`、文字色は `--color-on-dark` トークンで調整。

### features / menu

```html
<ul class="menu-list">
  <li class="menu-list__group" role="presentation">グループ見出し（コース／アラカルト等・任意）</li>
  <li class="menu-list__item">
    <span class="menu-list__name">品名<small>ひとこと説明（任意）</small></span>
    <span class="menu-list__leader"></span>
    <span class="menu-list__price">¥1,200</span>
  </li>
</ul>
```

### features / steps

```html
<div class="steps">
  <div class="step">
    <h3 class="step__title">無料相談</h3>
    <p class="step__text">…</p>
  </div>
  <!-- STEP番号はCSSカウンタで自動付与 -->
</div>
```

### pricing / list

```html
<div class="price-list">
  <div class="price-row">
    <span class="price-row__name">サービス名</span>
    <span class="price-row__amount">¥55,000〜</span>
    <span class="price-row__note">実費・税の注記（任意）</span>
  </div>
</div>
```

## ダークテーマの業種（飲食など）の注意

ニュートラル系トークン（`--color-bg` / `--color-surface` / `--color-text` / `--color-border` /
`--color-footer-bg`）を暗色系に上書きすれば全セクションがダークで機能する。
その際 `--color-primary-strong` は「bgに対してより高コントラスト」の意味になるため
**明るい色**を入れること（ロゴ・強調文字に使われる）。
