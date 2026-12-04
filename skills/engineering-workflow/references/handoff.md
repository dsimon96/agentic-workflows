# Engineering handoff

Use a short message if the run stays in chat. For a pause that may outlive the conversation, put these fields in one user-visible Markdown checkpoint, preferably in the existing brief or plan when appropriate. Link to the checkpoint when pausing. A stage invoked alone can return the same fields in chat.

| Field | Record |
| --- | --- |
| Endpoint and scope | Requested deliverable, permitted edits and any authorization for commits, publication or deployment |
| Behavior and evidence | Acceptance examples, observed results, and links to useful artifacts |
| Decisions | Open or settled, recommendation, the user’s choice, rationale and what would reopen it |
| Plan and review | Plan path and snapshot identifier, required scope, status, provider and review mode, reviewed snapshot, findings and dispositions |
| Coordination | Explicit stage and whole-task limits, their units and usage where known, and any blocked capability |
| Next action | Next eligible step, any pending user go-ahead, and the artifact or revision it applies to |

On resume, read the referenced artifacts. Check the basis of any decision or review before reusing it. A recorded recommendation or ready status leaves the next stage pending until the user gives the go-ahead. Identify the snapshot with a commit and path for committed files, or a content digest or retained copy for changed documents. A path by itself cannot identify a snapshot.

For required review, record **pending** until the expected reviewer and scope have completed on the relevant plan with material findings resolved or accepted by the decision owner. Refresh the affected required review when reviewed substance changes. For editorial edits, record both snapshot identifiers and use the diff to verify the review still applies. If this cannot be established, treat the required review as pending. A staffing change alone does not invalidate review.

Example checkpoint when an approved import-retry plan is ready but the host can only fork with inherited history:

- Endpoint is an independently reviewed retry plan. Implementation is outside this request.
- Direction is transactional progress, chosen by the user. Replay after a partial commit is the acceptance example.
- Review is pending for the current snapshot. The host needs a fresh context for EGM comprehension.
- The user asked to review this snapshot. The next action is to run the required review when fresh context becomes available.
