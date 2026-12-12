# Clinic Website and Patient Records

A single-page website for a doctor's clinic, with a private section where the doctor can manage patients and prescriptions. It runs as one HTML file, with Supabase for login and data, and Netlify for hosting.

> Demo only. This repository contains no real patient data. Use fake patients when testing.

## Features

**Public website (for patients)**
- Home, about, services, clinic timings, address with map link, call and WhatsApp buttons
- Works on phones and laptops, with light and dark mode
- Soft animations: fade-up on scroll, pulsing call button, floating shapes (switched off for people who prefer reduced motion)

**Doctor's private section (login required)**
- Secure email and password login, with a forgot-password email
- Patient list with search, add and edit patient details and back history
- Add, edit and delete prescriptions for each patient
- Attach photos, files or whole folders to a patient (kept in private storage)
- Clinic settings page, so the doctor can edit the public website text without coding

## How it is built

- HTML, CSS and JavaScript in one file (`index.html`), no framework
- [Supabase](https://supabase.com) for authentication, the Postgres database and file storage
- Netlify for free hosting

## How the data is protected

- Sign-ups are turned off, so only users created by the owner can log in
- Row Level Security is on for every table, so patient data can be read only by a logged-in user (see `schema.sql`)
- Attached files are in a private storage bucket and opened with short-lived links
- All text shown on the page is escaped before display

## Set it up yourself

1. Create a free project at supabase.com.
2. Open **SQL Editor** and run everything in `schema.sql`.
3. Open **Authentication > Users** and create the doctor's user (tick **Auto Confirm User**). Then turn **off** new user sign-ups.
4. In **Authentication > URL Configuration**, set the Site URL to your website link.
5. In `index.html`, replace `YOUR_SUPABASE_PROJECT_URL` and `YOUR_SUPABASE_PUBLISHABLE_KEY` with the values from **Project Settings > API**. Never use the `service_role` key.
6. Put `index.html` in a folder and drag it onto [app.netlify.com/drop](https://app.netlify.com/drop).

## Screenshots

_Add screenshots of the home page and the patient page here (use fake data)._

## What I learned

- How login, database rules and private file storage work together
- Designing a simple screen for a non-technical user
- Deploying a real site and fixing problems found during testing

## Notes

Built while learning web development, with AI assistance (Claude) for code and guidance. I tested the site with a real client's needs in mind and keep patient data out of this repository.
