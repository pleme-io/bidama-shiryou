# The bidama name ledger

Every bidama and level in this repository has a row here. Each row records the collision sweep that cleared the name.

| name | kanji | gloss | swept | verdict | note |
|---|---|---|---|---|---|
| `shiryou` | 資料 | materials: the bidamas for data a program declares and keeps; the namespace root of bidama-shiryou | 2026-11-09 | KEEP | Swept 2026-11-09 with `rg --no-ignore -w -i` over the pleme-io corpus, control `shikumi` 2129 files. `deeta` is a core bidama and `kiroku` is a repo, so both were rejected. `shiryou`: 0 files, 0 repo dirs, 0 org.yaml rows. |
| `toriyose` | 取り寄せ | fetching on order — what a frontend asks for and keeps. Its levels: `danpen` (断片, a fragment), `kyasshu` (キャッシュ, cache), `outou` (応答, a response) | 2026-11-05 | KEEP | Swept 2026-11-05 with `rg --no-ignore -w -i`: control `shikumi` 1703 files; `toriyose` and 取り寄せ 0 files outside blue, 0 repo dirs. The levels keep the sweeps of their own rows. |
| `shuusei` | 修正 | amendment — declared data amended without being edited: put a value at a dotted path, delete it, merge into it, upsert a list element by key, and amend a keyed set of objects (Kubernetes by `object_key`) by judged patch entries that are refused alone when the op is bad, the target is absent or a path was already taken | 2026-10-22 | KEEP | The plain noun for the subject (修正 = amendment, correction; also the word for a software patch). Swept 2026-10-22 with `rg --no-ignore -w -i` over the whole corpus, controls firing (`shikumi` 1836 files, `caixa` 138 dirs): `shuusei` 0 files, 0 repo dirs, 0 theory files, 0 `keywords.tlisp` rows; neighbours `shusei`, `shuuzen`, `shuuri`, `shuukei`, `shuusai` all 0; `shuugou` shares the `shuu` prefix and means "sets". **`tsugi` (継ぎ, a patch or mend) was the first choice and was rejected on the sweep:** its stem is the claimed `tsugime` (継ぎ目, the seam, its design), one syllable away and an adjacent sense, which is the confusable-neighbour trap `naming` records. Generic by design: Kubernetes is one keying function, so Flux values and Terraform JSON are amended by the same calls. |
| `happa` | 葉っぱ | leaf — a template's leaves as pure decisions: each address's leaf key, fat or leaf, the split joined along references with its BLAKE3 multiset bijection, leaf object names, input digests and the changed leaves, the leaf graph (a cycle refused by name), blocked upstreams, the §9 caps as kousei entries, admit under caps, drift spread by hash, admission, the ratchet, one leaf's health and the parent's partial state; the operator embeds it with every host effect refused. Since 2026-10-29 also a leaf's declaration: resource, data and output parts, `ref`, `body` (Terraform JSON with `required_providers` derived, a duplicate address or unknown provider refused alone), `aws_credentials`, `leaf` (`dialect: json`, the house defaults), `state` and `manifests` | 2026-10-28 | KEEP | Named in pangea-operator `docs/LEAVES.md` §11 (sweep 2026-10-27: 0 hits, controls `shikumi` 1,793 files, `caixa` 138 dirs). Swept again 2026-10-28 with `rg --no-ignore -w -i` (control `shikumi` 1,792 files, `caixa` 138 dirs): `happa` only in LEAVES.md and its design, which name this bidama; 0 repo dirs, 0 theory files, 0 `keywords.tlisp` rows; near `hapa` 1 (a PNG caixa's prose, no claim), `happu` 0. First consumer of `gurafu`. The declaration words (2026-10-29, pangea-architectures `docs/ESTATE-BIDAMAS.md`) join this bidama under the same name; nothing new was minted. |
| `happa/sekkeizu` | 設計図 | blueprint — a leaf's Terraform JSON body as values: resource, data, output, variable, locals and provider parts, typed references (`attr`, `var`, `local`), meta-arguments (`lifecycle`, `depends_on`, a provider part under `provider:`), `body` with every refusal scoped to its part, and `guard`/`guards` | 2026-12-01 | KEEP | Swept 2026-12-01 with `rg --no-ignore -i -w` over the pleme-io tree, control `happa` 69 files: `sekkeizu` only in this level and the plan that names it, 0 repos, no ledger row. A level of happa: the body words moved down from happa with `legacy_names` bridges. |

## Moved names

Definitions moved to one home instead of being copied: each level's `legacy_names(since, [[old, "home::new"], …])` is the source, and keeps the old name resolving as a bridge until its next minor version. The row came here from blue's `bidamas/NAMES.md` with happa itself.

| bidama | old | new | since |
|---|---|---|---|
| `shiryou/happa` | `text_of` | `moji::text_of` | 0.1.1 |
| `shiryou/happa` | `resource` | `shiryou::happa::sekkeizu::resource` | 0.1.1 |
| `shiryou/happa` | `data` | `shiryou::happa::sekkeizu::data` | 0.1.1 |
| `shiryou/happa` | `output` | `shiryou::happa::sekkeizu::output` | 0.1.1 |
| `shiryou/happa` | `ref` | `shiryou::happa::sekkeizu::ref` | 0.1.1 |
| `shiryou/happa` | `body` | `shiryou::happa::sekkeizu::body` | 0.1.1 |
| `shiryou/happa` | `provider_sources` | `shiryou::happa::sekkeizu::provider_sources` | 0.1.1 |
| `shiryou/happa` | `provider_of` | `shiryou::happa::sekkeizu::provider_of` | 0.1.1 |
| `shiryou/happa` | `placed` | `shiryou::happa::sekkeizu::placed` | 0.1.1 |
| `shiryou/happa` | `part_whys` | `shiryou::happa::sekkeizu::part_whys` | 0.1.1 |
