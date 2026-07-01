# ML Compression and Runtime Research Playbook

Use this reference for model compression, pruning, quantization, distillation, runtime acceleration, GPU/HPC search, Gemma/E2B/E4B-style candidate comparison, benchmark harnesses, or public performance claims.

## Evidence Discipline

- Separate facts into: repo-confirmed, run-confirmed, public-but-unverified, and speculation. Do not merge them in the same conclusion.
- Treat exact paths, commit SHAs, model IDs, harness commands, hardware, and baseline labels as part of the result. If they are missing, the result is incomplete.
- Prefer same-workspace comparisons for runtime claims. Same model family on different hardware, harnesses, token settings, or loaders is context, not a decisive comparison.
- State the exact baseline before judging a candidate. If multiple baselines exist, compare separately and avoid broad "better than baseline" wording.
- Verify live long-running jobs from multiple signals: process tree, child processes, GPU load, result-file growth, log freshness, and summary artifacts. GPU utilization alone is not enough.

## Public Claim Gate

Before making or shipping a public claim for a compressed model, require all applicable gates to pass:

- Artifact or physical size reduction meets the declared threshold.
- Quality degradation is inside the declared tolerance on the same evaluation suite.
- Stream-loaded compressed runtime is faster than the baseline on the same hardware and harness.
- Tool-calling or task-specific behavior does not regress materially.
- The claim cites exact baselines, paths or artifact IDs, hardware, command lines, and date of run.

If any gate is missing, blocked, or mixed across baselines, report the claim as blocked. Do not soften it into "mostly validated."

## Metrics That Matter

Track enough metrics to explain tradeoffs, not only a single score:

- Parameters, logical size, physical size, peak VRAM, peak CPU RAM, disk reads, and load time.
- Prefill TPS, decode TPS, first-token latency, p50/p95/p99 inter-token latency, and run-to-run variance.
- Quality suite deltas, task-specific regressions, tool-calling scores, and calibration or perplexity when relevant.
- Loader coverage: missing, extra, aliased, quantized, dequantized, and tied tensors.
- Kernel/backend proof: do not trust an environment variable unless logs or traces prove the backend actually engaged.

## Experiment Loop Rules

- Split low-risk runtime-only work from semantic changes. Runtime-only work should preserve token IDs and outputs within the expected numerical tolerance.
- Gate custom kernels behind shape and backend support checks before spending iterations on implementation.
- Use actual generated tokens for throughput. If fixed-length timing is required, make EOS behavior explicit and record it.
- Record cold and warm paths separately. A load-time improvement does not prove decode throughput improved.
- Keep one candidate change per iteration and preserve enough metadata to resume or reject it later.
- Define rollback triggers before running: token drift, p95 latency regression, OOM, compile/load overhead that does not amortize, quality regression, or tool-calling regression.

## Search and Candidate Management

- For Optuna or NSGA-II style constrained search, every trial path must emit the same constraint-vector shape, including skipped duplicates and failed trials.
- Preserve frontier, active, near-frontier, resume metadata, logs, study DBs, Pareto summaries, and final candidate artifacts during cleanup.
- Treat compile success and runtime success as separate states. A candidate that compiles but fails deployment is not viable.
- Prefer candidate reports that include: label, parent, genome/edit summary, exact artifact path, metrics, failure mode, and next recommended action.

## Failure Patterns

- Throughput inflated by dividing by requested tokens instead of actual generated tokens.
- Loader coverage falsely failing on tied aliases such as `lm_head.weight` when shared storage was copied correctly.
- Runtime claim based on a materialized checkpoint while production uses a stream-loaded path.
- Mixed E2B/E4B baselines causing overbroad superiority claims.
- Long H200/GPU job declared healthy from GPU load while `runs.jsonl`, screen logs, or Pareto files are stale.
- FlashInfer or another backend silently falling back to Triton/default attention.
- Candidate cleanup deleting bulky checkpoints without preserving enough metadata to reconstruct why they were rejected.

## Output Expectations

For compression/runtime tasks, final summaries should include:

- The exact claim status: passed, blocked, partial, or exploratory.
- Baseline table with hardware, loader, command, and artifact path.
- Candidate table with size, quality, runtime, task behavior, and evidence path.
- Clear distinction between validated facts and next experiments.
- The next command to run only when it is safe, bounded, and backed by the evidence above.
