# paseo-test-repo4

Paseo と Codex を使って、作業ツリーの準備から変更の検証までを試すリポジトリです。

## 非公式キャラクター「ぱせお」

<p align="center">
  <img src="assets/paseo-cat.svg" width="240" alt="分岐したしっぽを立て、端末から顔を出す猫のぱせお"><br>
  作業ツリーを散歩する猫「ぱせお」<br>
  Paseo の非公式・非公認キャラクターです。
</p>

## 開始手順

Git、POSIX sh、Python 3.9 以上、Node.js が使える環境で、Paseo からこのリポジトリを開き、Codex の作業を開始します。新しい作業ツリーの準備は [paseo.json](paseo.json) に設定済みです。手動で再実行する場合はルートで次を実行します。

```sh
sh .paseo/setup.sh
sh scripts/project.sh status
```

準備時に作業ルート、ブランチ、変更状況が表示され、状態確認で「状態: 開発中」と表示されます。

[開発環境](docs/ENVIRONMENT.md) の診断は `sh scripts/doctor.sh`、終了時の片付けは `sh scripts/cleanup.sh` で実行できます。片付けでは空の `.paseo/tmp/` だけを削除します。

## 検証例

Codex に「README に作業メモを追記して、差分と検査結果を報告して」と依頼し、Paseo の changes と check で結果を確認します。端末でも同じ差分の概要と検査結果を確認できます。

```sh
git diff --stat && git diff --cached --stat
sh .paseo/check.sh
```

README の変更が表示され、差分の空白、[プロジェクト記録](docs/PROJECT.md)、[テンプレート構成](docs/TEMPLATE.md)、Paseo の設定の検査が終了コード 0 で完了すれば成功です。
