# Philosophy Quotes (Rails 8)

A Ruby on Rails 8 web app for collecting, browsing and sharing quotes from philosophers.

## Features

- Browse quotes, philosophers and categories, and search public quotes by category
- Sign up and sign in with secure passwords (`has_secure_password`)
- Admin dashboard (manage users, philosophers, categories and quotes) and user dashboard ("your quotes")
- Public or private visibility per quote, with 1–3 categories per quote
- User status management (Active / Suspended / Banned)
- SQLite in development; Dockerfile and Kamal config for deployment

## Requirements

- Ruby 3.4.5 (see `.ruby-version`)
- Bundler
- SQLite 3

## Setup

```bash
bundle install
bin/rails credentials:edit   # creates config/master.key + config/credentials.yml.enc for your copy
bin/rails db:setup           # creates the database, loads the schema and the demo seed data
bin/rails server
```

Then open http://localhost:3000.

`config/master.key` is never committed. If you cloned this repository, delete
`config/credentials.yml.enc` and run `bin/rails credentials:edit` to generate your own key and credentials.

### Demo accounts (local development only)

| Email | Role | Password |
|-------|------|----------|
| `admin@example.com` | Admin | `demo-password` |
| `reader@example.com` | User | `demo-password` |
| `suspended@example.com` | Suspended user (sign-in is blocked) | `demo-password` |

These are fictional accounts defined in `db/seeds.rb`.

## Tests

```bash
bin/rails test
```

## Project structure

| Path | Contents |
|------|----------|
| `app/models` | `User`, `Quote`, `Philosopher`, `Category`, `QuoteCategory` |
| `app/controllers` | CRUD controllers, plus `sessions` (login), `home` (dashboards) and `search` |
| `config/routes.rb` | Public pages, auth, dashboards and RESTful resources |
| `db/schema.rb`, `db/seeds.rb` | Database schema and demo data |

## Author

Abinayan Krishnamoorthy
