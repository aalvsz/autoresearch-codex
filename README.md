# Autoresearch Codex

Codex-native Autoresearch skill: bounded autonomous iteration with mechanical verification, regression gates, evidence logs, and an ML compression/runtime research playbook.

This is a new standalone Codex skill repository, not a fork layout. It is adapted from Udit Goenka's MIT-licensed Autoresearch project and inspired by Karpathy's autoresearch pattern: define a goal, constrain scope, verify mechanically, keep what improves, discard what regresses.

## What Is Included

- `skills/autoresearch/`: the installable Codex skill.
- `skills/autoresearch/scripts/orchestrate.sh`: deterministic routing and safety screening for orchestration.
- `skills/autoresearch/scripts/score-regression.sh`: regression verdict scoring for `regression` runs.
- `skills/autoresearch/references/ml-compression-research.md`: evidence discipline for compression, quantization, pruning, runtime, GPU/HPC, and benchmark-claim work.
- `scripts/install.sh`: copies the skill into `${CODEX_HOME:-~/.codex}/skills/autoresearch`.
- `scripts/validate.sh`: local validation for skill metadata and bundled script smoke tests.

Only the Codex skill package and its supporting scripts are carried in this repo.

## Install

```bash
git clone https://github.com/aalvsz/autoresearch-codex.git
cd autoresearch-codex
./scripts/install.sh
```

Then invoke from Codex:

```text
$autoresearch plan
Goal: Improve the benchmark without regressing correctness
```

## Commands

| Command | Purpose |
|---|---|
| `$autoresearch` | Metric loop: modify -> verify -> keep/discard |
| `$autoresearch plan` | Turn a goal into Scope, Metric, Direction, Verify, Guard |
| `$autoresearch debug` | Hypothesis-driven bug hunt |
| `$autoresearch fix` | Reduce test/type/lint/build errors one focused fix at a time |
| `$autoresearch regression` | Baseline-vs-candidate stability gate |
| `$autoresearch evals` | Analyze result TSVs for trends, plateaus, and regressions |
| `$autoresearch security` | STRIDE/OWASP audit |
| `$autoresearch ship` | Checklist, dry-run, verify, and log before shipping |
| `$autoresearch scenario` | Generate edge cases and failure scenarios |
| `$autoresearch predict` | Multi-persona pre-mortem |
| `$autoresearch reason` | Adversarial refinement for subjective decisions |
| `$autoresearch probe` | Requirements interrogation |
| `$autoresearch learn` | Codebase documentation pass |
| `$autoresearch improve` | Research improvement opportunities and PRDs |

## ML Compression Improvements

The skill includes a compression/runtime playbook based on practical Gemma E2B/E4B-style work:

- Separate repo-confirmed, run-confirmed, public-but-unverified, and speculative claims.
- Require exact baselines, paths, hardware, commands, dates, and artifact IDs.
- Block public claims unless size, quality, stream-loaded runtime, and tool-calling gates all pass.
- Use actual generated tokens for throughput and make EOS behavior explicit.
- Validate stream-loaded paths, tied tensor aliases, backend engagement, and same-hardware comparisons.
- Treat compile success and runtime success separately.
- Preserve frontier, active, near-frontier, logs, study DBs, Pareto summaries, and resume metadata during cleanup.
- Keep low-risk runtime-only work separate from semantic/model-output-changing changes.

## Validate

```bash
./scripts/validate.sh
```

The validator checks Codex skill frontmatter, bundled script smoke tests, regression rubric scoring, and stale upstream layout references.

## Attribution

This repo is a Codex-native adaptation of ideas and command protocols from:

- Udit Goenka's Autoresearch: https://github.com/uditgoenka/autoresearch
- Andrej Karpathy's autoresearch: https://github.com/karpathy/autoresearch

The original Autoresearch code is MIT licensed. This repository keeps the MIT license and attribution.
