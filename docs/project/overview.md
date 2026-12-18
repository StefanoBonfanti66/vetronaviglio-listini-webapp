# Project Overview — Vetronaviglio Listini Webapp

Vista PM sintetica. Riferimento primario: [../overview.md](../overview.md).

## Stato

| Area | Stato |
|---|---|
| Commerciale | `validazione_cliente` — brief compilato; in attesa Excel aggiornato, conferma master CUSTOM e appuntamento validazione. Chiarimento ricarico vendite inviato a Bettina via email (18/12) |
| Operativo | `produzione` — UI completa, motore prezzi testato (1932 legacy + 5104 costi correnti), admin CRUD, 120 config, deploy on-prem in produzione (http://listini.vetrodom.local). Migration 0008 non ancora applicata (gate umano) |
| Amministrativo | `inattivo` — progetto gratuito; accesso on-prem da gestire (account Supabase Auth) |

## Obiettivo MVP

Selettore materiale / colore / capacità → prezzi di vendita allineato e rinfusa (coerenti con l'excel), con login e pagina admin per gestire i dati di listino.

## Decisioni confermate (2026-08-03)

- PETG/PE PCR: selezionabili ma vuoti (dati futuri via excel)
- Niente excel a runtime → pagina admin CRUD dedicata
- 11 fasce quantità in tabella
- Login richiesto (Supabase Auth)
- Deploy on-prem in produzione (http://listini.vetrodom.local); il vecchio deploy Vercel non è più attivo
- Plus: vista breakdown del calcolo prezzi
- Stampa/export PDF del listino calcolato
- [2026-11-17] Formato 400 ml: eredità dei parametri del 300/350 dello stesso materiale/colore (conferma Federico)

## Realizzato (2026-08-03/04)

- Schema Supabase (`0001_init.sql` + `0002_capacities_enabled.sql`, 6 tabelle + RLS) e seed (4 materiali, 2 colori, 12 capacità, 11 fasce, 44 config).
- Motore prezzi (`app/src/lib/pricing.ts`): replica formule excel; 1932/1932 check vs valori reali.
- Import excel (`scripts/import_listino.py` → `supabase/seed/listino_seed.json`).
- UI: login, pagina prezzi con select + tabella 11 fasce + breakdown, pagina admin CRUD (materie prime, imballo, parametri macchina allineato/rinfusa editabili).
- Percorso B: admin come unica fonte dati — CRUD config listino + anagrafiche (materiali/colori/capacità) + fasce, toggle attivo/disattivo live.
- DB su nuovo project Supabase `fkjaqhydotxubxnieguh`; 3 utenti auth creati (f.rosi, b.solitodesolis admin; f.ruffini commerciale).
- Tema e identità visiva Vetronaviglio (uniformità con ecommerce); responsive mobile/tablet.

## Prossimo passo

1. Abilitare l'accesso di Bettina dal portatile: verificare raggiungibilità di `listini.vetrodom.local` dalla sua rete e creare/verificare il suo account Supabase Auth con ruolo adatto (conferma umana, credenziali fuori repo).
2. Ottenere Excel aggiornato da Federico e conferma del costo master CUSTOM (oggi 30).
3. Applicare la migration `0008_prezzo_aggiornato_at.sql` al DB live con gate umano, poi preparare il prospetto finale delle variazioni di prezzo e fissare l'incontro di validazione.
