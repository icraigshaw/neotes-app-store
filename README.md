# Shawry Ship Studio — Umbrel Community App Store

Community app store for [Umbrel](https://umbrel.com). Contains app manifests
only; no application source. The store id stays `shipstudio`, because every
app id carries it and changing it would orphan installed apps.

## Add it to your Umbrel

App Store → ⋯ (top right) → **Community App Stores** → paste:

```
https://github.com/icraigshaw/neotes-app-store
```

## Apps

### Neotes

Writing, content management and publishing. Sheets in a library tree, internal
links that stay intact through publishing, bulk publish and find-and-replace
with a one-click undo, and media sourced from an [Eagle](https://eagle.cool)
library.

Image: `ghcr.io/icraigshaw/neotes`, pinned by digest.

### HolyArrs

Self-hosted media manager: shows, movies, music, subtitles, requests and
downloads in one container. Packaged from the upstream
[HolyArrs](https://github.com/HolyArrs/HolyArrs) image.

Image: `holyarrs/holyarrs`, pinned by digest. The Umbrel home folder is mounted
at `/data`, so Downloads is `/data/Downloads`; make media folders such as
`Media/Movies` in the Files app and pick them as `/data/Media/Movies` in the
setup wizard. The umbrelOS login stays in front of the app, because whoever
opens a new HolyArrs first becomes its owner.

To update, bump `version` in `shipstudio-holyarrs/umbrel-app.yml` and the tag
and digest in `shipstudio-holyarrs/docker-compose.yml`. Get the digest with
`docker buildx imagetools inspect holyarrs/holyarrs:<version>`.

### BookOrbit

Library and reading platform for ebooks, comics and audiobooks, with its own
Postgres. Packaged from the upstream
[BookOrbit](https://github.com/bookorbit/bookorbit) image, unmodified.

Image: `ghcr.io/bookorbit/bookorbit`, pinned by digest. On first run it asks for
a setup token: use the default password Umbrel shows for the app. Books live in
`Media/Books` in the Files app and appear in BookOrbit as `/books`. The umbrelOS
login is off for this app, so Kobo, KOReader and mobile apps can connect.

To update, bump `version` in `shipstudio-bookorbit/umbrel-app.yml` and the tag
and digest in `shipstudio-bookorbit/docker-compose.yml`. Keep the database image
on `pg18-trixie`.

### TopPaddock

Agronomy and farm business CRM: paddock plans, programs, quotes, stock and
deliveries. Runs with its own Postgres and built-in email + password sign-in,
so it needs no Supabase project or email service. Point a Cloudflare Tunnel
public hostname at `http://shipstudio-toppaddock_app_1:3000` for outside access.

Image: `ghcr.io/icraigshaw/toppaddock`, pinned by digest.

### Lattice

Documents and data in one workspace: import product, client and sales files,
link them in a data model, and keep rows whose codes aren't recognised yet. Runs
with its own Postgres, daily backups, and email + password sign-in. Point a
Cloudflare Tunnel public hostname at `http://shipstudio-lattice_app_1:3000` for
outside access.

Image: `ghcr.io/icraigshaw/lattice`, pinned by digest.

## Notes

This repository is public because umbrelOS clones community app stores
anonymously — the Add dialog accepts a URL and no credentials. It holds nothing
but the manifests; the application source is private.

`shipstudio-neotes/`, `shipstudio-toppaddock/` and `shipstudio-lattice/` are
generated from `deploy/umbrel-app-store/<app>/` in the Neotes, TopPaddock and
Lattice repositories, which remain their source of truth: edit them there.
Everything else (`umbrel-app-store.yml`, this README and the other apps) is
edited here, and Neotes, TopPaddock and Lattice releases leave it alone.
