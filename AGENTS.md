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

## Current Focus — 2026-12-18

### Completato
- Chiarito il ricarico di `30 ml · PP · NBN` per Bettina: `ricarico_costi_ind` 30% + `ricarico_vendite` `doppio80` = ×3,6 (+260%); campo "Ricarico vendite" 180/160/140 non usato dalle prime 3 fasce (verifica formule Excel). Bozza mail pronta.
- Aggiunte 3 righe alla legenda in `app/src/pages/AdminPage.tsx`; commit `d470a59`, merge `5895d57`, push OK, `0 0` vs `origin/main`.
- Verifiche da `app/`: `npm test` (1932 legacy + 5104 costi correnti + costs + imballi), `npm run typecheck`, `npm run build` OK.
- Stato DB live verificato in lettura: 120 config, 5 materiali, 3 colori, 12 capacità, 11 fasce, 5 profili, imballi fissi valorizzati, costi orari 40/20/15.
- Documentazione allineata ai fatti: `README.md`, `docs/overview.md`, `docs/project/overview.md`, `docs/project/runbook.md`, `docs/project/project-status.json`, `docs/changelog.md`, `PROJECT_AI_NOTES.md`.
- Deploy on-prem eseguito e verificato: legenda aggiornata in produzione su `http://listini.vetrodom.local` (immagine `5895d57-onprem`, HTTP 200); backup `listini-src-20261218.tgz` + tag `rollback-20261218`, swap e reload nginx OK.
- Accesso Bettina completato: account esistente `b.solitodesolis@vetronaviglio.it` con `role: admin`; URL interno risolve e risponde HTTP 200; VPN aziendale già disponibile e password verificata dall'utente il 18/12. Nessun nuovo utente, nessun reset password, nessun cambio rete.

### Da fare / miglioramenti futuri
- Migration `0008_prezzo_aggiornato_at.sql` NON applicata al DB live (colonna assente) → gate umano.
- Ricevere Excel aggiornato da Federico e conferma costo master CUSTOM (oggi 30).
- Account Rosanna Pezzion (`r.pezzoni@vetronaviglio.it`) da creare su Supabase Auth.
- Invio manuale della mail a Federico e a Bettina (bozze in chat, nessun invio automatico).
- Rotazione anon key (esposta in chat 31/08): rigenerare la legacy anon key e aggiornare il secret GitHub `SUPABASE_ANON_KEY`.
- Nota sicurezza: la select REST su `imballo_fissi` risponde anche con anon key (RLS select non restrittiva).

### Prossimo step operativo
- Confermare con l'utente ruolo di Bettina (admin vs commerciale) e indirizzo email, poi procedere con accesso rete + account e smoke test. Non toccare auth/deploy/infra/secrets senza conferma esplicita.
