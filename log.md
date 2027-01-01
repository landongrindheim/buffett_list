# Log

One row per task. This is how I judge whether working this way is worth it.

| Date | Task | Result | Usage | My corrections | What the checks missed |
|---|---|---|---|---|---|
| 2026-12-28 | Prove the path from a task to the live site | Live, showing the merged commit and a reachable database; deploy waited for CI. Needed #47 and a boot fix, #48 | | Run on Ruby 4.1 | The production image could not boot: the local check used a checkout that already had `tmp/`, and CI never built the image. Database errors were not logged |
| 2026-12-28 | Log why the database is unreachable | Checked locally and opened for review; not yet seen in Render's logs | | | |
| 2026-12-28 | Move the default branch to main | Checked locally and opened for review; deploy from main not yet seen | | | |
| 2026-12-31 | Record the product direction | `product.md` added and answered decisions removed from `next.md`; opened for review | | | |
| 2027-01-01 | A list takes no new commitments | Checked locally and opened for review; no page uses it and the tables are not on Supabase yet | | | |
| 2027-01-01 | Run migrations on deploy | Checked locally and opened for review; not yet run on Render or Supabase | | | |
| 2027-01-01 | Capture ideas | Checked locally and opened for review; not yet run on Render or Supabase, or opened in a real browser | | | |
