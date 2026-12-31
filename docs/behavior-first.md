# Behavior before polish (100% Pure Blood + Blood Browser)

A clean-room demo must show a working user task, not a matching palette. Compare changed state after each action. Never claim product equivalence from build status or from a sample flow.

## Reproduce the task-list slice (Zero Python, Zero Chromium)

Use a disposable demo workspace only. BloodCraft Anything drives **Blood Browser** natively from pure Blood (`behavior-observe` and `behavior-verify`) with zero Python and zero Chromium:

```sh
blood build -o blood-craft-anything
./blood-craft-anything behavior-observe https://demo.playwright.dev/todomvc/ run.tasks.json
./blood-craft-anything craft run.tasks.json app
./app/craftedbloodapp serve 18468
```

In another terminal, from the same directory:

```sh
./blood-craft-anything behavior-verify http://127.0.0.1:18468/ run.tasks.json
```

The observer reads visible task names and checkbox states. It exports only a schema and ordered action/state pairs, not source, assets, entered names, or target URLs. Unknown `.tasks.json` traces fail before generation.

`ok` reports build pipeline success, not equivalence. `behavior_status` stays `recipe_pending_replay` until `behavior-verify` passes on a loopback rebuild using fresh task names.
