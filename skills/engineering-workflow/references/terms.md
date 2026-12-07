# Workflow terms

- **Material**: changes behavior, a tradeoff, scope or acceptance. In interactive mode the user decides material choices and findings.
- **Required review**: a review the user requested or agreed to. It gates dependent work. Optional review gates nothing.
- **Pending**: a required review that does not yet cover the current revision, or whose material findings lack a disposition from their owner. Pause dependent work, continue independent work, and report why. A recommendation or verdict leaves a user decision pending.
- **Revision**: the exact plan or diff a review covered, named by commit and path, digest or retained snapshot. A substantive change makes affected review pending. For an editorial change, compare both snapshots to show the review still applies.
- **Full-auto**: explicit opt-in for bounded work. Scope from the request, ticket and repository, state assumptions, and decide within established behavior and permissions through the endpoint. Still surface material choices the brief leaves open. Each review stage gets one pass and one warranted follow-up unless the user sets a round budget.
- **Solo**: keeps optional work with the lead. Independent of full-auto. Does not waive required review.
- **Delivery scope**: what the user authorized the run to produce, such as a working-tree patch, commit, publication or deployment. Use an upstream skill that commits or publishes only inside it.
- **Fresh context**: a worker that starts without the lead's conversation, rationale or prior verdicts and gets only authorized inputs. Without it, required review is pending. Label an optional check in the lead's context as same-context.
