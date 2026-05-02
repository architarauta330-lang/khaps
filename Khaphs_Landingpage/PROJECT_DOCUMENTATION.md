# KHAPHS Landing Page — Project Documentation

## Purpose

This project is a single-page marketing site for **KHAPHS** (Luxury Spa & Beauty). It includes:

- A visually rich landing experience (animated backgrounds, premium UI)
- A responsive navigation system
- A booking form that submits to a PHP backend (`booking.php`) and stores bookings in MySQL

## Sections (Page Map)

Pages:

- [index.html](file:///c:/xampp/htdocs/Khaphs_Landingpage/index.html) (landing + booking)
- [about.html](file:///c:/xampp/htdocs/Khaphs_Landingpage/about.html)
- [services.html](file:///c:/xampp/htdocs/Khaphs_Landingpage/services.html)
- [contact.html](file:///c:/xampp/htdocs/Khaphs_Landingpage/contact.html)

Main sections are authored in `index.html` and reused in the individual pages.

- **Navbar** (`.navbar`)
  - Desktop: logo left, menu centered, Book Now CTA right
  - Mobile: hamburger toggle shows links and CTA
- **Hero** (`#home`)
  - Main headline + CTA buttons
- **About** (`#about`)
  - “Our Philosophy” layout (image + luxury content card + feature highlights)
- **Services** (`#services`)
  - Reference-style layout: service tiles on the left + “Best Service For You” panel on the right
- **Why Choose** (`#why-choose`)
  - Blue feature strip + animated background layers + floating icons
- **Testimonials** (`#testimonials`)
  - Mosaic “testimonial wall” layout (mix of image cards + text cards + stars)
- **Booking** (`#booking`)
  - Reference-style dark booking panel: underline inputs + large yellow BOOK NOW button
- **Contact** (`#contact`)
  - Reference-style “Reach Out” layout: details on left + map card on right with overlay badge
- **Footer**
  - Links + social icons + animated decoration

## Design System

### Primary Palette (provided)

- Near-black: `#0F0E0E`
- Deep maroon: `#541212`
- Teal: `#468A9A`
- Light: `#EEEEEE`

### Current UI Theme Notes

- The site uses **section-specific backgrounds** (dark / blue / light) to avoid repetition.
- The About and Contact sections intentionally use a light “luxury paper” surface to match the reference design and improve readability.

## Key Files (What They Do)

- [index.html](file:///c:/xampp/htdocs/Khaphs_Landingpage/index.html)
  - All markup: navbar, sections, content, forms
- [style.css](file:///c:/xampp/htdocs/Khaphs_Landingpage/style.css)
  - All styling: layout, animations, responsive behavior, section themes
- [script.js](file:///c:/xampp/htdocs/Khaphs_Landingpage/script.js)
  - UI logic:
    - navbar “scrolled” state
    - mobile menu open/close
    - smooth scrolling for `#anchor` links
    - booking form validation + submit to `booking.php`
- [booking.php](file:///c:/xampp/htdocs/Khaphs_Landingpage/booking.php)
  - Booking API endpoint (POST → validates → inserts into MySQL → returns JSON)
- [database_setup.sql](file:///c:/xampp/htdocs/Khaphs_Landingpage/database_setup.sql)
  - Creates database schema (appointments + optional tables)

## Booking Flow (End-to-End)

### Frontend

The booking form uses these fields:

- Full name (`name`)
- Phone (`phone`)
- Service (`service`)
- Date (`date`)
- Time (`time`)

`script.js` combines `date + time` into:

- `appointment_date` = `YYYY-MM-DD HH:MM:SS`

Then it calls:

- `POST /booking.php`

### Backend

`booking.php`:

- Sanitizes and validates inputs
- Ensures appointment time is in the future
- Limits bookings to **max 3** per exact `appointment_date` slot
- Inserts into `appointments` table with status = `pending`
- Returns JSON success/error

## Database Model

Primary table:

- `appointments`:
  - `name`, `phone`, `service`, `appointment_date`, `status`, timestamps

Optional tables:

- `services` (preloaded sample services)
- `staff`
- `contact_messages`

## Customization Guide

### Update Nav Items

- Edit the links inside the navbar in `index.html` (`.navbar-nav` and `.navbar-cta`)

### Update Services Tiles

- Edit the cards inside `#services`:
  - service title, icon class, and description

### Update About Image

- Replace the file in `img/` and update the `<img src>` in `#about`

### Update Booking Services List

- Update `<select id="service">` in the booking form
- If you also manage services in the DB, keep names consistent

### Update Contact Details

- Change address/phone/email text inside `#contact`
- Update the Google Maps embed URL in the `<iframe>` if needed

## Local Development

### Run the site

```bash
php -S 0.0.0.0:8000 -t .
```

Open:

- http://localhost:8000/

### Enable booking (MySQL required)

1. Import `database_setup.sql` into MySQL
2. Update credentials inside `booking.php`

## Deployment Notes

This project can be hosted on:

- Any PHP-enabled host (shared hosting, VPS, cPanel)
- Apache/Nginx + PHP-FPM

Required:

- Static files served normally
- `booking.php` accessible
- MySQL database reachable from the PHP runtime

## Known Limitations

- No admin dashboard for viewing bookings (only database storage)
- No email confirmation is enabled by default (placeholder function exists in `booking.php`)
