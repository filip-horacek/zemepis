# Zeměpis – procvičování

Kvíz z hlavních měst, jazyků, měn, řek a pohoří (Evropa, Amerika, Asie, Česko).
Žáci se přihlašují e-mailem a heslem, výsledky se ukládají do Supabase.

## Soubory

- `index.html` – celá aplikace
- `config.js` – adresa a veřejný klíč Supabase (vyplnit)
- `supabase.sql` – tabulka s výsledky a pravidla přístupu (spustit jednou)

## Nastavení (jednou)

1. **Supabase projekt:** na supabase.com vytvoř nový projekt jen pro zeměpis.
2. **Tabulka:** SQL Editor -> New query -> vlož obsah `supabase.sql` -> Run.
3. **Klíče:** Project Settings -> API. Zkopíruj *Project URL* a *anon / publishable* klíč do `config.js`.
   Klíč `service_role` nikam nedávej.
4. **Adresa stránky:** Authentication -> URL Configuration:
   - *Site URL* = adresa aplikace, např. `https://TVOJE-JMENO.github.io/zemepis/`
   - *Redirect URLs* = tatáž adresa (bez ní nebude fungovat odkaz z e-mailu pro reset hesla)
5. **Nahrání:** nahraj tyto soubory do veřejného repozitáře na GitHubu.
   Settings -> Pages -> Deploy from a branch -> `main` / `/ (root)`.

## Poznámky

- Supabase posílá e-maily z vlastního serveru jen v malém množství za hodinu. Pro víc žáků
  nastav v Authentication -> SMTP vlastního odesílatele.
- Texty e-mailů (potvrzení, reset hesla) jsou ve výchozím stavu anglicky.
  Změníš je v Authentication -> Email Templates.
- Potvrzování e-mailu při registraci jde vypnout v Authentication -> Providers -> Email.

## Provoz

- Adresa aplikace: https://pindahoma-rgb.github.io/zemepis/
- Supabase projekt: `zemepis` (účty a výsledky). Site URL a Redirect URLs jsou nastavené na adresu výše.
