# Findings

Noticed but not part of the current task. Do not fix these unless one becomes
the task in `next.md`. No security problems here; tell me in chat.

- `Account#commit_to([])` makes an empty list, and the account can't make
  another. The rule of one to five commitments should prevent this.
  Nothing stops it from taking six ideas either.
- `commit_to` is the only guard against adding to a list. Code that calls
  `list.commitments.create!` directly can still add one.
