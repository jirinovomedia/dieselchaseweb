# dieselchaseweb

Homepage **dieselchase.com**. Zatím jen nadpis a odkaz na hru.
Hra je v samostatném repozitáři [jirinovomedia/dieselchase](https://github.com/jirinovomedia/dieselchase)
a běží na game.dieselchase.com.

- `site/` obsah webu (statické soubory), hlavní stránka `site/index.html`
- `Dockerfile` nginx, port bere z proměnné `PORT` (Railway ji dosazuje), výchozí 8080
- `/health` vrací `ok` pro healthcheck

## Lokálně

```
docker build -t dieselchaseweb .
docker run --rm -p 8080:8080 dieselchaseweb
```

Pak http://localhost:8080.

## Railway

1. V projektu na Railway **+ New → GitHub Repo → jirinovomedia/dieselchaseweb**.
2. Settings: Branch `main`, Healthcheck Path `/health`. Dockerfile v kořeni Railway najde sám.
3. Networking → Generate Domain pro test, pak **+ Custom Domain** `dieselchase.com` (a případně `www.dieselchase.com`)
   a DNS záznamy podle návodu v [DEPLOY.md hry](https://github.com/jirinovomedia/dieselchase/blob/main/DEPLOY.md).
