# Justin Rae S. Beduya — Portfolio

A simple personal portfolio website built with pure PHP 8+, MySQL, HTML, CSS, and a little vanilla JavaScript. No frameworks, no npm, and no Composer.

**Status:** Complete — foundation, public site, and admin panel are done.

## Project structure

```text
portfolioADS/
├── index.php                  # Public home page: hero, about, projects, skills, experience, contact
├── project.php                # Project detail page (?slug=...)
├── contact.php                # Contact form handler (POST)
├── setup-admin.php            # CLI-only one-time admin creator (delete after use)
├── .env                       # Local settings (never committed)
├── .env.example               # Template for .env
├── .htaccess                  # Blocks .env, dotfiles, app/, database/, partials/
├── .gitignore
├── README.md
├── partials/
│   ├── header.php             # <head>, Google Fonts, theme init, sticky navbar
│   ├── footer.php             # Footer and script include
│   ├── admin-header.php       # Admin <head>, nav, log out form
│   └── admin-footer.php       # Admin footer
├── assets/
│   ├── css/style.css          # Public styles and theme variables
│   ├── css/admin.css          # Admin layout, tables, forms, login card
│   ├── js/main.js             # Theme toggle, mobile menu, scroll fade-in
│   └── images/
│       └── uploads/           # Uploaded profile photos (blocked from script execution)
├── admin/
│   ├── login.php              # Sign in (password_verify + session_regenerate_id)
│   ├── logout.php             # POST-only logout with CSRF check
│   ├── index.php              # Dashboard with content counts
│   ├── profile.php            # Edit name, title, bio, photo, email, GitHub, LinkedIn
│   ├── projects.php           # List, add, edit, delete projects
│   ├── skills.php             # List, add, edit, delete skills
│   ├── experience.php         # List, add, edit, delete experience
│   └── messages.php           # View and delete contact messages
├── app/
│   ├── config/
│   │   ├── bootstrap.php      # Tiny .env parser, error setting, session start
│   │   ├── database.php       # Shared PDO connection (db())
│   │   └── .htaccess          # Deny direct access
│   └── helpers/
│       ├── functions.php      # e(), CSRF, flash, auth, validation helpers
│       └── .htaccess          # Deny direct access
└── database/
    ├── schema.sql             # Creates portfolio_ads and its six tables
    ├── seed.sql               # Starter profile, projects, skills, experience
    └── .htaccess              # Deny direct access
```

## How the foundation works

- **`app/config/bootstrap.php`** is included by every page. It reads `.env`, turns PHP error display on only when `APP_ENV=development`, starts the session, and loads the helper and database files.
- **`app/config/database.php`** defines `db()`, which returns one shared PDO connection. It uses real prepared statements (`PDO::ATTR_EMULATE_PREPARES => false`) and utf8mb4.
- **`app/helpers/functions.php`** holds the small shared functions:
  - `e()` — escape output with `htmlspecialchars`
  - `csrf_token()`, `csrf_field()`, `verify_csrf()` — CSRF protection
  - `flash()`, `get_flash()`, `render_flash()` — one-time success/error messages
  - `require_admin()`, `is_admin_logged_in()` — admin session check
  - `post_string()`, `valid_email()`, `valid_http_url()`, `valid_date()`, `slugify()`, `parse_tech_tags()` — input cleanup and validation
- **`.htaccess`** blocks web access to `.env`, other dotfiles, `app/`, `database/`, and `partials/`. Each internal folder also has its own deny-all `.htaccess`.
- **`setup-admin.php`** can only run from the command line, asks for a password once (minimum 12 characters), stores it with `password_hash()`, and locks itself once any admin exists.

## Public pages

- **`index.php`** loads everything from the database: the profile (hero and about), projects (featured first, text-only cards), skills grouped by category, experience entries, and the contact form.
- **`project.php?slug=...`** uses a prepared statement to find one project by slug and shows its short and long description, tech tag pills, and GitHub/demo buttons when links exist. A missing or unknown slug returns a 404 page.
- **`contact.php`** only accepts POST. It checks the CSRF token, silently drops submissions that fill the hidden `website` honeypot field, validates name/email/message, inserts into `messages` with a prepared statement, and redirects back to `index.php#contact` with a flash message. Invalid submissions keep the typed values in the form.
- **Design:** dark theme by default with a light/dark toggle saved in `localStorage`; Space Grotesk headings, Inter body, JetBrains Mono tags; sticky navbar that becomes a hamburger menu under 860px; project grid at 3 / 2 / 1 columns; soft hover lift without a border colour change; neutral borders and focus outlines; accent only on filled buttons, links, tags, and the active nav item. In light mode, `--accent-text` is a slightly darker teal than `--accent` so small text links and tags stay readable against white.
- **JavaScript** (`assets/js/main.js`) only handles the theme toggle, mobile menu (Escape closes it and returns focus to the button), and a subtle fade-in on scroll. Sections stay visible without JavaScript, and `prefers-reduced-motion` disables the animation.
- **Profile photo:** the hero shows `photo_url` as a large rounded square portrait beside the name and buttons (and falls back to your initials when it is blank). It accepts either a full `https://` image URL or a local path in `assets/images/`, for example `assets/images/profile.jpg`. On screens under 860px the portrait stacks below the hero text.

## Admin panel

Every admin page except `login.php` and `logout.php` calls `require_admin()` first, which redirects signed-out visitors to `admin/login.php`.

- **`login.php`** checks the username/password against `admins` with `password_verify()`. On success it calls `session_regenerate_id(true)` and stores the admin id and username in the session. Wrong username and wrong password show the same error.
- **`logout.php`** only accepts POST and checks CSRF, then clears the session and regenerates its ID.
- **`index.php`** is the dashboard with counts of projects, skills, experience, and messages, and links to each section.
- **`profile.php`** edits the single profile row: name, title, bio, photo, email, GitHub URL, and LinkedIn URL. Blank links are saved as `NULL`. For the photo you can either:
  - **Upload a file** — JPG, PNG, WebP, or GIF up to 5 MB. The upload is checked with `getimagesize()` (the browser's filename is never used), saved under a random name in `assets/images/uploads/`, and stored in `photo_url`. Replacing or clearing the photo removes the previous uploaded file. The uploads folder has an `.htaccess` that blocks script execution and directory listing, and SVGs are not accepted by the uploader.
  - **Enter a URL or path** — a full `https://` image URL or a local path such as `assets/images/your-photo.png` (jpg, png, webp, gif, svg) for files you copied in yourself. Clear the field and save to go back to the initials placeholder.
- **`projects.php`** lists projects, links to each public page, and adds/edits/deletes them. A blank slug is generated from the title; duplicate slugs are rejected; tech tags are cleaned and de-duplicated; GitHub/demo links must be http(s) URLs or blank.
- **`skills.php`** adds/edits/deletes skills and suggests existing categories with a `<datalist>`; duplicate category + name pairs are rejected.
- **`experience.php`** adds/edits/deletes entries with optional organization, start date, and end date. A blank end date is stored as `NULL` (shown as "Present" on the public site when a start date exists), and the end date cannot be before the start date.
- **`messages.php`** lists contact messages newest first and deletes them.
- Every admin form and delete button includes a CSRF field, every POST is CSRF-checked, all queries use prepared statements, and all output is escaped with `e()`. Deletes ask for confirmation first. Invalid forms flash an error and keep the typed values. Each admin page carries `noindex, nofollow`, and the admin stylesheet reuses the public palette, fonts, buttons, and flash messages, with a simpler layout and a responsive table wrapper on small screens.

## Setup

### 1. Configure `.env`

`.env.example` contains:

```dotenv
APP_ENV=development
DB_HOST=127.0.0.1
DB_PORT=3306
DB_USER=root
DB_PASS=
DB_NAME=portfolio_ads
```

A local `.env` is already created for this machine with `DB_PORT=3307`, because port 3306 is occupied by another MySQL service here. Adjust `DB_HOST`, `DB_PORT`, `DB_USER`, and `DB_PASS` in `.env` to match the MySQL server you use (for example XAMPP's MySQL on port 3306 with user `root` and an empty password). Use `APP_ENV=production` on a live server to hide PHP error details.

### 2. Create and seed the database

In phpMyAdmin (or the MySQL command line), run:

1. `database/schema.sql` — creates the `portfolio_ads` database and tables `profile`, `projects`, `skills`, `experience`, `messages`, `admins`.
2. `database/seed.sql` — resets and fills `profile`, `projects`, `skills`, and `experience` with your starter content. It leaves `messages` and `admins` alone.

Command-line equivalent (adjust port/user/password):

```powershell
Get-Content database\schema.sql -Raw | C:\xampp\mysql\bin\mysql.exe -u root -P 3307
Get-Content database\seed.sql -Raw | C:\xampp\mysql\bin\mysql.exe -u root -P 3307
```

> On this machine the schema and seed have already been imported into the test MySQL instance on port 3307.

### 3. Create the admin account

From the project folder:

```powershell
C:\xampp\php\php.exe setup-admin.php your_username
```

Type a password of at least 12 characters when asked. The script stores a `password_hash()` value in `admins`. Running it again is refused because an admin already exists. Delete `setup-admin.php` when you are done.

> The `admins` table is currently empty on this machine (the test admin was removed after checking), so the script is unlocked and ready for you to create your own account. Then sign in at `http://localhost/portfolioADS/admin/login.php`.

## Checks you can run now

- Open `http://localhost/portfolioADS/` — the home page should load with your name, role, bio, 3 project cards, skills, experience, and the contact form.
- Open a project card to see `project.php?slug=...`. Try `project.php?slug=not-real` to confirm the 404 page.
- Toggle the sun/moon button; reload and the theme should stay. Narrow the browser under 860px to see the hamburger menu.
- Send a test message through the contact form, then open **Admin → Messages** (or check the `messages` table) to see it stored. Invalid email addresses show an error and keep what you typed.
- After creating your admin account, open `http://localhost/portfolioADS/admin/login.php`, sign in, and try the dashboard sections:
  - **Profile:** choose a JPG/PNG photo under **Upload photo** and save; the hero should show your photo instead of the initials.
  - **Projects / Skills / Experience:** add an item, edit it, then delete it and confirm the browser asks before deleting.
  - **Messages:** delete a test message.
  - **Log out** from the button at the top right.
  - While signed out, open `admin/index.php` or `admin/projects.php` — you should be redirected to the login page.
- Open these URLs; each should return **403 Forbidden**:
  - `http://localhost/portfolioADS/.env`
  - `http://localhost/portfolioADS/app/config/bootstrap.php`
  - `http://localhost/portfolioADS/app/helpers/functions.php`
  - `http://localhost/portfolioADS/database/schema.sql`
  - `http://localhost/portfolioADS/partials/admin-header.php`
  - `http://localhost/portfolioADS/setup-admin.php`
- Check PHP syntax:
  ```powershell
  C:\xampp\php\php.exe -l index.php
  C:\xampp\php\php.exe -l project.php
  C:\xampp\php\php.exe -l contact.php
  Get-ChildItem admin\*.php | ForEach-Object { C:\xampp\php\php.exe -l $_.FullName }
  ```
- In phpMyAdmin or the MySQL client, confirm `portfolio_ads` has 6 tables, 3 projects, 11 skills, and 2 experience rows.

## Content notes

Some details were not provided in the brief, so they were handled like this:

- **Photo:** blank by default, so the hero shows the "JB" initials in the portrait frame. Upload your image in **Admin → Profile → Upload photo** (or paste an image URL).
- **Email, GitHub, and LinkedIn** in the profile are blank and can be filled in through the admin panel.
- **GitHub/demo links** for each project are blank for now; add them in the admin panel and the buttons will appear on the project page. Project cards and detail pages are text-only (no cover photo slot).
- **HugaTiera backend:** the backend language was left out of the tech tags; add it in the admin panel when known.
- **Gaming Habits Analysis:** the description is written neutrally and does not claim findings that were not supplied. Update it with the real dataset and findings later.
- **Experience:** two starter entries were seeded from the bio (ACT Internship, and the ongoing Software Engineering Project) with dates left empty.
- **Bio:** the supplied bio is followed by two short sentences written in a first-person student voice.
