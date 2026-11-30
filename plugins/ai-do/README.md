# ai-do

AI道の考え方で、AIとの協働を扱う skill です。

AI道は、AIとの協働を契機に、異なる知性とともに生きる人間の精神を修養する道です。中心思想の **Manage AI** は、管理・制御ではなく、AIの能力と限界を理解し、人間とAIの役割を設計し、協働の結果に人間が責任を持つことを指します。特定のモデルやサービスの使い方ではなく、それらが入れ替わっても残る判断と姿勢を扱います。

| skill | 内容 |
|:--|:--|
| ai-do | AI道の定義（principal）を読み込む。AI道を踏まえて文章や方針を考えるときや、AI道について尋ねるときに使う |
| ai-do-practice | 師範代として、AIとの協働や日々の判断を四徳（礼・知・分・尽）から振り返る問答の相手をする。答えは代わりに出さず、一度に一問ずつ問いかける |
| ai-do-remake | AI活用の研修スライドや研修資料を、AI道を軸に骨格から作り替えた原稿にする（焼き直し）。元との対応表を添える |

## ai-do-practice

研修のワークや日々の仕事でAIをどう使い、どう判断したかを、問答で振り返ります。師範代は答えや成果物を代わりに出さず、一度に一問ずつ問いかけて、本人が自分の判断の理由・前提・役割・責任を言葉にできるよう支えます。

| モード | 内容 |
|:--|:--|
| 自由問答 | 持ち込んだ悩み・判断・経験を四徳から掘り下げる |
| 四徳別問答 | 指定した徳を中心に考える |
| 実践省察 | 実際の行動を、成否より学びと変化に注目して振り返る |
| 指導者問答 | 稽古の設計や問答の進め方を検討する |

長さは、一つの判断に絞って短く区切る**一手問答**（既定）と、理由や他者の視点まで掘り下げる**探究問答**から選べます。区切りごとに、気づき・残った問い・次の一歩を短く記録します。徳の点数化や習得の認定はしません。

```
AIに議事録の要約を任せたら、上司に「確認した？」と聞かれて答えられなかった。問答して。
```

```
AI道の稽古をしたい。「分」について探究問答で。
```

```
高校の授業で、生成AIを使ったグループ研究の振り返りに問答を使いたい。この稽古の流れを見てほしい。
```

## ai-do-remake

AI活用の研修スライドや研修資料を、AI道を軸に骨格から作り替えた原稿にします（焼き直し）。元の章立てには縛られず、大きく組み替えます。

1. 元の資料を読み、製品に依存する記述と、判断の記述（何を任せ、何を確かめ、誰が責任を持つか）を分けます。
2. AI道に照らして、持ち込まないもの（確認のない利用、責任の空白、人の価値を能力で量る記述など）と、補うもの（仕事の分け方、確かめ方、受け取る人の視点、余力の使い道、振り返りなど）を洗い出します。
3. 資料の目的と対象者に合わせて骨格を組み、章立てと使う材料を示して確認を取ります。
4. 原稿と、作者が見直すためのメモ（元との対応表、補った・外したもの、作者が補う箇所）を出します。

元の資料にない事例や数字は作りません。要る場合は「〔作者が補う: …〕」として空けておきます。

```
この研修スライド（ai-training.pptx）を、AI道を軸に焼き直して。対象は新入社員、60 分の研修です。
```

できた原稿は、presentation プラグインの slide-create でそのままスライドにできます。slide-create は元にない情報を足さないので、AI道の観点での加筆は ai-do-remake の原稿で済ませておきます。

```
この原稿（ai-training.ai-do.md）をぺんたスタイルで 60 分の研修スライドにして。聴衆は新入社員です。
```

元の資料の権利を持っていない場合は、作り替えた原稿を配布・公開する前に、権利者の許諾を得てください。

## インストール

### プラグインとして入れる

このリポジトリをマーケットプレイスとして登録してから、プラグインを入れます。たとえば次のように実行します。

Claude Code の場合:

```
/plugin marketplace add plageoj/claude-skills
/plugin install ai-do@plageoj
```

Codex の場合:

```
codex plugin marketplace add plageoj/claude-skills
codex plugin add ai-do@plageoj
```

### skill だけを入れる

skill のフォルダを、エージェントが skill を読み込む場所にリンクします。たとえば Claude Code なら次のとおりです。

```
git clone https://github.com/plageoj/claude-skills.git
mkdir -p ~/.claude/skills
ln -s "$PWD/claude-skills/plugins/ai-do/skills/ai-do" ~/.claude/skills/ai-do
ln -s "$PWD/claude-skills/plugins/ai-do/skills/ai-do-practice" ~/.claude/skills/ai-do-practice
ln -s "$PWD/claude-skills/plugins/ai-do/skills/ai-do-remake" ~/.claude/skills/ai-do-remake
```

ai-do-practice と ai-do-remake は、ai-do の `references/principal.md` を使います。どちらを入れるときも ai-do を一緒に入れてください。

## AI道の定義を変える

思想・四徳・対象ごとの題材・守るべき一線は [`skills/ai-do/references/principal.md`](skills/ai-do/references/principal.md) にまとめています。定義はこのファイルに集約しています。principal はAI道の精神的な基準だけを扱い、問答の進め方や焼き直しの具体的な基準は、それぞれの `SKILL.md` に書いています。

## 構成

```
skills/ai-do/
├── SKILL.md                 principal を読み込む
└── references/principal.md  AI道の定義（思想・四徳・対象と題材・尊厳と自律性）
skills/ai-do-practice/
└── SKILL.md                 問答の進め方
skills/ai-do-remake/
└── SKILL.md                 焼き直しの手順と基準、原稿とメモの形式
```
