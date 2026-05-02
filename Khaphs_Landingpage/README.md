# KHAPHS Landing Page

Luxury spa & beauty landing page with a booking form (PHP + MySQL). This repository contains a single-page website (HTML/CSS/JS) and a simple backend endpoint to store appointment requests.

## Features

- Modern one-page layout: Hero, About, Services, Why Choose, Testimonials, Booking, Contact, Footer
- Animated UI: section backgrounds, hover effects, scroll reveals, smooth scrolling
- Responsive navigation: desktop centered menu + mobile hamburger toggle
- Booking system: client-side validation + PHP endpoint + MySQL storage

## Tech Stack

- Frontend: HTML5, CSS3, JavaScript
- Icons: Font Awesome (CDN)
- Fonts: Google Fonts (Playfair Display, Poppins)
- Backend: PHP (booking endpoint)
- Database: MySQL

## Project Structure

```
Khaphs_Landingpage/
├─ index.html                 Main page (all sections + navbar)
├─ about.html                 About page
├─ services.html              Services page
├─ contact.html               Contact page
├─ style.css                  Styles + animations + responsive rules
├─ script.js                  Interactions (navbar, scroll, booking submit)
├─ booking.php                Booking API endpoint (POST → MySQL)
├─ database_setup.sql         Database + tables + sample data
├─ logo.jpeg                  Logo used in hero + navbar + footer
├─ Background hero image.png  Hero background image
├─ img/                       Local images used by sections
└─ assets/images/             Legacy image folder (not required for current UI)
```

## Running Locally

### Option A: PHP built-in server (no Apache needed)

From the project folder:

```bash
php -S 0.0.0.0:8000 -t .
```

Open:

- http://localhost:8000/

### Option B: XAMPP / Apache

1. Copy the folder into `xampp/htdocs/`
2. Start Apache (and MySQL if you want booking to work)
3. Open:

- http://localhost/Khaphs_Landingpage/

## Booking System

### Frontend behavior

- Booking form lives in `index.html` (section `#booking`)
- `script.js` validates required fields and submits using `fetch('booking.php')`
- Success/error is shown inside `#bookingMessage`

### API contract (booking.php)

**Request**

- Method: `POST`
- Content-Type: `multipart/form-data` (sent via `FormData`)
- Fields:
  - `name` (string)
  - `phone` (string)
  - `service` (string)
  - `appointment_date` (string) format `YYYY-MM-DD HH:MM:SS`

**Response**

JSON:

- `{ "success": true, "message": "...", "appointment_id": 123 }`
- `{ "success": false, "message": "..." }`

**Server-side rules**

- Rejects missing fields
- Phone must match `^[+]?[\d\s\-\(\)]+$`
- Appointment date must be in the future
- Max 3 appointments per exact time slot (`appointment_date`)

## Database Setup (MySQL)

1. Create the database + tables:

- Import [database_setup.sql](file:///c:/xampp/htdocs/Khaphs_Landingpage/database_setup.sql) into MySQL/phpMyAdmin

2. Configure credentials in [booking.php](file:///c:/xampp/htdocs/Khaphs_Landingpage/booking.php):

```php
$db_host = 'localhost';
$db_name = 'khaphs_spa';
$db_user = 'root';
$db_pass = '';
```

## Where To Edit Content

- Navbar items and section content: [index.html](file:///c:/xampp/htdocs/Khaphs_Landingpage/index.html)
- Global colors and component styles: [style.css](file:///c:/xampp/htdocs/Khaphs_Landingpage/style.css)
- Animations, scroll behavior, booking submission: [script.js](file:///c:/xampp/htdocs/Khaphs_Landingpage/script.js)
- Booking backend logic: [booking.php](file:///c:/xampp/htdocs/Khaphs_Landingpage/booking.php)

## Full Documentation

- [PROJECT_DOCUMENTATION.md](file:///c:/xampp/htdocs/Khaphs_Landingpage/PROJECT_DOCUMENTATION.md)

## Images

- Local images used by the page are in `img/`
- Hero background is `Background hero image.png`
- If an image filename changes, update the corresponding `src` path in `index.html`

## Responsive Notes

- Desktop: logo left, menu centered, Book Now CTA right
- Mobile: hamburger toggle shows menu links and CTA stacked

## Troubleshooting

- Booking returns “Database connection failed”: MySQL not running or credentials in `booking.php` are wrong.
- Booking returns “Invalid date format”: frontend must send `appointment_date` as `YYYY-MM-DD HH:MM:SS`.
- Preview console shows `net::ERR_ABORTED`: can happen in embedded previews when navigation refreshes; open the site in a normal browser tab to confirm.
