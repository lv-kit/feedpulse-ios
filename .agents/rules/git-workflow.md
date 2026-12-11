# Git・言語ルール

## 言語ルール

- **Issue・PR（タイトル・本文・コメント・レビュー返信）・コミットメッセージ**: 日本語
- **コード・識別子・コマンド・ログ出力**: 原文のまま（英語のまま書く）

## Git の運用

- force-push 禁止
- rebase 禁止（履歴を書き換えない）
- `main` への取り込みは merge（merge commit または GitHub の merge。rebase merge は使わない）
- `git commit --no-verify` 禁止（フックを迂回しない）
- 新規作業（ブランチ・worktree を切る、実装・修正に着手する）の前に、`git fetch origin` で最新の `origin/main` を取り込み、ブランチは最新の `origin/main` から切る。既存の作業ブランチで再開するときも、先に最新の `origin/main` を取り込む（rebase は使わず merge）
