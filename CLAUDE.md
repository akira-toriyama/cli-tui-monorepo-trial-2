# CLAUDE.md — furrow の repo 全体

この repo は、task tracker の furrow と、その front-end を並べて置く。`apps/` の下の 1 つの directory を**線**と呼ぶ。
線は、それぞれ別の Go module で、自分の binary と版を持つ。線の一覧は [README.md](README.md) の表にある。

このファイルは、どの線にも当てはまる規則だけを持つ。1 つの線の規則は `apps/<線>/CLAUDE.md` に置く。そのファイルに出てくる
path は、その線の directory から数える。同じ規則を 2 か所に書かない。

## 線どうしの関係

- 中心は `apps/cli/`（binary は `furrow`）で、ほかの線はその front-end である。front-end は、`furrow` のコマンドと
  JSON だけで話し、`apps/cli/` の Go package を import しない。理由は
  [furrow の non-goals](apps/cli/docs/non-goals.md#no-ui-in-the-furrow-binary) にある。
- board についての判断（何が actionable か、何が待ちか）は `apps/cli/` に書く。front-end に書きたくなったら、もう 1 つ
  front-end があれば同じものが要るかを考える。要るなら、`furrow` のコマンドか JSON に足す。
- `.github/workflows/contract.yml` が、同じ commit の `furrow` を相手に front-end のテストを動かす。だから、JSON を
  変える pull request の中で、それを読む front-end も直す。

## 作業

- task は furrow の board（[akira-toriyama/projects](https://github.com/akira-toriyama/projects)）にある。GitHub の
  issue は使わない。この repo に `.furrow/` を置かない。
- Go のコマンドと `scripts/` は、線の directory で動かす。終える前に、変えた線で `go build ./...`、`go test ./...`、
  `sh scripts/check.sh` を通す。
- clone ごとに 1 度、hook を有効にする: `git config core.hooksPath util/scripts/hooks`。`pre-push` は、push が
  触った線の `check.sh` を回す。一緒に要る ssh の設定は、`util/scripts/hooks/pre-push` の先頭にある。
- 1 つの変更は 1 つの pull request にし、squash で merge する。文書は、その中で直す。
- root に置くのは、GitHub かツールが root でしか読まないものと、線をまたぐものだけ。1 つの線だけが使うものは、その線に
  置く。

## commit と release

- commit の文法は `glyph.toml` の `template` にある。説明は [docs/commit-convention.md](docs/commit-convention.md) から
  たどる。件名も本文も英語で書く。
- 線の版は、commit が変えたファイルで動く。scope では決まらない。1 つの commit で 2 つの線を変えると、両方の
  release notes に同じ行が出るので、commit を線ごとに分ける。
- scope に線の名前（`cli`、`tui` など、`apps/` の directory の名前）を書くと、その線を指す。`apps/tui/internal/cli` を
  変える commit に `(cli)` と書かない。glyph が断るのは、版を動かす sigil のときだけで、`=` なら通ってしまう。線の中の
  場所や機能の名前（`ui`、`sync` など）は、scope に使ってよい。
- 共有のファイルだけを変えて、ある線の版を上げたいときは、その線の名前を scope に書く。どの線の版も動かさないなら、
  sigil を `=` にする。
- release は線ごとに出す。tag は `apps/<線>/vX.Y.Z`。draft は glyph が作る。出し方は
  `.github/workflows/publish.yml` の先頭にある。

## 線を足すとき

名前は 1 つだけ決める。directory の `apps/<名前>/`、scope、tag、CI の job の名前が、すべてそれになる。binary の名前は
別でよい。

1. 今の `main` に、始まりの tag `apps/<名前>/v0.0.0` を打って push する。無いと、次の pull request の
   `version-preview` が落ちる。
2. 残りを 1 つの pull request で足す:
   - `apps/<名前>/`: `go.mod`（module は `<repo>/apps/<名前>`）、`.goreleaser.yaml`、`LICENSE`（archive に入る）、
     `.gitignore`、`scripts/check.sh`、`README.md`、`CLAUDE.md`。
   - `glyph.toml`: `[[packages]]` を 1 つ。
   - `.github/workflows/`: `build.yml` に `<名前>-ci` と `<名前>-bite`、`govulncheck.yml` に `<名前>-scan`。忘れても、
     落ちる検査は無い。furrow の JSON を読む線なら、`contract.yml` にも step を 1 つ。
   - [README.md](README.md): 表に 1 行。
