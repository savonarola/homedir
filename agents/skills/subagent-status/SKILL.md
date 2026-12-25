---
name: subagent-status
description: Check status, progress, output or blockers of a subagent or any other OpenCode session by session ID.
---

Use `opencode api` through the shell. It handles server discovery and auth. `$OPENCODE_SESSION_ID` is the current session.

- Running sessions: `opencode api session.active`. A session missing from the result is idle.
- Session details: `opencode api session.get --param sessionID=<id>`. It returns `agent`, `cost`, `tokens` and `time.{busy,idle}`.
- Latest output: `opencode api session.message.list --param sessionID=<id> --param type=assistant --param order=desc --param limit=1`.
- Blockers: `session.permission.list` and `session.form.list` with `--param sessionID=<id>`.
- Unprocessed input: `session.inbox.list --param sessionID=<id>`.
- Children: `opencode api get "/api/session?parentID=$OPENCODE_SESSION_ID"`. Put `parentID` in the URL. `--param parentID` has no effect.
- Event log: `GET /api/experimental/session/<id>/log`. Add `follow=true` to stream it. A streaming call blocks.
- Other endpoints: `opencode api get /openapi.json`.

Do not call `experimental.session.wait` or poll unless the user asks you to wait.
