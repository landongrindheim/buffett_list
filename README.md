# Buffett List

Finish your N most important ideas before starting anything else.

## Development

With Docker running:

    docker compose up                                    # http://localhost:3000
    docker compose run --rm -e RAILS_ENV=test web sh -c "bundle install && bin/rails db:prepare test"
    docker compose run --rm web sh -c "bundle install && bin/rubocop"

## Deployment

Render builds the `Dockerfile` as described in `render.yaml`, and deploys
`main` only after CI passes. `DATABASE_URL` is entered in Render and is the
connection string of Supabase's session pooler.

The app runs pending migrations each time it starts, because Render's free plan
has no pre-deploy command. What follows from that:

- If a migration fails, the app does not start and Render keeps the previous
  version running. Fix the migration in a new PR.
- If Supabase is unreachable when the app starts or wakes, the site does not
  load. Render's logs say why.
- The previous version keeps running against the migrated database until the new
  one is ready. Remove or rename a table or column in two deploys: first stop
  using it, then change it.

On a paid plan, a pre-deploy command would run migrations once per deploy and
let the app start without the database.
