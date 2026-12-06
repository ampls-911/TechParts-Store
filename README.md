# TechParts Store

[![Build and security test](https://github.com/ampls-911/TechParts-Store/actions/workflows/build.yml/badge.svg)](https://github.com/ampls-911/TechParts-Store/actions/workflows/build.yml)

An e-commerce web application for computer parts, built with **Spring Boot 3, Spring Security, JSP and MongoDB**.
Customers browse and buy; administrators manage the catalog, the orders and the customers.

## Demo

**Shopping:** categories, filters, search, product page, cart

![Browsing the shop and adding products to the cart](docs/shopping.gif)

**Checkout:** form validation, order confirmation, PDF invoice

![Checkout and PDF invoice](docs/checkout.gif)

**Administration:** dashboard, order status, products, customers

![Admin panel](docs/admin.gif)

## Features

**Customers**
- Shop with search, category filter and pagination; product pages with related products
- Registration and login (passwords hashed with BCrypt)
- Cart: add, change quantities, remove; free shipping from 150 DT
- Checkout with stock validation: an order is refused if a product no longer has enough stock
- Order history, and a **PDF invoice** for every order (OpenPDF)

**Administrators**
- Dashboard: revenue, orders, products, customers, recent orders
- Products: create, edit, delete, stock and featured flag
- Orders: filter by status, move through PENDING → PROCESSING → SHIPPED → DELIVERED (or CANCELLED)
- Customers: list with their number of orders

## Architecture

```
src/main/java/com/techparts/
  config/        Spring Security, password encoder, demo data
  controller/    customer pages (shop, cart, checkout, orders) and admin/ pages
  service/       business logic: cart, orders, products, users, PDF invoices
  repository/    Spring Data MongoDB repositories
  entity/ dto/   documents (User, Product, Order, Cart...) and form objects
src/main/webapp/WEB-INF/views/   JSP views (customer, admin, auth, error)
```

Access control is role-based: `/cart`, `/checkout` and `/orders` need the CUSTOMER role, `/admin/**` needs ADMIN.
Forms are protected by CSRF tokens, and logout is POST-only.

## Run it

Needs Java 17, Maven and a MongoDB (local, Docker or Atlas).

```bash
# Local MongoDB on the default port: nothing to configure
mvn spring-boot:run

# Or another MongoDB, for example Atlas: pass the URI as an environment variable
MONGODB_URI="mongodb+srv://<user>:<password>@<cluster>/techparts_db" mvn spring-boot:run
```

Then open http://localhost:9090/techparts.

On first start the database is filled with 8 categories, 28 products and two demo accounts:

| Role | Email | Password |
|---|---|---|
| Admin | `admin@techparts.tn` | `admin123` |
| Customer | `mohamed.bensalah@email.com` | `customer123` |

These accounts are for local demos only: change or remove them in `DataInitializer` before any real deployment.

## Security review

I reviewed the application after writing it, and found **cross-site scripting (XSS)** in the JSP views.
In JSP, `${...}` writes a value into the page *without escaping it*, so text that contains HTML is run by the browser:

- **Stored XSS against the administrator.** A customer could register, or check out, with a first name such as
  `<script>…</script>`. The script then ran in the administrator's browser, with the administrator's session,
  when they opened the Customers, Orders or Dashboard page.
- **Reflected XSS.** The shop search and the login page printed URL parameters back into the page, so a crafted
  link ran a script in the browser of whoever opened it.

**Fix:** every value that comes from a user, the URL or the database is now displayed through `fn:escapeXml`,
which turns `<` into `&lt;` so it is shown as text.

**Proof:** the [GitHub Actions workflow](.github/workflows/build.yml) starts the application with a real MongoDB,
registers an attacker account and plants a malicious order, logs in as the administrator, and checks that all six
payloads come back escaped ([test script](.github/scripts/xss-test.sh)). The same test fails on the code before
the fix.

Other hardening in the same pass: the MongoDB URI is read from `MONGODB_URI` instead of the properties file, so
credentials are never committed, and debug logging of database queries is off.

## Stack

Java 17 · Spring Boot 3.2 (Web, Security, Data MongoDB, Validation) · JSP + JSTL · Bootstrap 5 · OpenPDF · Maven
