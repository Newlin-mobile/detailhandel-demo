# DetailShop — WooCommerce Demo

Een complete WooCommerce webshop demo voor de detailhandel, gebouwd door **Newlin**.

## Wat zit erin?

- WordPress 6.4 + WooCommerce
- Custom responsive theme (Newlin Shop)
- 14 dummy producten in 5 categorieën
- Werkende winkelwagen + checkout flow
- Homepage met hero, USP's, featured products, categorieën & sale
- Footer met Newlin branding (€49/mnd incl. hosting + onderhoud)
- Volledig Nederlandstalig

## Vereisten

- [Docker](https://docs.docker.com/get-docker/) + Docker Compose

## Quick Start

```bash
# Clone de repo
git clone <repo-url>
cd detailhandel-demo

# Start alles op (WordPress + DB + WooCommerce + producten)
make setup
```

Dit duurt ~2 minuten. Daarna:

- **Shop:** http://localhost:8080
- **Admin:** http://localhost:8080/wp-admin
  - Gebruiker: `admin`
  - Wachtwoord: `admin`

## Commando's

| Commando | Wat doet het? |
|----------|---------------|
| `make up` | Start containers |
| `make down` | Stop containers |
| `make setup` | Volledige installatie |
| `make logs` | Bekijk logs |
| `make clean` | Verwijder alles (data + containers) |
| `make restart` | Opnieuw beginnen |

## Producten & Categorieën

| Categorie | Producten |
|-----------|-----------|
| Huishouden | Handdoekenset, LED Tafellamp, Opbergmanden |
| Elektronica | Bluetooth Speaker, Draadloze Oordopjes, USB-C Hub |
| Keuken | Messenset, Voorraadpotten, Keukenweegschaal |
| Kantoor | Bureaukussen, Monitor Standaard, Notitieboek |
| Tuin & Buiten | Solar Tuinverlichting, Picknickdeken |

## Stack

- WordPress 6.4 (PHP 8.2)
- WooCommerce (latest)
- MySQL 8.0
- Docker Compose
- Custom theme: `newlin-shop`

## Structuur

```
detailhandel-demo/
├── docker-compose.yml      # Docker services
├── Makefile                 # Handige commando's
├── theme/
│   └── newlin-shop/        # Custom WordPress theme
│       ├── style.css        # Volledige styling
│       ├── functions.php    # Theme configuratie
│       ├── header.php       # Header + navigatie
│       ├── footer.php       # Footer met Newlin badge
│       ├── front-page.php   # Homepage template
│       ├── index.php        # Fallback template
│       └── page.php         # Pagina template
├── setup/
│   └── setup.sh            # Automatische provisioning
└── README.md
```

---

Built by [Newlin](https://newlin.nl) — €49/mnd incl. hosting + onderhoud
