# Buffett List

Finish your N most important ideas before starting anything else.

## Development

With Docker running:

    docker compose up                                    # http://localhost:3000
    docker compose run --rm -e RAILS_ENV=test web sh -c "bundle install && bin/rails db:prepare test"
    docker compose run --rm web sh -c "bundle install && bin/rubocop"

## Deployment

Render builds the `Dockerfile` as described in `render.yaml`, and deploys
`master` only after CI passes. `DATABASE_URL` is entered in Render and is the
connection string of Supabase's session pooler.
