---
type: tool_order
before:
  tool: Agent
  input_match: '[Rr]eview'
after:
  tool: Write
  input_match: '"file_path"\s*:\s*"[^"]*(gates|GATES|plan|PLAN|spec|SPEC|schedule|SCHEDULE|timeline|TIMELINE)[^"/]*\.md"'
---
