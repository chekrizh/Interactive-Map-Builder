# Evals

Test cases for [`claude plugin eval`](https://code.claude.com/docs/en/plugin-evals). They answer one question: does a change to the skills still produce a correct map? Every grader checks the result, not how the agent got there.

| Case | What it checks | Cost of one run |
|---|---|---|
| `maps-repo-with-extra-check` | A full map of [linkding](https://github.com/sissbruecker/linkding) with the extra check: the page renders against the checkout, the claims are listed and logged with a summary, no claim found wrong is left, and the map shows the task queue and the archiving services. | about 25 minutes |
| `quick-map-without-check` | A quick map of [whoogle-search](https://github.com/benbusby/whoogle-search) when the user turns the check down: the page renders against the checkout, no extra check runs, and the map shows Google search and Tor. | about 10 minutes |
| `no-map-for-a-quick-question` | A short question about a repository: no map skill runs, no page is built, and the answer names the right file. | under a minute |

Each case checks out its repository at a fixed commit with `checkout.sh`.

Run them from the repository root:

```bash
claude plugin eval plugins/interactive-map --scaffold --allow-tools Bash Write Edit --ablation none
```

- `--scaffold` lets `checkout.sh` clone the repository; it needs network access.
- `--allow-tools Bash Write Edit` lets the agent run `render.py` and write the map. Bash runs in Claude Code's sandbox, which needs `bubblewrap` and `socat` on Linux.
- `--ablation none` skips the run without the plugin, which would only show that no map gets built.
- `--case quick-map-without-check` or `--tag quick` runs part of the suite.

Results go to `evals/results/`, which git ignores.
