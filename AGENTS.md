# Agent rules

- Read PROJECT_AI_NOTES.md before doing major work.
- Prefer small diffs.
- Ask before touching secrets, .env, deployment, infra, auth, billing.
- Follow existing code style.
- Update PROJECT_AI_NOTES.md at meaningful checkpoints.

## OpenCode usage in this template
- Treat this repository as a project-scoped OpenCode workspace.
- Personalize `AGENTS.md` after cloning so the rules match the new project.
- Use `PROJECT_AI_NOTES.md` to track decisions, checkpoints, and pending items across sessions.
- If you use custom commands in your OpenCode setup, document project-specific ones here or in the repository docs.

## Current Focus — 2026-12-22

### Completato
- Modifica ricarico vendite su richiesta CEO: fascia 2 (3000–4999) `doppio80` → `doppio20` (×2,4 / +140%), fascia 3 (5000–9999) `doppio80` → `doppio10` (×2,2 / +120%). Fascia 1 invariata (`doppio80`, ×3,6 / +260%).
- Codice aggiornato e pushato: `app/src/lib/pricing.ts`, `app/src/lib/types.ts`, `scripts/import_listino.py`, `supabase/seed/listino_seed.json`, `supabase/seed/seed.sql`; nuova migration `supabase/migrations/0011_ricarico_vendite_doppio20_doppio10.sql` (commit `ba851cd`).
- Migration `0011` applicata al DB live su `app-db-01` (192.168.24.132): UPDATE `price_brackets` + CHECK constraint estesa (`doppio20`, `doppio10`).
- Deploy on-prem completato su `app-dev-01` (192.168.24.70): pull `ba851cd`, build `vetronaviglio/listini-webapp:ba851cd-onprem`, swap container, reload nginx; smoke test `http://listini.vetrodom.local/` → HTTP 200.
- Documento CEO aggiornato (HTML + PDF A4, 3 pagine): `/tmp/opencode/ricarico-vendite-schema-ceo.pdf` (include costi di partenza Excel, nota su costi MP/master modificabili in web app, esempio calcolo semplificato). Body mail per Bettina preparato (non inviato).
- `PROJECT_AI_NOTES.md` aggiornato con sezione deploy 22/12 e pushato (`a8ce92e`).

### Da fare / miglioramenti futuri
- Migration `0008_prezzo_aggiornato_at.sql` NON applicata al DB live (colonna assente) → gate umano.
- Ricevere Excel aggiornato da Federico e conferma costo master CUSTOM (oggi 30).
- Account Rosanna Pezzoni (`r.pezzoni@vetronaviglio.it`) da creare su Supabase Auth.
- Invio manuale a Bettina del documento riepilogativo (PDF `/tmp/opencode/ricarico-vendite-schema-ceo.pdf` + body mail pronto); invio manuale mail Federico/bozze pendenti se ancora pertinenti.
- Rotazione anon key (esposta in chat 31/08): rigenerare la legacy anon key e aggiornare il secret GitHub `SUPABASE_ANON_KEY`.
- Nota sicurezza: la select REST su `imballo_fissi` risponde anche con anon key (RLS select non restrittiva).

### Prossimo step operativo
- Inviare a Bettina il documento riepilogativo (PDF + body mail) e raccogliere conferma/feedback; poi ricevere Excel aggiornato da Federico e conferma costo master CUSTOM (oggi 30) per preparare il prospetto variazioni prezzo e applicare la migration `0008` solo con gate umano.
