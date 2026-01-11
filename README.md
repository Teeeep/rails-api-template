# Rails API Template

Minimal Rails 8 API starter with PostgreSQL, ready for cloning.

## What's Included

- **Rails 8.1** (API-only mode)
- **PostgreSQL** database
- **Solid Cache & Solid Queue** - Rails 8 database-backed cache and job queue
- **RSpec** - testing
- **RuboCop** - linting (with rails and rspec plugins)
- **Brakeman** - security scanning
- **Docker** - containerized deployment
- **Woodpecker CI** - test, lint, and security scan pipeline

## What's Not Included

Intentionally minimal - no Action Mailer, Active Storage, Action Cable, Hotwire, or other extras.

## Usage

### Clone for a new project

```bash
git clone git@github.com:YOUR_USERNAME/rails-api-template.git my-new-api
cd my-new-api
rm -rf .git
git init
```

### Setup

```bash
bin/setup
```

### Run

```bash
bin/rails server    # start server
bin/jobs            # background jobs
```

### Test & Lint

```bash
bundle exec rspec           # tests
bundle exec rubocop         # lint
bundle exec rubocop -a      # lint + auto-fix
bundle exec brakeman        # security scan
```

### Docker

```bash
docker build -t my-api .
docker run -p 3000:3000 -e DATABASE_URL=postgres://... my-api
```

## Health Check

`GET /up` - returns 200 when the app is running.
