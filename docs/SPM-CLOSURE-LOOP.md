# S/PM closure tracking extension

This importable workflow is an extension for the original n8n hourly follow-up lane. It does not replace the existing s-orchestrator-hourly.json routing workflow. It reads a scoped closure tab in the existing command workbook configured through ASSISTANT_CONTROL_SHEET_ID and optional SPM_CLOSURE_SHEET_TAB; do not commit the workbook ID or credentials.

- One hourly schedule checks every open row, matches by exact Task ID, and writes only tracker fields.
- A receipt must be independently verified against its actual task deliverable, exact task ID, receipt ID, source URL, observed UTC and verifier. A status of accepted or a URL alone cannot release a task. Released tasks are skipped.
- Unverified rows remain due for reconciling with the original agent. No automated resend, publication, purchase, account change or provider invocation. Existing routing and explicit approval requirements stay in the original workflow. On an unknown dispatch outcome, reconcile the actual effect before retrying.
- Dependent items remain held; once the prerequisite deliverable is accepted, authorized scheduler operation may set their source state to Open.
- The workflow is exported inactive; import/bind to the existing private runtime, reuse the already scoped Sheets credential, independently read back an actual scheduled run. Do not activate a second scheduler or overwrite the existing production workflow. No live execution is implied by this source.
- This is not a software test or test-only workflow; it is the operational status reconciler. Source definitions for individual private items are kept in the private Fleet project.
