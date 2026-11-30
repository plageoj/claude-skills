# claude-skills

plageoj が作った、AIエージェント向けのプラグインと skill を集めたマーケットプレイスです。

## プラグイン

| プラグイン | 内容 |
|:--|:--|
| [presentation](plugins/presentation/) | 完成したスライドを、ぺんた（@plageoj）のプレゼンテーションスタイルに照らして評価し、修正提案と自動修正を行う。ドキュメント・台本・既存のスライドから、このスタイルの Marp スライドを作る |
| [video](plugins/video/) | ブラウザで動くアプリのデモやスライドを素材に、ナレーションと字幕付きの紹介動画を作る（台本・収録・VO・Remotion での編集・公開前の確認） |
| [ai-do](plugins/ai-do/) | AI道の四徳（礼・知・分・尽）にもとづき、AIとの協働での判断を、答えを代わりに出さない問答で振り返る。AI活用の研修資料を、AI道を軸に骨格から作り替えた原稿にする |

## インストール

このリポジトリをマーケットプレイスとして登録してから、プラグインごとに入れます。たとえば次のように実行します。

Claude Code の場合:

```
/plugin marketplace add plageoj/claude-skills
/plugin install presentation@plageoj
/plugin install video@plageoj
/plugin install ai-do@plageoj
```

`/plugin` だけを実行すると、登録したマーケットプレイスの一覧から選んで入れることもできます。

Codex の場合:

```
codex plugin marketplace add plageoj/claude-skills
codex plugin add presentation@plageoj
codex plugin add video@plageoj
codex plugin add ai-do@plageoj
```

presentation と video は、文言の推敲に使う [yomiyasu](https://github.com/nanaism/yomiyasu)（nanaism、MIT ライセンス）を同梱しています。別に入れる必要はありません。上流の更新を取り込むときは `scripts/vendor-yomiyasu.sh [ref]` を実行します。

## 構成

```
.claude-plugin/marketplace.json   マーケットプレイスの定義
plugins/<プラグイン名>/
├── .claude-plugin/plugin.json
├── README.md
└── skills/<skill 名>/SKILL.md
scripts/vendor-yomiyasu.sh        yomiyasu を上流から取り込み、presentation と video に同梱する
```

プラグインを追加するときは `plugins/` にディレクトリを作り、`marketplace.json` の `plugins` に登録します。

## ライセンス

MIT。同梱している yomiyasu（`plugins/*/skills/yomiyasu/`）は nanaism による MIT ライセンスで、各フォルダの `LICENSE` に従います。
