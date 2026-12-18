---
title: "Vetronaviglio Listini Webapp"
slug: vetronaviglio-listini-webapp
project_type: internal
commercial_status: validazione_cliente
operational_status: produzione
administrative_status: inattivo
client: Vetronaviglio s.r.l.
owner: Zetabytenexus
last_updated: 2026-12-18
mcp_profile: onprem
---

# Vetronaviglio Listini Webapp

Web app che permette ai commerciali di Vetronaviglio di ottenere il prezzo di vendita **allineato** e **alla rinfusa** dei prodotti (flaconi/vasi) selezionando materiale, colore e capacità, senza consultare il foglio Excel.

## Contesto

Vetronaviglio è un produttore di packaging primario per il beauty (Bareggio MI). I commerciali oggi leggono i prezzi dal file `Nuovo Listino Plastica_06 2025_Rev01.xlsx` (colonne AC = prezzo allineato, AD = prezzo rinfusa). La richiesta di Federico Rosi (Direzione Qualità/R&D) è uno strumento web che replichi quella logica.

## Obiettivo

MVP di una web app dove il commerciale seleziona **materiale** (PP, PE, PETG, PE PCR), **colore** (Colorato Custom, nero, bianco, neutro) e **capacità** (30–1000 ml) e ottiene i due prezzi di vendita per le fasce di quantità, con login e gestione dati via pagina admin.

## Stack tecnico

- **Frontend:** React 19 + TypeScript + Vite + TailwindCSS v4 (da triathlon-starter)
- **Backend/DB/Auth:** Supabase **self-hosted on-prem** (`http://192.168.24.132:8000`, container `supabase-db`), Postgres con RLS; scritture solo admin
- **Sorgente iniziale dati:** `data/listini/Nuovo_Listino_Plastica_06-2025_Rev01.xlsx` (import bootstrap; niente excel a runtime)
- **Admin:** pagina dedicata per gestire i dati di listino (materiali, colori, capacità, pesi, lotti, imballi, costi, parametri, fasce)
- **Calcolo prezzi:** motore applicativo che replica le formule dell'excel (dati base → costi → prezzo allineato/rinfusa), con vista dettaglio breakdown
- **Deploy:** on-prem `http://listini.vetrodom.local` (`app-dev-01`, container `listini-webapp`, rete `intranet_proxy` + nginx). Il vecchio deploy Vercel non è più la produzione.

## Stato attuale

- Lead ricevuto (email Federico Rosi 03/08/2026), brief compilato in `docs/leads/`
- Excel sorgente copiato in `data/listini/` e analizzato (44 fogli)
- UI completa (login, prezzi con breakdown, admin CRUD), tema Vetronaviglio, responsive mobile/tablet; admin = unica fonte dati
- **DB on-prem self-hosted** (`192.168.24.132:8000`, container `supabase-db`). Stato verificato via REST in lettura il 18/12/2026: **120 configurazioni**, 5 materiali (PP, PE, PETG, PE_PCR, BIOBASED), 3 colori (NBN, COL, CUSTOM), 12 capacità, 11 fasce, 5 profili, 4 costi imballo fissi valorizzati, 3 parametri costi orari globali (attrezzista 40, operatore 20, macchina 15), 3 voci in `price_change_log`.
- Migrazioni presenti/schema verificato: 0001–0007, 0009, 0010. **Migration `0008_prezzo_aggiornato_at.sql` NON applicata** (colonna `prezzo_aggiornato_at` assente): richiede gate umano.
- Conferma funzionale Federico (17/11): per il formato **400 ml** si ereditano i parametri del 300/350 dello stesso materiale/colore.
- **Deploy on-prem in produzione** (26/10): http://listini.vetrodom.local. Verifiche 18/12: `npm test` (1932 legacy + 5104 costi correnti + costs + imballi), typecheck e build OK.
- **Ricarico vendite (18/12):** per le prime 3 fasce la regola `doppio80` applica sempre costo × 3,6 (+260%) e non legge il campo "Ricarico vendite" (180/160/140, residui dell'Excel). Legenda admin aggiornata e pushato.
- Gap / prossimi step: accesso di Bettina dal portatile (account Auth + raggiungibilità URL interno), Excel aggiornato da Federico, conferma costo master CUSTOM (oggi 30), account Rosanna Pezzion da creare, applicazione migration 0008 con gate umano, rotazione anon key, allineamento eventuali documenti residui.

## Documentazione operativa

Vedi `docs/_INDEX.md` per l'indice completo.
