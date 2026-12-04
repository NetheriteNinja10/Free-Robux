# Free Robux Generator (parody)

A joke website that imitates the "free Robux generator" scam sites, with the red flags turned up to eleven.
It is a single static page: `index.html` (inline HTML, CSS and JavaScript, no external requests).

- No forms, no uploads, no server-side code, no database, no cookies.
- Nothing is collected, stored or sent anywhere. Everything runs in the browser.
- The "stolen information" in the generator is made up on the spot; nothing is read from the visitor's computer.
- Not affiliated with Roblox Corporation or OpenAI. The characters in the page ("Ram Altman", the "Block Bandits", the cockroaches) are original drawings.

## Run it locally

```bash
python3 -m http.server 8000
```

Then open <http://localhost:8000/>. Opening `index.html` directly in a browser also works.

## Deploy with Apache (optional)

`deploy/` has an Apache snippet that serves the page at `/free-robux/` on a host that already has an Apache vhost
with TLS, and a script that installs it:

- `deploy/free-robux.inc` serves `/var/www/free-robux` at `/free-robux/` and keeps it out of any reverse proxy on `/`.
- `deploy/install.sh` copies `index.html` into place, includes the snippet from the TLS vhost, runs `apachectl configtest`
  and reloads Apache (it restores the old config if the test fails). It needs `sudo`.

Edit the vhost path and hostname in `deploy/install.sh` to match your server before running it.

To update a deployed copy later:

```bash
sudo cp index.html /var/www/free-robux/index.html
```
