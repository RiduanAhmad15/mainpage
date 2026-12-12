# ListedIn — Main Page (v2.0 · Winter Edition)

A noticeboard home page for **www.listedin.org**. Small sticky notes (3 per row) link to each app, grouped into sections, on a board covered in red knitted scarves.

- **Left:** an Islamic (Hijri) calendar with today's date and a countdown to 1 Ramadan. It uses the Umm al-Qura calendar, so treat it as an estimate: local moon sighting (e.g. MUIS) can differ by a day.
- **Right:** a hanging calendar for the current month (Singapore time).
- **Winter Edition:** twinkling fairy lights, snow on the frame and heavy snowfall (motion is turned off for visitors who prefer reduced motion).

| Section | Note | Link |
|---|---|---|
| Way of Life | Nur Du'a — about du'a | https://nurdua.listedin.org |
| Way of Life | Digital Halaqah — about hadith | https://digitalhalaqah.lovable.app |
| Way of Life | Solat — prayer times | https://solat.listedin.org |
| Way of Life | Musollah — prayer spaces | https://musollah.listedin.org |
| Useful Info | UbatGo — about medicine | https://ubatgo.ridbuildvalue.workers.dev |
| Sports & Recreation | Pickleball Ratings — beginner DUPR | https://beginner-dupr.listedin.org/ |
| Sports & Recreation | Mini-Congkak — game | https://mini-congkak.listedin.org/ |
| Sports & Recreation | GenScan — slang translator | https://genscan.listedin.org/ |

Signed **AiGenRidz** · Version 2.0 · Winter Edition · Site Build by MohdR

### Changelog
- **2.0:** red scarf board, Islamic calendar with Ramadan countdown, smaller 3-per-row notes, added Solat and Musollah, removed CholesApp and the Craft Note, heavier snow.

## Deploy

```powershell
powershell -ExecutionPolicy Bypass -File .\deploy.ps1
```

This pushes to `RiduanAhmad15/mainpage` and deploys the Cloudflare Worker **mainpage**, attached to the custom domains `www.listedin.org` and `listedin.org` (see `wrangler.jsonc`). Visits to plain `listedin.org` are 301-redirected to `https://www.listedin.org` by `src/worker.js`.

If `listedin.org` or `www.listedin.org` already has a DNS record, Cloudflare will refuse to attach the custom domain. Delete that record in **DNS → Records**, then run the script again.

## Add a new app later

Copy one `<a class="note ...">` block into the right section's `<div class="row">` in `public/index.html`, change the link, title, tag and text, then run `deploy.ps1` again.
