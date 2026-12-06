# dieselchaseweb

Homepage **dieselchase.com**. Tmavě šedá betonová stránka (`site/concrete.jpg`) s velkým logem uprostřed (`site/logo.webp`, záložně `site/logo.png`, vytaženo z PDF logo polepky, 2. logo na 1. straně).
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

## Nasazení: GitHub Pages

Homepage běží zdarma na GitHub Pages. Každý push do `main`, který mění `site/`, ji nasadí
(workflow `.github/workflows/pages.yml`). Doménu určuje soubor `site/CNAME` (`dieselchase.com`).

Jednorázové nastavení v GitHubu: **Settings → Pages → Source: GitHub Actions**, Custom domain `dieselchase.com`,
po ověření DNS zapnout **Enforce HTTPS**. `www.dieselchase.com` GitHub sám přesměruje na `dieselchase.com`.

DNS u Hukotu pro dieselchase.com:

| Název | Typ | Hodnota |
| --- | --- | --- |
| (kořen) | A | 185.199.108.153, 185.199.109.153, 185.199.110.153, 185.199.111.153 (4 záznamy) |
| (kořen) | AAAA | 2606:50c0:8000::153, 2606:50c0:8001::153, 2606:50c0:8002::153, 2606:50c0:8003::153 (4 záznamy) |
| www | CNAME | jirinovomedia.github.io |

`/health` na GitHub Pages není (je jen v Docker variantě). Docker image se dál staví v CI, kdyby se homepage
někdy stěhovala na Railway nebo jinam:

### Railway (alternativa)

1. V projektu na Railway **+ New → GitHub Repo → jirinovomedia/dieselchaseweb**.
2. Settings: Branch `main`, Healthcheck Path `/health`. Dockerfile v kořeni Railway najde sám.
3. Networking → Generate Domain pro test, pak **+ Custom Domain** `dieselchase.com` (a případně `www.dieselchase.com`)
   a DNS záznamy podle návodu v [DEPLOY.md hry](https://github.com/jirinovomedia/dieselchase/blob/main/DEPLOY.md).
