# Principi di flusso di lavoro: testo completo

Il dettaglio di ogni principio: il costo osservato da cui nasce e come si applica. L'indice sta in SKILL.md; qui si apre solo il principio che serve (`Grep "P4 ·"` → `Read` con offset).

**Da dove vengono i numeri.** Sono osservazioni dell'autore su un solo progetto (94 sessioni misurate): valgono come esempi del costo, non come medie né come previsioni per un altro progetto. I pesi in token sono **stime** (caratteri ÷ 4). Limiti e meccanismi che dipendono dallo strumento → `harness.md`.

## Tempistiche — dove si bruciano i giri

**P1 · Preflight prima di ogni test.** Tre verifiche automatiche, in uno script: (a) l'istanza che sta per eseguire è quella della copia che hai modificato; (b) la compilazione/build è finita; (c) l'artefatto aperto (scena, configurazione, profilo) è quello previsto. Senza, si scambia un ambiente sbagliato per un difetto del codice — la classe di errore più costosa che esista, perché ogni tentativo sembra fallire per un'altra ragione. È il caso tipico della premessa: un controllo automatico al posto di una regola da ricordare.

*Esempi.* Servizio web: il server in ascolto è partito da questa cartella, `dist/` è più recente di `src/`, `.env` punta all'ambiente di test. CLI: il binario nel `PATH` è quello appena compilato e non una versione installata prima. Motore di gioco: il progetto aperto nell'editor è questa copia, la compilazione è finita, la scena è quella attesa. Scheletro pronto: `../assets/preflight-skeleton.sh`. Si parte in avviso e si passa al blocco dopo un periodo senza falsi positivi.

**P2 · Osservare prima di modificare.** Per un difetto visibile solo a runtime, il **primo** intervento è una fotografia dello stato, a **zero modifiche**. Nessun parametro si cambia al primo giro. I fatti verificabili solo a runtime vanno marcati nella knowledge base, e il marcatore deve essere **bloccante**, non informativo.

*Esempi.* Un bottone che a volte non risponde solo in produzione: prima i log di quella richiesta e lo stato della sessione, poi il timeout. Una CLI che esce con codice 1 solo sulla macchina di build: prima l'esecuzione con il log dettagliato e le variabili d'ambiente stampate, poi il codice.

**P3 · Fonte autorevole per i log.** Leggi il file di log scritto dal processo, filtrato per il prefisso del progetto e per finestra temporale. Il tool comodo resta ammesso **solo come conferma**: quando è cieco restituisce vuoto, e vuoto non significa "nessun errore". In breve: una sola fonte di verità, le altre confermano.

**P4 · Forma canonica per gli strumenti fragili.** Un template unico d'invocazione che incorpora tutti i workaround noti (costrutti vietati, alias necessari, versione da non superare, ritentativo dopo reload). Si invoca solo così. Il problema non è mai la fragilità in sé — è che il workaround viene **riscoperto** invece che applicato di default.

**P5 · Documentazione interna, poi le persone.** Prima di redigere qualunque richiesta: ricerca testuale nelle specifiche. In un'osservazione dell'autore, **11 finding su 13** avevano risposta nella documentazione, e le mail erano già state scritte. Scadenza esplicita sulle bozze: non inviata entro N giorni → si rivaluta o si butta. Una bozza ferma non è lavoro in corso, è lavoro perso — e a volte scade prima di poter essere consegnata.

## Token e contesto

**P6 · Budget del percorso caldo.** Fissa un tetto in caratteri a ciò che viene letto **ogni** sessione, e rispettalo per costruzione: il file di stato volatile va spezzato in **ADESSO** (task corrente, bloccanti, trappole — piccolo, caldo) e **RIFERIMENTO** (blocchi chiusi — freddo, on-demand). È il contesto a strati: poco e sempre, il resto su richiesta. I tetti ufficiali dello strumento per i file letti a ogni sessione → `harness.md`.

**P7 · Storia append-only: si cerca, non si legge.** Il registro cronologico non entra mai nel percorso di lettura: ricerca mirata per identificativo. La regola va scritta **dove viene letta sempre**, non nel file che regola — altrimenti non la vede nessuno.

**P8 · Costo fisso d'avvio.** Ciò che si carica a ogni sessione va misurato come **dimensione × numero di sessioni** e ridotto al minimo utile. Un corpo di istruzioni che serve solo alla **prima** sessione (setup, discovery, bootstrap) non deve essere caricato nelle successive: va invocato esplicitamente quando serve. Sul progetto misurato questa sola voce valeva ~400 000 token di **peso stimato**. Una skill grossa pesa anche dopo aver finito: cosa succede dopo una compattazione → `harness.md`.

**P9 · Lettura mirata e una sola volta.** Su file già coperti dalla mappa, leggi intervalli mirati invece del file intero; leggi prima di modificare, una volta sola. Ogni rilettura difensiva è contesto pagato due volte.

**P10 · Pulizia preventiva, non postuma.** Soglie di dimensione controllate automaticamente **all'avvio** della sessione, non alla fine: a fine sessione l'avviso arriva quando i file gonfi sono già stati letti per tutta la sessione — costo pagato, contesto pieno, cioè il momento in cui potare costa di più. Meglio una soglia bassa con potature frequenti che una potatura grande a danno avvenuto. Il controllo però **avvisa e chiede**: se il momento è sbagliato (refactor aperto, urgenza), la potatura si rimanda — un guard che pota di sua iniziativa dirotta la sessione.

## Qualità

**P11 · Bonifica nello stesso giro della scoperta.** Quando capisci una **classe** di difetto, o esegui subito la passata su tutte le occorrenze, o apri un task tracciato. Un conteggio di occorrenze residue dentro un documento non è un piano: il gotcha resta latente e ritorna.

**P12 · Igiene della memoria persistente.** Un file di memoria = **un fatto**, con il perché e come applicarlo. Non è il posto per lo stato di progetto: lo stato duplica la knowledge base, diverge e invecchia in silenzio. L'indice della memoria è in contesto a ogni sessione e ha un tetto oltre il quale non viene caricato → `harness.md`. I riferimenti tecnici stabili e voluminosi appartengono alla mappa del progetto.

## Sulla verifica differita

Accumulare lavoro scritto e mai eseguito ha un costo reale: in un caso osservato dall'autore, cinque lotti di fila con test verdi ma mai provati davvero hanno concentrato tutta la verifica in un'unica sessione, nel giorno peggiore.

**Ma la regola "massimo un blocco non verificato in coda" non è raccomandata come blocco.** Su molti flussi è legittimo scrivere più pezzi prima di poterli provare, e una regola che si sa già di dover scavalcare allena l'abitudine a scavalcare — indebolendo anche P1 e P2, che invece devono reggere. Se serve, la forma giusta è un **contatore informativo a fine sessione**, mai un divieto.
