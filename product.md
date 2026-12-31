# Product ideas

Direction, not a spec or a task list. `next.md` says what to build now.

## Names
- **Idea**: something you might do.
- **Commitment**: an idea you've promised to finish before starting anything
  else.
- **List**: the commitments you made together. It is finished when they are all
  done.

You capture an idea, commit to it, and mark the commitment done. Ideas are not
on a list until you commit to them.

## Ideas
- Anyone with an account can use it. Sign-in is through SSO, likely GitHub
  and Google.
- You can always capture an idea.
- With no unfinished list, every idea is visible and can be sorted, edited and
  deleted.
- A button, with a confirm dialog, commits to the top ideas together and makes
  the list. After that, its commitments and their order are settled.
- A list holds up to five commitments, for now. You can commit to fewer.
- A list never takes a new commitment, even with fewer than five.
- An account has at most one unfinished list.
- While a list is unfinished, only its commitments are readable and actionable.
  A new idea is received but can't be started: it disappears from view, with a
  message saying it was received.
- When the list is finished, all hidden ideas return, including those received
  in the meantime. You can then make a new list.
- No way out early. An emergency "break glass" might come later, but preventing
  it matters more.
- A commitment's wording is locked. Its notes stay editable.
- Only a commitment can be done, never an idea.
- Commitments can be done in any order. Sorting decides which ideas make the
  list.
- A commitment marked done can be marked not done.
- Done commitments stay on the list, grayed out and struck through. With four
  done and one left, you still see all five.
- Finished lists go to a read-only history.
- It is a to-do app with hard constraints.
- Maybe: each commitment has its own page, like a notebook, for information and
  notes.

## Open questions
- Can the last commitment be marked not done after it has finished the list?
  (Can wait. A confirm with no undo is one option.)
