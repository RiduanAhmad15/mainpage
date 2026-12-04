# ListedIn — Main Page (v1.2 · Winter Edition)

A cork noticeboard home page for **www.listedin.org**. Sticky notes link to each app, grouped into sections, and a Singapore-style hanging calendar shows the current month (Singapore time). The Winter Edition adds twinkling fairy lights, snow on the frame and gentle snowfall (turned off for visitors who prefer reduced motion).

| Section | Note | Link |
|---|---|---|
| Way of Life | Nur Du'a — about du'a | https://nurdua.listedin.org |
| Way of Life | Digital Halaqah — about hadith | https://digitalhalaqah.lovable.app |
| Useful Info | UbatGo — about medicine | https://ubatgo.ridbuildvalue.workers.dev |
| Useful Info | Craft Note — more apps coming soon | — |
| Sports & Recreation | Pickleball Ratings — beginner DUPR | https://beginner-dupr.listedin.org/ |
| Sports & Recreation | Mini-Congkak — game | https://mini-congkak.listedin.org/ |

Signed **AiGenRidz** · Version 1.2 · Winter Edition · Site Build by MohdR

## Deploy

```powershell
powershell -ExecutionPolicy Bypass -File .\deploy.ps1
```

This pushes to `RiduanAhmad15/mainpage` and deploys the Cloudflare Worker **mainpage**, attached to the custom domains `www.listedin.org` and `listedin.org` (see `wrangler.jsonc`). Visits to plain `listedin.org` are 301-redirected to `https://www.listedin.org` by `src/worker.js`.

If `listedin.org` or `www.listedin.org` already has a DNS record, Cloudflare will refuse to attach the custom domain. Delete that record in **DNS → Records**, then run the script again.

## Add a new app later

Copy one `<a class="note ...">` block into the right section's `<div class="row">` in `public/index.html`, change the link, title, tag and text, then run `deploy.ps1` again.
