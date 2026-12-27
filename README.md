# dotfiles

Nix / Home Manager で zsh の設定と CLI ツールをまとめて管理する dotfiles です。

- プロンプト: Powerlevel10k
- zsh プラグイン管理: sheldon
- 導入されるツール: `devbox`, `direnv`, `gh`, `codex`, OpenSpec, `sheldon`, `jq`, `ripgrep`, `tmux`

## 必要なもの

- x86_64 Linux
- Nix（Flakes が使えること）
- Git, Bash, zsh

Nix がない場合は、先に [Determinate Nix](https://docs.determinate.systems/) を入れてください。

## インストール

```sh
git clone <このリポジトリ> ~/dotfiles
cd ~/dotfiles
bash ./install.sh
```

終わったら zsh を開き直せば設定が反映されます。

- 既存の設定ファイルは `*.backup-<日時>-<PID>` として退避されます。
- 設定はリポジトリへのリンクなので、リポジトリは消さずに残してください。移動した場合は移動先で `install.sh` を再実行します。
- `private.nix`（ユーザー名）と `.dotfiles-path` は自動生成されるローカル用ファイルで、Git の管理対象外です。
- zsh のインストールやログインシェルの変更は別途行ってください。
- 設定の更新も同じく `bash ./install.sh` で行います。2回目以降は導入済みの `home-manager`（`flake.lock` で固定された版）が使われます。

## ファイル構成

| パス | 内容 |
| --- | --- |
| `flake.nix` / `flake.lock` | Nix の依存関係 |
| `home.nix` | 入れるパッケージと設定ファイルのリンク |
| `install.sh` | セットアップ用スクリプト |
| `zsh/` | zsh の設定一式（`.zshrc`, `plugins.toml`, `.p10k.zsh`, `rc/`, `palette/` など） |

## よくある操作

### zsh の設定を変える

1. `zsh/` 以下のファイルを編集する
2. zsh を開き直す

### パッケージを追加・削除する

1. `home.nix` の `home.packages` を編集する
2. `bash ./install.sh` を実行する

### 設定ファイルを追加する

1. リポジトリ内に設定ファイルを置く
2. `home.nix` の `home.file` か `xdg.configFile` に登録する
3. zsh の設定なら `zsh/plugins.toml` にも追加する
4. `bash ./install.sh` を実行する

### 依存関係を更新する

1. `nix flake update` を実行する
2. `flake.lock` の差分を確認する
3. `bash ./install.sh` を実行する
