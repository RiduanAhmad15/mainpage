# ListedIn — Main Page (v1.0)

A cork noticeboard home page for **www.listedin.org**. Sticky notes link to each app, and a Singapore-style hanging calendar shows the current month (Singapore time).

| Note | Link |
|---|---|
| Nur Du'a — about du'a | https://nurdua.listedin.org |
| Digital Halaqah — about hadith | https://digitalhalaqah.lovable.app |
| UbatGo — about medicine | https://ubatgo.ridbuildvalue.workers.dev |
| Craft Note — more apps coming soon | — |

Signed **AiGenRidz** · Version 1.0 · Site Build by MohdR

## Deploy

```powershell
powershell -ExecutionPolicy Bypass -File .\deploy.ps1
```

This pushes to `RiduanAhmad15/mainpage` and deploys the Cloudflare Worker **mainpage**, attached to the custom domains `www.listedin.org` and `listedin.org` (see `wrangler.jsonc`). Visits to plain `listedin.org` are 301-redirected to `https://www.listedin.org` by `src/worker.js`.

If `listedin.org` or `www.listedin.org` already has a DNS record, Cloudflare will refuse to attach the custom domain. Delete that record in **DNS → Records**, then run the script again.

## Add a new app later

Copy one `<a class="note ...">` block in `public/index.html`, change the link, title, tag and text, then run `deploy.ps1` again.
