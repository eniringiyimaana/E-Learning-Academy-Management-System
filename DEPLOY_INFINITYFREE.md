# Deploying YCBN Career & Leadership Academy to InfinityFree

This guide deploys the current YCBN build to the InfinityFree free hosting account shown in your control panel. It does not change the local XAMPP installation.

## Ready ZIP details

`ycbn-career-academy-infinityfree-ready.zip` is already configured for:

| Item | Value |
|---|---|
| Site | `https://ycbn-academy.page.gd` |
| MySQL host | `sql301.infinityfree.com` |
| MySQL port | `3306` |
| Database | `if0_43092861_ycbn_academy` |
| Username | `if0_43092861` |
| Password | Filled in `config/database.php` — **do not post or share the ZIP publicly** |
| Installer | Locked (`storage/installed.lock`); use the SQL import, not `install.php` |
| Debug mode | `false` |
| CSS/assets | Compiled locally; no CDN required |

Keep the ZIP private because `config/database.php` contains the database password.

---

## Step 1 — Confirm the database exists

The database `if0_43092861_ycbn_academy` is already listed in your InfinityFree **MySQL Databases** panel. Do not create a second database unless you also update `config/database.php`.

## Step 2 — Upload the files

1. In the hosting control panel open **File Manager** and enter `htdocs` (the public web root).
2. Upload `ycbn-career-academy-infinityfree-ready.zip`.
3. Extract it **directly inside `htdocs`**, so `bootstrap.php`, `config/`, `database/`, `public/`, `resources/` and `storage/` sit directly in `htdocs` — not inside another folder.
4. Alternatively, upload the extracted folder contents by FTP into `htdocs`.

The package contains YCBN branding, the official logo/favicon, compiled CSS, local fonts/icons, and a clean starter `public/uploads/` and `storage/` with no test files.

## Step 3 — Import the database

1. Open **phpMyAdmin** from the hosting panel and select `if0_43092861_ycbn_academy`.
2. Click **Import**.
3. Choose `database/ycbn_academy_all.sql` from the extracted files.
4. Click **Go** and wait for the import to finish. It creates 67 tables with the YCBN demo content, site settings, permissions and sample certificates.

`ycbn_academy_all.sql` is a single import made by combining, in order, `schema.sql`, `seed.sql` and `all_modules_upgrade.sql`. The three original files are also included if you prefer importing them one at a time. Do **not** use `install.php` on InfinityFree: the free plan does not let PHP create databases, and the packaged lock file disables the installer anyway.

If you are upgrading an installation that already has data, do **not** import the full SQL. Instead run, in order, `classroom_upgrade.sql`, `message_attachment_upgrade.sql`, `admission_upgrade.sql`, `password_reset_upgrade.sql`, then `all_modules_upgrade.sql`. Each is safe to run more than once.

## Step 4 — Open the site

Visit:

```
https://ycbn-academy.page.gd/index.php?r=home
```

The root URL `https://ycbn-academy.page.gd/` also works. If the host's proxy returns a 502 on the root URL, use the explicit `/index.php?r=home` URL.

Demo logins (change these passwords immediately after signing in):

| Role | Email | Password |
|---|---|---|
| Super Administrator | `admin@ycbn.org` | `Admin@123` |
| Administrator | `operations@ycbn.org` | `Admin@123` |
| Instructor | `sarah.wanjiku@ycbn.org` | `Instructor@123` |
| Student | `brian.okello@ycbn.org` | `Student@123` |

## Step 5 — Check folder permissions

In File Manager, make sure these folders are writable (`755` is normally enough; use `777` only if uploads fail):

- `htdocs/storage/`
- `htdocs/public/uploads/`

`storage/` holds certificates, private uploads and message attachments. `public/uploads/` holds assignment, material, payment and avatar files. Live classroom video runs in an embedded Jitsi room and is not stored on the hosting account.

## Step 6 — Run the deployment check, then remove it

Open:

```
https://ycbn-academy.page.gd/server-check.php
```

It reports the PHP version, required extensions, database connectivity, writable folders and installer-lock status. **Delete `server-check.php` after checking** — it is a diagnostic tool, not part of the application.

If it reports `Database connect : FAILED`, upload `db-probe.php` to the web root and open `https://ycbn-academy.page.gd/db-probe.php`. It prints the exact MySQL error for each credential variant (and never prints the password), so you can tell a wrong password from an unreachable host. **Delete `db-probe.php` afterwards too.**

---

## Blank "HTTP ERROR 500" page

A blank *"This page isn't working / HTTP ERROR 500"* page means the app cannot reach MySQL. PHP, file permissions, extensions and the uploads are all fine — only the database connection fails.

The app now handles this gracefully: instead of a blank error it shows a **503 "Temporarily unavailable"** page. Turn on debug temporarily in `config/app.php` (`'debug' => true`) to see the exact database error on that page, then set it back to `false`.

Checklist:

1. `config/database.php` must contain the values from **MySQL Databases → MySQL Connection Details**. The MySQL password is **not** the same as the hosting account login password.
2. The database must be imported **before** the site can show any page: phpMyAdmin → `if0_43092861_ycbn_academy` → Import → `database/ycbn_academy_all.sql`.
3. Upload `db-probe.php` and read the reported error if the above two steps look correct.
4. Confirm with `server-check.php` — "Database connect" must say **OK** — then delete both diagnostic files.

---

## Before going live

1. Change every demo password from **Profile / Settings**.
2. Confirm the site email, phone, address and current intake fee under **Admin → Settings / Website Content** and the published course.
3. Enable the free SSL certificate and set `FORCE_HTTPS=true` in `config/app.php` if needed.
4. Keep debug mode off. The packaged config already sets `'debug' => false`.
5. Delete `server-check.php`.
6. Back up the database from phpMyAdmin and download `public/uploads/` periodically.

Online payments use the offline `sandbox` provider by default, so no extra configuration is required. Manual Airtel Money Pay proof payments remain available regardless. To enable Stripe Checkout, set `PAYMENT_PROVIDER=stripe`, `STRIPE_SECRET_KEY` and `STRIPE_WEBHOOK_SECRET`, then point the webhook at `https://ycbn-academy.page.gd/public/index.php?r=payment/gateway/webhook`.

---

## Troubleshooting

| Symptom | Fix |
|---|---|
| `SQLSTATE[HY000] [1045] Access denied` | The username/password or host in `config/database.php` is wrong. Copy the exact values from **MySQL Databases** — the MySQL password differs from the hosting account password. Run `db-probe.php` to confirm. |
| `Unknown database ...` | The database name in `config/database.php` does not match the database you imported into. |
| Blank page or 500 error | The app now shows a 503 "Temporarily unavailable" page for database failures. Temporarily set `'debug' => true` in `config/app.php` to see the exact error, then set it back to `false`. |
| "This page isn't working" in the browser | InfinityFree's anti-bot JavaScript challenge runs before the app. Your browser passes it and then the app returns 500 — the real cause is the database connection. Use `db-probe.php`. |
| Redirect loop to `install.php` | `storage/installed.lock` is missing. Copy `storage/installed.lock.example` to `storage/installed.lock`. |
| Uploads fail | Check `public/uploads/` permissions and the free hosting upload limit. The app allows 15 MB; reduce `uploads.max_size` in `config/app.php` if the host accepts less. |
| CSS or icons missing | Confirm `public/assets/` uploaded completely. The app loads nothing from a CDN. |
| Session resets between pages | Use one canonical hostname (with or without `www`) and enable SSL. |
| Live classroom video does not connect | Both parties must use HTTPS and allow camera/microphone. If the embedded frame is blocked, use **Open in new tab**. |

---

## Other deployment options

If you want a shareable preview link without configuring a hosting account, the system can also be published through WorkBuddy's own hosting. That is separate from InfinityFree and can be done on request.
