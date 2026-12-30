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
- 設定の更新も同じく `bash ./install.sh` で行います。初回も2回目以降も、`flake.lock` で固定された版の `home-manager` が使われます。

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

`nixpkgs` は `nixpkgs-unstable`、Home Manager は `master` を追っています。この2つは組み合わせて使う前提のもので、片方だけ安定版（`release-YY.MM` など）にすると版が合わなくなります。`flake.lock` で固定しているので、更新しない限り内容は変わりません。

間が空くほど一度に入る変更が増えるので、月1回くらいを目安に更新します。

1. `nix flake update` を実行する（`nix flake update nixpkgs home-manager` のように絞ることもできます。その場合、`openspec` と `nix-claude-code` は更新されません）
2. `flake.lock` の差分を確認する
3. 適用前にビルドして、評価時の警告（Home Manager の非推奨オプションや版の不一致など）が出ていないか確認する

   ```sh
   nix build "path:.#homeConfigurations.default.activationPackage" --no-link --no-eval-cache
   ```

   `--no-eval-cache` を付けないと、同じ内容で2回目以降に実行したときに警告が表示されません。

   Home Manager の変更点は、適用前に次のコマンドで確認できます（この構成では `--flake` の指定が必要です）。

   ```sh
   home-manager news --flake "path:.#default"
   ```

4. `bash ./install.sh` を実行する

うまく動かなくなったときは、`flake.lock` を戻して適用し直します（更新をコミットしたあとなら、そのコミットを revert します）。

```sh
git restore --source=HEAD --staged --worktree flake.lock
bash ./install.sh
```
