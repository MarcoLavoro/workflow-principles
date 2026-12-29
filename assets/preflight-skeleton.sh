#!/usr/bin/env bash
# Scheletro di preflight (principio P1): tre verifiche prima di un test.
# Copialo nel progetto e riempi le tre funzioni check_*: qui sono segnaposto che non controllano
# nulla. Gli esempi commentati sono per un servizio web; adattali al tuo ambiente.
#
# Due modi:
#   avviso (default)        stampa gli avvisi su stdout ed esce 0: il test parte lo stesso.
#   blocco PREFLIGHT_BLOCK=1  scrive gli avvisi su stderr ed esce 2: il test non parte.
# Si comincia in avviso. Si passa al blocco dopo un periodo senza falsi positivi: un blocco che
# sbaglia insegna a scavalcarlo, e a quel punto non protegge piu'.
#
# Il modo piu' semplice di farlo scattare da solo: metterlo davanti al comando di test
# (es. "pretest": "bash preflight.sh" in package.json, o un target da cui `test` dipende).
# Altri agganci: references/harness.md.
set -u

warnings=()
warn() { warnings+=("$1"); }

# (a) L'istanza che sta per eseguire e' quella della copia che hai modificato?
check_instance() {
  # Esempio: il server in ascolto e' partito da questa cartella?
  #   pid=$(lsof -ti tcp:3000 | head -n 1)
  #   [ -n "$pid" ] || { warn "nessun server in ascolto sulla porta 3000"; return; }
  #   [ "$(lsof -a -p "$pid" -d cwd -Fn | sed -n 's/^n//p')" = "$PWD" ] \
  #     || warn "il server sulla porta 3000 non e' partito da $PWD"
  :
}

# (b) La compilazione o la build e' finita ed e' aggiornata?
check_build() {
  # Esempio: c'e' un sorgente piu' recente dell'artefatto?
  #   [ -f dist/app.js ] || { warn "dist/app.js non esiste: build mai fatta"; return; }
  #   [ -z "$(find src -newer dist/app.js -print -quit)" ] \
  #     || warn "src/ e' piu' recente di dist/app.js: build non aggiornata"
  :
}

# (c) L'artefatto aperto (configurazione, profilo, database) e' quello previsto?
check_target() {
  # Esempio: la configurazione attiva punta all'ambiente di test?
  #   grep -q '^APP_ENV=test$' .env || warn ".env non punta all'ambiente di test"
  :
}

check_instance
check_build
check_target

if [ "${#warnings[@]}" -eq 0 ]; then
  exit 0
fi
if [ "${PREFLIGHT_BLOCK:-0}" = "1" ]; then
  printf '[preflight] %s\n' "${warnings[@]}" >&2
  exit 2
fi
printf '[preflight] %s\n' "${warnings[@]}"
exit 0
