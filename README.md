# Music Lab Studio v0.1

PWA musicale senza dipendenze esterne. Web Audio, sequencer a quattro battute, accordi, arpeggio, basso, pad, piano roll, cinque voci drum, mixer, delay, export MIDI SMF1 e WAV PCM stereo 44.1 kHz. La memoria locale conserva il progetto corrente; per più progetti usa JSON o cloud. L'account cloud non rimane connesso dopo il refresh (sessione in memoria), il salvataggio cloud è manuale e l'ultima scrittura prevale. I motori sono originali semplificati; non emulano esattamente synth hardware. Non ancora disponibili: arrangiamento oltre quattro battute, sample import, parameter lock, granular, Web MIDI, riverbero, probabilità per step.

## Pubblicazione
1. Estrai lo ZIP e carica tutti i file nella root del repository (non dentro una sottocartella).
2. GitHub Settings → Pages → Build and deployment → Deploy from a branch → main / (root) → Save.
3. URL previsto: https://vaivavalo.github.io/Musiclab-Studio/ (verifica l'indirizzo effettivo nella pagina Settings → Pages).
4. Supabase → Authentication → URL Configuration: imposta Site URL con l'indirizzo effettivo. Aggiungilo anche alle Redirect URLs. Verifica che il provider Email sia abilitato; registrati dal pannello Cloud e conferma l'email se richiesto. Rientra nell'app e accedi.
5. Android: Chrome → menu → Installa app/Aggiungi alla schermata Home. iOS: Safari → Condividi → Aggiungi alla schermata Home.

## Uso locale
Avvia un server statico dalla cartella estratta (`python -m http.server 8000`) e apri http://localhost:8000. Per la sola composizione funziona anche aprendo index.html, ma service worker e funzioni cloud possono richiedere HTTPS o localhost. Il primo Play deve essere un gesto dell'utente. Il browser può sospendere l'audio in background.

## Supabase
La tabella public.music_projects è già stata creata sul progetto Musiclab-Studio con quattro policy RLS per proprietario e permessi solo authenticated. `schema.sql` è una copia documentale della migrazione già applicata, non eseguirla nuovamente. Nel codice è inclusa solo la publishable key, che è pubblica per definizione; non inserire password database, service_role o secret key nel repository.


## v0.2.0 — Track editor
Selezione traccia/battuta, piano roll a due ottave, velocity per step e nota, override locali, inviluppo ADSR, waveform, detune, FM ratio/index, vibrato, filtro e pitch. I progetti v1 sono migrati automaticamente senza modificare lo schema Supabase. Il test iOS rimane disponibile.
