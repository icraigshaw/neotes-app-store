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

## Notes

This repository is public because umbrelOS clones community app stores
anonymously — the Add dialog accepts a URL and no credentials. It holds nothing
but the manifests; the application source is private.

`shipstudio-neotes/` is generated from `deploy/umbrel-app-store/shipstudio-neotes/`
in the Neotes repository, which remains its source of truth: edit it there.
Everything else (`umbrel-app-store.yml`, this README and the other apps) is
edited here, and Neotes releases leave it alone.
