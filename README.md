# Cloudflare Links & Tools Directory

A centralized directory of internal Cloudflare tools and links, organized by product category.

## Features

- **Product Categories**: Organize tools by product (DDoS, Spectrum, Bot Management, WAF, etc.)
- **Search & Filter**: Quickly find tools by name, description, or product
- **Admin Interface**: Easy-to-use interface for adding/editing products and tools
- **Public Directory**: Clean, searchable interface for all team members
- **Dark Mode**: Automatic theme switching

## Tech Stack

- **Frontend**: HTML, CSS, JavaScript (Vanilla)
- **Backend**: Cloudflare Pages Functions
- **Database**: Cloudflare D1 (SQLite)
- **Hosting**: Cloudflare Pages
- **Authentication**: Cloudflare Access

## Setup

### 1. Create D1 Database

```bash
wrangler d1 create LINKS_DB
```

Update `wrangler.toml` with the database ID.

### 2. Run Migrations

```bash
wrangler d1 execute LINKS_DB --local --file=./migrations/0001_init.sql
```

### 3. Deploy

```bash
git push origin main
```

Cloudflare Pages will automatically deploy.

## Database Schema

- **categories**: Product categories (DDoS, Spectrum, WAF, etc.)
- **tools**: Individual tools/links with descriptions
- **users**: Track who added/modified entries (via Cloudflare Access)

## Usage

- **Public View**: `https://cf-links-directory.pages.dev/`
- **Admin Panel**: `https://cf-links-directory.pages.dev/admin`

## Contributing

Contact CSUP team to request additions or changes.
