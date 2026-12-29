---
name: workflow-principles
description: >-
  Principi di metodo portabili, ricavati misurando un progetto reale: preflight dell'ambiente prima di ogni test, osservare prima di modificare, fonte autorevole per i log, forma canonica per gli strumenti fragili, budget del percorso caldo, igiene della memoria. Usala all'INIZIO di un progetto o quando si imposta/riconfigura il modo di lavorarci («come imposto questo progetto», «quali regole metto nel CLAUDE.md», «che hook mi servono», «stiamo bruciando giri di test», «abbiamo riscoperto lo stesso workaround») e per decidere cosa rendere deterministico con un hook o una mod invece di scriverlo in prosa. NON è per scrivere codice né per misurare i costi del metodo (→ workflow-audit).
---

# Principi di flusso di lavoro

Dodici regole di metodo. Ognuna nasce da un costo osservato, non da una preferenza. I numeri citati sono osservazioni dell'autore su **un solo progetto** (94 sessioni misurate): esempi, non medie. Per rifarli sul tuo: skill `workflow-audit`, se installata.

> **La premessa che regge tutto**: una regola scritta in prosa è **una richiesta, non una garanzia**. Sul progetto misurato la stessa regola, scritta in due posti diversi, è stata violata 84 volte; una regola nel `CLAUDE.md` è stata violata per cinque turni di fila. Ciò che deve valere davvero va reso **deterministico** (hook, script, template); la prosa serve a far capire il perché, non a farlo rispettare.

## I dodici principi

Una riga ciascuno: spesso basta. Motivo, numeri, esempi e modo di applicarlo → `references/principles.md`, solo il principio che serve.

| | Principio | In una riga |
|---|---|---|
| P1 | Preflight prima di ogni test | Uno script verifica istanza giusta, build finita, artefatto atteso: un ambiente sbagliato non va scambiato per un difetto del codice |
| P2 | Osservare prima di modificare | Difetto visibile solo a runtime → prima una fotografia dello stato, a zero modifiche |
| P3 | Fonte autorevole per i log | Il file scritto dal processo, filtrato; il tool comodo solo come conferma: vuoto non vuol dire "nessun errore" |
| P4 | Forma canonica per gli strumenti fragili | Un solo template d'invocazione con i workaround dentro, così non si riscoprono |
| P5 | Documentazione interna, poi le persone | Cerca nelle specifiche prima di scrivere una richiesta; le bozze hanno una scadenza |
| P6 | Budget del percorso caldo | Tetto in caratteri a ciò che si legge ogni sessione; stato spezzato in ADESSO e RIFERIMENTO |
| P7 | Storia append-only | Si cerca, non si legge; la regola sta dove viene letta sempre |
| P8 | Costo fisso d'avvio | Dimensione × numero di sessioni; ciò che serve solo alla prima sessione non si carica nelle altre |
| P9 | Lettura mirata e una sola volta | Intervalli invece di file interi; niente riletture difensive |
| P10 | Pulizia preventiva | Soglie controllate all'avvio, non a fine sessione; il controllo avvisa e chiede |
| P11 | Bonifica nello stesso giro | Capita una classe di difetto: passata su tutte le occorrenze, o task tracciato |
| P12 | Igiene della memoria | Un file = un fatto, col perché; lo stato di progetto non sta in memoria |

Sulla **verifica differita** (lavoro scritto e mai eseguito): costa, ma un divieto «massimo un blocco non verificato» non è raccomandato; al più un contatore informativo. Motivo → `references/principles.md` §Sulla verifica differita.

## Se si adotta una cosa sola

**P1 + P2**: preflight dell'ambiente e osservazione prima della modifica. Colpiscono le due situazioni in cui si lavora convinti su premesse false: ambiente diverso da quello che si crede, causa diversa da quella che si ipotizza. Valgono ovunque, non solo in un motore di gioco: i test che girano contro il server vecchio sono P1, il timeout alzato prima di aver guardato i log è P2.

## Come applicarli: cosa esiste già

Un principio senza il pezzo che lo fa scattare resta prosa. Prima di scrivere un hook o una regola nuova, guarda se c'è già. Skill e mod della colonna «Dove» sono facoltative: il pezzo c'è **se sono installate** accanto a questa.

| Principio | Pezzo pronto | Dove |
|---|---|---|
| P1 preflight | hook `PreToolUse` warn-only: progetto aperto, assembly non stale, scena attesa | `../unity-project-mapper/assets/preflight-play.ps1`; fuori da Unity `assets/preflight-skeleton.sh` (tre verifiche, uscita 0, promozione a uscita 2 dopo un periodo senza falsi positivi) |
| P2 osservare prima | gate runtime + marcatore `🎮[RUNTIME]` nella mappa | `precision` (principio 7) · `unity-project-mapper` |
| P4 forma canonica | template d'invocazione con i divieti già pagati | `../unity-project-mapper/assets/runcommand-template.md` |
| P6 · P7 · P10 budget, storia, pulizia | soglie in caratteri controllate all'avvio e a ogni scrittura | `../project-mapper/assets/housekeeping-check.ps1` + `pmap-guard-hook.json` (uguali in `unity-project-mapper`) |
| P8 costo d'avvio | wizard separato dalla skill d'uso; `SKILL.md` come indice con il dettaglio in `references/`; `disable-model-invocation: true` su ciò che si lancia solo a mano | skill `*-setup` · `caveman` |
| P11 bonifica | passata di fine task sui soli file toccati | `cleanup-discipline` |
| Premessa: prosa → deterministico | **mod** invece di regole da ricordare: lo stile di risposta nel system prompt, lo stop a soglia di contesto con handoff sulla mappa | mod `terse-enforcer` · mod `context-guard` |
| Misura prima/dopo | conteggi dai transcript di tutto il progetto; per la sessione in corso bastano `/context` e `/skill-doctor` | `workflow-audit` |

**Se il pezzo manca**, la forma resta quella: P1 → copia `assets/preflight-skeleton.sh` nel progetto e riempi le tre verifiche; P4 → un file con l'unica invocazione che funziona e i divieti accanto; P6·P7·P10 → un controllo di dimensione sui file letti a ogni sessione, lanciato all'avvio; P11 → la passata a mano sui file toccati.

Scala di scelta, dal più al meno affidabile: **mod o hook** (scatta da solo) → **skill** (va invocata) → **riga nel `CLAUDE.md`** (va ricordata). Una regola che deve valere sempre non sta sull'ultimo gradino.

## File della skill

- `references/principles.md`: il testo completo dei dodici principi. Aprila sul principio che serve, non intera.
- `references/harness.md`: fonti ufficiali e limiti dell'harness, cos'è una mod, come agganciare un controllo. Aprila quando citi un limite ufficiale o scegli tra hook, mod e script.
- `assets/preflight-skeleton.sh`: scheletro di P1 da copiare nel progetto. Aprilo quando serve un preflight e non c'è già.
