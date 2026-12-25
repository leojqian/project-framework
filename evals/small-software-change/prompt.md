---
max_turns: 30
timeout_seconds: 600
allowed_tools: [Read, Write, Edit, Glob, Grep, Bash, Skill]
disallowed_tools: [WebSearch, WebFetch]
---

`slugify("Hello   World")` returns `hello---world`; it should be `hello-world`. Can you fix it?
