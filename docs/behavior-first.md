# Behavior before polish

A clean-room demo must show a working user task, not a matching palette. Compare changed state after each action. Never claim product equivalence from build status or from a sample flow.

## Reproduce the task-list slice

Use a disposable demo workspace only. The observer enters two tasks, changes state and clears completed items. Install the optional Python Playwright package and Chromium (`python -m playwright install chromium` or pass `--browser /path/to/chromium`). Use a fresh output directory and contract name. From this checkout:

```sh
blood build -o bloodcraft
python tools/task_flow.py observe https://demo.playwright.dev/todomvc/ run.tasks.json
./bloodcraft craft run.tasks.json app
./app/craftedbloodapp serve 18468
```

In another terminal, from the same directory:

```sh
python tools/task_flow.py verify http://127.0.0.1:18468/ run.tasks.json
python tools/task_flow.py verify http://127.0.0.1:18468/ run.tasks.json --width 390
```

The observer reads visible task names and accessible checkbox states. It exports only a schema and ordered action/state pairs, not source, assets, entered names or a target URL. The generator matches one supported trace against an independently written task-list recipe. Unknown `.tasks.json` traces fail before generation. Ordinary URL and file inputs remain separate; passing a URL alone does not run this observer. The local executable serves a browser UI with localStorage, not a native widget toolkit. Use the same origin to retain data.

`ok` reports build pipeline success, not equivalence. `behavior_status` stays `recipe_pending_replay` for this recipe. The separate replay uses new task names, a new context and local requests only. Compare two adds, toggle, active/completed/all views, reload, clear completed and another reload. No edit, bulk action, visual fidelity or full accessibility claim. The proof covers these visible states, not all implementations of a task app. A trace is not proof of its provenance.
