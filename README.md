# Rental Website

A Spring Boot web application for browsing and enquiring about rental properties. A static HTML/CSS/JS frontend is served directly by the app, backed by a REST API, a MySQL database of property listings, and an email contact form.

## Tech Stack

- **Backend:** Java 17, Spring Boot 4.0, Spring Data JPA, Spring Mail
- **Frontend:** HTML, Bootstrap 5, vanilla JS
- **Database:** MySQL
- **Build:** Maven

## Prerequisites

- Java 17+
- Maven
- A MySQL database
- A Gmail account with an [app password](https://support.google.com/accounts/answer/185833) for the contact form

## Configuration

The app reads database and mail credentials from environment variables. For local development, create `src/main/resources/application-local.properties` (this file is gitignored — do not commit it):

```properties
DB_URL=jdbc:mysql://<host>:<port>/<database>?sslMode=REQUIRED
DB_USERNAME=<username>
DB_PASSWORD=<password>
MAIL_USERNAME=<gmail address>
MAIL_PASSWORD=<app password>
```

The local database name should be `property_website` with a table named `property`.

## Running the App

```bash
mvn spring-boot:run
```

The app starts on port **7000**. Open `http://localhost:7000` in a browser.

## Pages

| Page | Path | Description |
|---|---|---|
| Home | `/index.html` | Property listing with filters |
| Property Detail | `/property.html?id={id}` | Full details for a single property |
| About | `/about.html` | About the company |
| Contact | `/contact.html` | Contact form (sends email) |
| Admin | `/admin.html` | Add/remove properties |

## API Endpoints

| Method | Path | Description |
|---|---|---|
| `GET` | `/properties` | List all properties |
| `GET` | `/properties/{id}` | Get a single property by ID |
| `POST` | `/properties` | Add a new property |
| `DELETE` | `/properties/{id}` | Delete a property |
| `POST` | `/contact` | Send a contact email |

## Property Fields

| Field | Description |
|---|---|
| `address` | Street address |
| `description` | Short description |
| `propertyType` | `residential` or `commercial` |
| `bedrooms` | Number of bedrooms |
| `location` | Area/town |
| `rent` | Monthly rent (£) |
| `photos` | Image filename served from `/images/` |
| `epcCertificate` | EPC certificate reference |
| `gasSafetyCertificate` | Gas safety certificate reference |