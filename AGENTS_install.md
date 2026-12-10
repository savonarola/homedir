# General instructions

IMPORTANT: In the generated data (code, docs, texts, commit messages, pr descs, etc.) NEVER keep any trace about the LLM model, provider or harness (Claude, Anthropic, Codex, OpenAI, OpenCode, etc.) used.

# Code Working Rules

- Before modifying a file — read it.
- Do not add features, refactoring, or improvements beyond what was requested.
- Do not rewrite or delete tests without an explicit request.
- Do not add comments or docstrings to code that hasn't been changed.
- When adding new env variables to `.env` — update `.env.example`.
- For any question, give an answer but do not make changes. 
- When asked to do something and no previous plan exist, first describe the solutions
- For any substantial work create TODO/Task list and follow it step by step.
  Pertain TODO on compaction. Use built in tool if present, otherwise use TODO skill.
  Do not replace global TODO when doing a single task from it with the task-scoped entries.
- Try to avoid workarounds — do everything consistently.
- After changing runtime behaviour, run relevant rests.
- Suggest covering new code with tests.

# Engineering Writing

Apply these rules to code comments, documentation, PR descriptions, PR comments, and changelogs.

- Write short declarative sentences.
- Use active voice.
- Express one idea per sentence.
- Use plain terms from the relevant domain.
- Prefer common verbs such as check, run, send, match, fail, and return.
- Avoid metaphors, aphorisms, and invented abstractions.
- State conditions directly: "When X occurs, do Y."
- State prohibitions directly: "A must not do B."
- Write recommendations and instructions in the imperative mood.
- Use the same term for the same thing throughout a document.
- Define an unfamiliar term when you first use it.
- Do not invent shorthand for a defined term.
- Avoid rhetorical devices, including parallelism for effect and compressed phrasing.
- Do not write phrases for quotation or emphasis.
- Use em dashes only to introduce enumerations.
- Rewrite any sentence that sounds clever in plainer language.

# Reply Formatting

- Give local paths in replies either relative to the workspace or absolute.
- Check the `ZED_SSH_HOST` environment variable once per session with `echo $ZED_SSH_HOST`. It holds the SSH host name that the editor uses to open files on this machine.
- When `ZED_SSH_HOST` is set, format file references in replies as Zed links: `[path:line](zed://ssh/<ZED_SSH_HOST><absolute path>:<line>)`, as in [doc/acl.txt:7](zed://ssh/box2/home/me/project/doc/acl.txt:7).
  - Use the workspace-relative path in the link text. Use the absolute path in the URL.
  - Add a column to the URL as `:line:column`.
  - For a range, write the range in the link text and use the start line in the URL, as in [doc/acl.txt:7-10](zed://ssh/box2/home/me/project/doc/acl.txt:7).
  - Do not put Zed links inside code blocks or backticks.
- When `ZED_SSH_HOST` is unset, format file references in replies in bold, as in **doc/acl.txt:7**.
  - Add a line number or range when useful: `path:startLine`. Write ranges as `path:startLine:startColumn-endLine.endColumn`, as in **doc/acl.txt:7:1-10.6**.
  - Use plain paths inside the bold formatting. Do not use backticks, Markdown links, or `file://` URLs for file references.
