# Findings

Noticed but not part of the current task. Do not fix these unless one becomes
the task in `next.md`. No security problems here; tell me in chat.

- `List#commit_to` accepts no ideas, returning true without closing the list,
  and accepts more than five. The rule of one to five commitments should refuse
  both.
- `commit_to` is the only guard against adding to a list. Code that calls
  `list.commitments.create!` directly can still add one.
