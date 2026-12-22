# Assistant Control hourly workflow

Canonical definition: `workflows/s-orchestrator-hourly.json`.
PR #4 routing, decisions, archive, silent hold and operative status write-back
are consolidated with main S-OS invocation transport. Each run drives the source
row Status: In Progress after dispatch, Blocked while awaiting a decision or a
delivery failure, Archived when the task is obsolete.

See `docs/HOURLY-ACCEPTANCE.md` for private bindings, approval/receipt contracts,
controlled manual and scheduled acceptance, independent sheet read-back and
recovery. The source remains inactive; CI does not prove scheduled execution.
