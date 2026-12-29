<p align="center"><img src=".github/banner.svg" alt="workflow-principles: Dodici regole per impostare il lavoro" width="100%"></p>

# workflow-principles

**Dodici regole per impostare il lavoro con Claude Code.** Cosa controllare prima di un test, quali regole scrivere nel `CLAUDE.md`, cosa conviene automatizzare. Ogni regola nasce da un costo osservato.

> **In English:** twelve portable working principles for Claude Code projects: preflight before tests, observe before changing, budget what is read every session, and turn rules that must hold into hooks. The skill is written in Italian.

## L'idea di fondo

> Una regola scritta in prosa è **una richiesta, non una garanzia**.

Nel progetto da cui nasce questa skill, la stessa regola, scritta in due posti, è stata violata 84 volte. Quello che deve valere sempre va affidato a qualcosa che scatta da solo:

```mermaid
flowchart LR
    A["Riga nel CLAUDE.md<br/>va ricordata"] --> B["Skill<br/>va invocata"] --> C["Hook o mod<br/>scatta da solo"]
```

*Da sinistra a destra: dal meno al più affidabile.*

## I dodici principi

| | Principio | In breve |
|:---:|---|---|
| **P1** | Controllo prima di ogni test | Istanza giusta, build finita, file atteso: un ambiente sbagliato non è un difetto del codice |
| **P2** | Osservare prima di modificare | Se il difetto si vede solo in esecuzione, prima una fotografia dello stato |
| **P3** | Una fonte autorevole per i log | «Vuoto» non vuol dire «nessun errore» |
| **P4** | Una forma sola per gli strumenti fragili | Un modello con dentro i rimedi già scoperti |
| **P5** | Prima i documenti, poi le persone | Si cerca nelle specifiche prima di scrivere una richiesta |
| **P6** | Un tetto a ciò che si legge sempre | Lo stato si divide in «adesso» e «riferimento» |
| **P7** | La storia si aggiunge, non si rilegge | Ci si cerca dentro |
| **P8** | Costo fisso d'avvio | Dimensione × numero di sessioni |
| **P9** | Lettura mirata, una volta sola | Intervalli, non file interi |
| **P10** | Pulizia preventiva | Soglie controllate all'avvio, non alla fine |
| **P11** | Correggere nello stesso giro | Capito un tipo di difetto, si sistemano tutti i casi |
| **P12** | Igiene della memoria | Un file, un fatto, con il suo perché |

**Se ne adotti solo due, scegli P1 e P2.** Colpiscono i casi in cui si lavora convinti di una cosa falsa: ambiente diverso da quello che si crede, causa diversa da quella che si ipotizza.

## Installazione

I comandi sono gli stessi su Windows (PowerShell), macOS e Linux:

```bash
git clone https://github.com/MarcoLavoro/workflow-principles "$HOME/.claude/skills/workflow-principles"
```

Poi apri una sessione nuova di Claude Code. Per averla in un solo progetto, usa `.claude/skills/` dentro il progetto al posto di `$HOME/.claude/skills/`.

Per aggiornarla: `git -C "$HOME/.claude/skills/workflow-principles" pull`. Il nome della cartella deve restare `workflow-principles`.

## Come si usa

Scrivi `/workflow-principles` all'inizio di un progetto, o quando si ripetono gli stessi errori:

- «come imposto questo progetto?»
- «quali regole metto nel CLAUDE.md?»
- «che hook mi servono?»
- «abbiamo riscoperto lo stesso workaround»

Per partire subito da P1, copia [`assets/preflight-skeleton.sh`](assets/preflight-skeleton.sh) nel progetto e riempi le tre verifiche. All'inizio avvisa soltanto; quando non dà più falsi allarmi puoi farlo bloccare.

## Cosa c'è dentro

| File | A cosa serve |
|---|---|
| [`SKILL.md`](SKILL.md) | I dodici principi in breve e quali pezzi già pronti li applicano |
| [`references/principles.md`](references/principles.md) | Motivo, numeri ed esempi di ogni principio |
| [`references/harness.md`](references/harness.md) | Hook, mod e script: limiti e come agganciarli |
| [`assets/preflight-skeleton.sh`](assets/preflight-skeleton.sh) | Lo scheletro del controllo prima dei test |

## Requisiti e limiti

- Nessuna dipendenza. Lo scheletro richiede bash e va riempito: così com'è non controlla nulla.
- I numeri citati vengono da **un solo progetto** dell'autore, 94 sessioni. Sono esempi, non medie. Per misurare il tuo c'è [`workflow-audit`](https://github.com/MarcoLavoro/workflow-audit).
- Alcuni pezzi citati stanno in altre skill o mod: servono solo se vuoi quei pezzi.

## Le altre skill

| Skill | Cosa fa |
|---|---|
| [`cleanup-discipline`](https://github.com/MarcoLavoro/cleanup-discipline) | Pulizia di fine lavoro e controllo dei segreti nei commit |
| [`precision`](https://github.com/MarcoLavoro/precision) | Una fonte per ogni dato, niente «funziona» senza averlo eseguito |
| [`project-mapper`](https://github.com/MarcoLavoro/project-mapper) | Usa e aggiorna la mappa di un progetto |
| [`project-mapper-setup`](https://github.com/MarcoLavoro/project-mapper-setup) | Crea la mappa di un progetto |
| [`unity-project-mapper`](https://github.com/MarcoLavoro/unity-project-mapper) | Usa e aggiorna la mappa di un progetto Unity |
| [`unity-project-mapper-setup`](https://github.com/MarcoLavoro/unity-project-mapper-setup) | Crea la mappa di un progetto Unity |
| [`doc-distiller`](https://github.com/MarcoLavoro/doc-distiller) | Da PDF, Word, Excel e immagini a specifiche con le fonti |
| [`workflow-audit`](https://github.com/MarcoLavoro/workflow-audit) | Misura dove finiscono i token nelle sessioni |

## Licenza

Copyright (c) 2026 MarcoLavoro. [PolyForm Strict 1.0.0](LICENSE.md): puoi usare la skill per scopi non commerciali. Non puoi ridistribuirla, modificarla né crearne opere derivate.
