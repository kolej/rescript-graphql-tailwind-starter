# Rabota - EU Job Board

Monorepo with ReScript + Relay frontend, Node.js + Apollo Server backend, and PostgreSQL database. Full CRUD on job offers.

## Tech Stack

**Frontend:** ReScript 12, React 19, Relay 20, Tailwind CSS 4, Vite

**Backend:** Node.js, Apollo Server 4, Express, PostgreSQL (pg)

**Infrastructure:** Docker Compose, hot reload in dev mode

## Project Structure

```
├── docker-compose.yml
├── frontend/
│   ├── Dockerfile
│   ├── package.json
│   ├── rescript.json
│   ├── relay.config.js
│   ├── schema.graphql
│   ├── vite.config.mjs
│   ├── index.html
│   ├── start.sh
│   └── src/
│       ├── App.res              # Page routing (Home, View, Create, Edit)
│       ├── Main.res             # React root
│       ├── RelayEnv.res         # Relay environment config
│       ├── main.css
│       └── components/
│           ├── Banner/          # Hero banner
│           ├── Header/          # Page header
│           ├── Footer/          # Page footer
│           ├── Offer/           # Offer card with View/Edit/Delete buttons
│           ├── OfferSection/    # Offer list + delete mutation
│           ├── OfferDetails/    # Single offer detail view
│           ├── OfferCreate/     # Create offer form
│           └── OfferEdit/       # Edit offer form
├── backend/
│   ├── Dockerfile
│   ├── package.json
│   └── src/
│       ├── index.js             # Apollo Server + Express
│       ├── db.js                # PostgreSQL connection pool
│       ├── schema.graphql       # GraphQL schema
│       └── resolvers.js         # CRUD resolvers
└── database/
    └── init.sql                 # Tables + seed data
```

## Quick Start

```bash
docker-compose up -d --build
```

Wait ~30s for compilation, then open:

- **Frontend:** http://localhost:3000
- **GraphQL Playground:** http://localhost:5277/graphql

## Services

| Service  | Port | Description                  |
| -------- | ---- | ---------------------------- |
| frontend | 3000 | Vite dev server              |
| backend  | 5277 | Apollo Server GraphQL API    |
| database | 5432 | PostgreSQL 16                |

## GraphQL API

### Queries

```graphql
offers: [Offer!]
offer(id: ID!): Offer
companies: [Company!]
categories: [Category!]
```

### Mutations

```graphql
createOffer(title: String!, companyId: ID!, categoryId: ID!): Offer!
updateOffer(id: ID!, title: String, companyId: ID, categoryId: ID): Offer!
deleteOffer(id: ID!): Boolean!
```

IDs are globally unique (prefixed with type, e.g. `offer_1`, `company_2`, `category_3`).

## Development

Source code is volume-mounted into containers for hot reload:

- **Backend:** Edit `backend/src/*.js` — nodemon restarts automatically
- **Frontend:** Edit `frontend/src/*.res` — ReScript watcher recompiles, Vite HMR picks up changes

On Windows, if hot reload doesn't trigger, restart the affected service:

```bash
docker-compose restart backend
docker-compose restart frontend
```

## Seed Data

The database is initialized with:

- **Companies:** Google, Microsoft, Apple
- **Categories:** IT, Marketing, Finance
- **Offers:** Senior Developer, Marketing Manager, Financial Analyst

To reset the database:

```bash
docker-compose down -v
docker-compose up -d --build
```
