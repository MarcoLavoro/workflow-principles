# Note sull'harness: Claude Code

Tutto ciò che in questa skill dipende dallo strumento, in un posto solo. I principi valgono con
qualunque agente; i numeri e i meccanismi qui sotto sono quelli di **Claude Code**, letti nella
documentazione ufficiale (https://code.claude.com/docs) a dicembre 2026. Cambiano tra le
versioni: prima di citarli come attuali, ricontrolla la pagina.

## Perché la prosa non basta: cosa dice la documentazione

- La panoramica delle funzioni lo dice così: scrivere «non modificare mai .env» nel `CLAUDE.md`
  o in una skill è **una richiesta, non una garanzia**; un hook `PreToolUse` che blocca la
  modifica è l'applicazione della regola. È la premessa di questa skill.
- Pagina sulla memoria: ogni `CLAUDE.md` andrebbe tenuto **sotto le 200 righe**; un file più
  lungo occupa più contesto e viene seguito meno.
- Buone pratiche: per **far rispettare** una regola serve un hook che esegue un comando. Gli
  hook di tipo `prompt` e `agent` passano da un modello: non sono deterministici.

Le due osservazioni citate in `SKILL.md` (84 violazioni, cinque turni di fila) sono dell'autore
su un solo progetto: confermano la documentazione, non la sostituiscono.

## Limiti ufficiali utili per P6, P8 e P12

| Cosa | Limite | Principio |
|---|---|---|
| `CLAUDE.md` | consigliate meno di 200 righe per file | P6 |
| `.claude/rules/*.md` con `paths:` | si carica solo quando si lavora sui file che corrispondono | P6 |
| `MEMORY.md` (indice della memoria) | ne vengono caricate le prime 200 righe o 25 KB | P12 |
| Elenco delle skill | di norma l'1 % della finestra, e al massimo 1 536 caratteri per voce: oltre, le descrizioni vengono accorciate | P8 |
| Skill dopo una compattazione | l'ultima invocazione di ognuna viene riattaccata: fino a 5 000 token l'una, 25 000 in tutto | P8 |
| `AGENTS.md` | letto da solo soltanto se nel progetto manca un `CLAUDE.md` | P6 |

Per vedere i numeri veri di una sessione: `/context` (cosa riempie la finestra adesso) e
`/skill-doctor` (peso e uso di ogni skill). Per un progetto intero: skill `workflow-audit`, se
installata.

## Come far scattare un controllo da solo

Dal più semplice al più invasivo:

1. **Davanti al comando.** Se il test è un comando (`npm test`, `make test`, `pytest`), il
   preflight va lì: `pretest` in `package.json`, un target da cui `test` dipende. Vale con
   qualunque agente e anche per le persone. L'uscita finisce nel risultato del comando, che il
   modello legge.
2. **Hook `PreToolUse`** in `.claude/settings.json`, quando il test non è un comando (per
   esempio un tasto premuto in un editor attraverso un server MCP). Con uscita 2 l'azione è
   bloccata e il modello legge ciò che lo script scrive su stderr. Con uscita 0 il testo
   scritto su stdout non arriva al modello: per un avviso che non blocca serve il JSON con
   `additionalContext`. Un esempio completo è
   `../../unity-project-mapper/assets/preflight-play.ps1`, se quella skill è installata.
3. **Mod.** Una mod è un plugin di Claude Code con un file d'ingresso, il modulo degli hook:
   codice che gira dentro l'harness e può cambiare il system prompt, fermare la sessione,
   aggiungere comandi. Serve quando la regola riguarda **ogni** risposta (uno stile, una soglia
   di contesto) e non una singola azione. Documentazione:
   https://code.claude.com/docs/en/plugins/mods/overview

Qualunque strada si scelga, si parte in avviso e si passa al blocco dopo un periodo senza falsi
positivi: `../assets/preflight-skeleton.sh` ha già i due modi.
