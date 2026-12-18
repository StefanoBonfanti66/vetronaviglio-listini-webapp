# Vetronaviglio — Listini Webapp

Web app per i commerciali Vetronaviglio: selezionano materiale, colore e capacità e ottengono i prezzi di vendita **allineato** e **rinfusa** per fascia di quantità, con login e pagina admin per gestire i dati di listino. Sostituisce la consultazione del foglio Excel `Nuovo Listino Plastica_06-2025_Rev01.xlsx`.

## Stack

- **Frontend:** React 19 + TypeScript + Vite + TailwindCSS v4
- **Backend/DB/Auth:** Supabase **self-hosted on-prem** (`http://192.168.24.132:8000`, container `supabase-db`), Postgres con RLS; scritture riservate agli admin
- **Deploy:** on-prem `http://listini.vetrodom.local` (`app-dev-01`, container `listini-webapp`, rete `intranet_proxy` + nginx)
- **CI:** GitHub Actions (`npm test`, typecheck, build). Il vecchio deploy Vercel non è più la produzione.

## Setup locale

```bash
cd app
npm install
cp ../.env.example .env.local
# valorizzare VITE_SUPABASE_URL e VITE_SUPABASE_ANON_KEY (non committare il file)
npm run dev
```

Il file `app/.env.local` è gitignored: nessuna chiave o password è presente nel repository.

## Verifiche

Da `app/`:

```bash
npm test          # unit + 1932 check Excel legacy + 5104 check costi correnti + costs + imballi
npm run typecheck
npm run build
```

## Struttura

- `app/` — applicazione React/TypeScript
- `supabase/migrations/` — migrazioni schema (0001–0010)
- `supabase/seed/` — seed normalizzato (JSON + SQL)
- `scripts/` — import Excel e generazione seed
- `data/listini/` — Excel sorgente (gitignored)
- `docs/` — documentazione operativa (indice: `docs/_INDEX.md`)

## Accesso

L'accesso richiede un account Supabase Auth creato sull'istanza on-prem. Il ruolo `admin` abilita la pagina "Gestione dati"; il ruolo `commerciale` solo la ricerca prezzi. Le credenziali non sono nel repository: per creare/resettare un account serve l'API Admin con chiave `service_role` e conferma umana (vedi `docs/project/runbook.md`).

La webapp è raggiungibile solo dalla rete interna/VPN che risolve `listini.vetrodom.local`.
