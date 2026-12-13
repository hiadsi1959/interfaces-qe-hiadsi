# S. HIADSI — Quantum ESPRESSO interfaces website

Public website to present and download the **ten Quantum ESPRESSO interfaces**
(including **SQS-QE (Phases)** for multi-phase alloys / SQS / magnetic orders, **parametre-U** for Hubbard U via hp.x,
**QE–ALAMODE** for anharmonic phonons and κ<sub>L</sub>, and **Optimisation-QE**
for VC-RELAX → RELAX → SCF structure optimization with metal/gap screening).

## Usage rules

| Allowed | Not allowed without collaboration |
|----------|-----------------------------------|
| Download, install, use | Modify the source code |
| Research & teaching | Redistribute a modified version |
| Cite S. HIADSI / LMESM | Remove author credits |

Details: [`TERMS_OF_USE.md`](TERMS_OF_USE.md)

## Preview locally (open access)

```bash
cd /home/hiadsi/site_web_hiadsi
chmod +x DEMARRER-SITE.sh
./DEMARRER-SITE.sh
```

Open **http://127.0.0.1:8090/**

## Contents

| Interface | Archive |
|-----------|---------|
| Interface-QE v3.1 | `telechargements/Interface-QE_v3_2026-12-13.tar.gz` (aussi `Interface-QE_v1.tar.gz`) — CONFIGURER-PC (prérequis + chemins locaux), API localhost, tests smoke, durcissement sécurité, fiche technique E-P-O · **2026-12-13** |
| QE Input Generator | `telechargements/generation_inputs-QE_v1.3_2026-11-25.tar.gz` (aussi `generation_inputs-QE.tar.gz`) — QE 7.5+ HUBBARD après K_POINTS, DFT+U/magnétisme SCF–phonons–optique, CIF UI v1.3 · **2026-11-25** |
| Pseudopotential Generator v1.4 corrigé | Release [`v1.4.1`](https://github.com/hiadsi1959/interfaces-qe-hiadsi/releases/tag/v1.4.1) → `generation_pseudos_v1.4_2026-11-20_corrige.tar.gz` · 2026-11-20 · corrigé |
| Supra-QE v1.4 | `telechargements/supra-QE_v1.4_2026-12-12.tar.gz` (aussi `supra-QE.tar.gz`) — WF1 + WF2, magnétisme, état pipeline unifié, autre PC (LAN/token), Fermi 3D navigateur, audit · **2026-12-12** |
| THERMO_PW v1.3 | `telechargements/thermo_pw_v1.3_2026-12-01.tar.gz` — aussi release [`thermo_pw-v1.3`](https://github.com/hiadsi1959/interfaces-qe-hiadsi/releases/tag/thermo_pw-v1.3) (~5,4 Mo, sans résultats de calcul ; P1–P5 opérationnels ; **choix du répertoire de sortie** (autre disque) ; **DFPT optionnel sur P1/P5** ; ETA DFPT/QHA corrigées pour mailles lourdes ; électronique avant phonons ; reprise P2→P3 ; opt-in P2 CALPHAD/ESPEI ; presets phonons ; DFT+U {atomic} pour DFPT) · **2026-12-01** |
| QE–ALAMODE v1.3 | `telechargements/QE-Alamode_v1.3_2026-10-01.tar.gz` (aussi `QE-Alamode_interface.tar.gz`, ~78 Mo, sans résultats) — **autonome** : `pw.x` + ALAMODE dans `bin/`, libs dans `lib/` · κ_e / κ_tot, littérature (DOI), légende grandeurs · **corrigé et testé sur Nb · 2026-10-01** |
| Optimisation-QE v1.0 | `telechargements/optimisation-QE_v1.0_2026-09-26.tar.gz` (aussi `optimisation-QE-interface.tar.gz`, ~77 Mo) — **autonome** : `pw.x` (QE 7.5 MKL) dans `bin/`, libs dans `lib/`, pseudos Nb/Si · chaîne VC-RELAX → RELAX → SCF · conducteur (N(EF) ≠ 0) ou gap (N(EF) ≈ 0) après SCF → candidat Supra-QE · **2026-09-26** |
| parametre-U v1.0 | `telechargements/parametre-U_v1.0_2026-10-09.tar.gz` (~22 Mo) — Hubbard U via `hp.x` · **2026-10-09** |
| SQS-QE (Phases) v1.0 | `telechargements/SQS-QE_v1.0_2026-10-20.tar.gz` (aussi `SQS-QE-interface.tar.gz`, ~0,4 Mo) — phases / SQS / dopage / ordres magnétiques · `./CONFIGURER.sh` + `./DEMARRER.sh` · UI :5031 · **2026-10-20** |
| Test Pseudos v1.0 | `telechargements/test_pseudos_v1.0_2026-11-11.tar.gz` (~18 Mo, autonome) — **référence de validation UPF** : structure, pw.x SCF, logders/ghosts, EOS, delta-test, corrections · `./DEMARRER.sh` · UI :5040 · **2026-11-11** |

Public **download total** (sum of 10 interface counters) appears in the site footer; per-interface detail remains on [compteurs.html](compteurs.html) (author access).

The `.tar.gz` files in `telechargements/` are **links** to `5-Interfaces-hiadsi`.

## Publish for everyone

### Règle de taille (limite GitHub **100 Mo** par fichier dans un `git push`)

| Taille de l’archive | Où la publier |
|---------------------|---------------|
| **≤ ~90 Mo** | Copier dans `telechargements/`, commit, `git push` |
| **> ~90 Mo** | **GitHub Releases** : `./PUBLIER_RELEASE.sh <tag> <archive.tar.gz> "notes"` puis lien `releases/download/...` dans `index.html` (`data-file` du bouton Download) |

**Pseudopotential Generator** : toujours via Releases (ex. tag [`v1.4.1`](https://github.com/hiadsi1959/interfaces-qe-hiadsi/releases/tag/v1.4.1)) — ne pas remettre de gros `generation_pseudos*.tar.gz` dans `telechargements/` (voir `.gitignore`).

Avant chaque push :

```bash
./VERIFIER_AVANT_PUSH.sh && git push origin main
```

### Option A — GitHub Pages (recommended, free)

Target account: [hiadsi1959](https://github.com/hiadsi1959)  
Repository: `interfaces-qe-hiadsi`  
Public URL: `https://hiadsi1959.github.io/interfaces-qe-hiadsi/`

1. Petites archives (≤ ~90 Mo) : copier dans `telechargements/` (pas seulement un lien symbolique)
2. Grosses archives : Releases + mise à jour du lien dans `index.html`
3. Push le site sur GitHub (`main`)
4. **Settings → Pages** : branche `main`, dossier `/` (déjà actif)

### Option B — Netlify / Vercel

Drag and drop the folder (with archives copied).

## Important

These interfaces **run calculations on the researcher’s PC** (with QE installed).
This site does not run calculations online.

## Download tracking (private)

Public download statistics were removed from the main page.

- **Private counters page**: [compteurs.html](compteurs.html)  
  Default access code: `hiadsi1959` (change via `statsAccessHash` in `js/config.js`).
- Counters still increment silently via [CountAPI](https://countapi.mileshilliard.com/).
- Adjust historical baselines in `js/config.js` → `baselineCounts`.
- **Who downloads**: required form (name + institution) before download.
- **E-mail (optional)**: set `notificationEmail` in `js/config.js` to receive a FormSubmit message for each download (includes the total).
- Locally (`./DEMARRER-SITE.sh`): log in `telechargements.jsonl` via `./LIRE-TELECHARGEMENTS.sh`.
