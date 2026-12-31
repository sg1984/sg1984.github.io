# sandrogallina.com

Sandro Gallina's personal blog — what I listened to, watched, read and liked,
plus behind the scenes of trying to write. Jekyll with the
[Chirpy](https://chirpy.cotes.page/) theme, published on GitHub Pages via Actions.

## Run locally

```bash
bundle install
bash tools/dev.sh
```

Opens at http://localhost:4000 (EN) and http://localhost:4000/pt/ (PT).
For live-reload while writing in English only:
`bundle exec jekyll serve --livereload`.

## Write a post

Create `en/_posts/YYYY-MM-DD-post-title.md` (or `pt/_posts/...`):

```markdown
---
title: Post title
date: 2027-01-05 19:00:00 -0300
categories: [Personal taste]
tags: [music, movies]
---

Markdown text here.
```

## Deploy

Pushing to `main` triggers the **Build and Deploy** workflow
(Settings → Pages → Source: GitHub Actions). Custom domain via `CNAME`.

> This used to be a single page with the Particle theme
> ([nrandecker/particle](https://github.com/nrandecker/particle), MIT).

## Bilingual (EN / PT)

English is the main language, at the root; Portuguese lives at `/pt/` —
two builds from the same repo, no plugin:

- English post: `en/_posts/2027-01-05-my-post.md`
- Translation: `pt/_posts/2027-01-05-my-post.md` (same filename = same slug,
  the EN|PT switcher below the tagline takes you from one to the other)
- Post in one language only: add `no_translation: true` to the front matter,
  and the switcher goes to the other language's home instead of a 404
- Preview both locally: `bash tools/dev.sh`
