---
name: review-plan
description: Prepare or review a selected engineering plan using Google EGM’s installed review skill. Use for a fresh handoff check, design critique or implementation readiness review.
---

# Review the plan

Drafting and reviewing are separate actions. Draft when the user asks you to formulate a plan for their selected direction, then present the draft and wait for them to start review. A direct request to review a supplied draft authorizes that review. For a local plan, write down the behavior, consequential decisions, implementation steps and acceptance checks. Use a single Implementation Plan heading so EGM can identify the boundary. Invoke Matt Pocock’s `to-spec` when publication to the configured issue tracker is within scope. Its workflow publishes the specification. Pause before developing a selected plan that depends on an open user-owned choice.

For a plan handoff, start with one fresh EGM comprehension pass. Invoke Google’s installed `egm-review` using its current comprehension mode (stage 6 in versions with numbered stages). Pass the document and empty additional context. Stop after the selected stage unless more review is in scope. For design risk or implementation readiness, use the corresponding upstream mode with the required baseline. Let the installed provider handle reviewer prompts and reports. A fresh context excludes the drafting conversation, author-only rationale and prior verdicts. If the host cannot provide that context, record required review as pending. Skip optional review for a small change with direct acceptance evidence.

Match the report to the reviewed plan snapshot and state whether the required review is complete or pending. Resolve findings against evidence and return to the decision owner if findings change a settled tradeoff. Refresh affected review when substance changes. Carry editorial changes forward only when a diff establishes equivalent reviewed substance. Return the plan, findings, snapshot, status and remaining decisions. Give the user the next options, such as revising the plan, asking for another review or authorizing implementation. Wait for their choice. A standalone review ends with this handoff.
