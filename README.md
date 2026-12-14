# Certifying the Connection, Breaking the Origin

QWAC interoperability under eIDAS

Copyright (C) devsimsek, 2026.
DVA Seminar, Winter Term 2026/27
Augsburg University of Applied Sciences
Supervisor: Prof. Dr. Johannes Schönrich

## What is this?

Hi there! This is my seminar essay for Topic 17, Interoperability Issues of
QWACs (Extended Validation). I briefly written an article about this at my blog
see the [post!](https://smsk.dev/2026/10/28/http-https-and-the-eus-qwacks/)

TLDR: the European Union wants you to know the
legal entity behind a website. The first proposed mechanism tied that legal
identity to every individual TLS connection. Six browser vendors, Apple,
Google, Microsoft, Mozilla, Opera and Vivaldi, refused to implement it, and
my essay takes their side of the argument apart and rebuilds it properly:
the web secures the Origin (scheme, host, port), not a socket; pages are
assembled from caches, CDNs and iframes; Google ran fifty certificates for
one hostname in 2020 and a public CT-log probe still found 24 valid ones
under 3 issuers in 2026; and the regulation itself (Recital 67 and Annex IV)
never demanded a connection binding in the first place.

What you get after the rebuild: the domain-bound nt-QWAC design, which
satisfies eIDAS inside web architecture instead of against it, and less
work for everyone. The final version is built on the seminar-provided
ACL template, two-column; the body runs about eight pages excluding
references and back matter.

## Contents

```
.
├── main.tex         essay source (author-year thebibliography inlined, alphabetical per the assessment criteria)
├── acl.sty          seminar-provided ACL style file (the paper builds on it)
├── references.bib   structured citation database
├── justfile         build recipes
├── main.pdf         compiled output
├── LICENSE          MIT, for my original material
├── README.md        this file
└── sources/         every cited source, as accessed
    └── MANIFEST.md  origin URLs, sha256 hashes, download and last-opened dates
```

## Building it

```bash
just build
```

That's tectonic, and there is no biber or bibtex to worry about: the
bibliography is a static author-year list inlined in main.tex, alphabetical.
The text carries the citations as literal author-year references; every
listed work is cited in the body.

## Sources

Every claim in the paper traces to an archived source: 30 works reached on
2026-10-15, including archived snapshots for two retired or bot-blocked
origins. `sources/MANIFEST.md` records origin URLs, sha256 hashes, and
download and last-opened dates for each.

## AI usage

Transparency matters, so here it is: I used AI for restructuring my
ideas, for figures and all. The writing and the argument are mine,
and the above sourcing is how you check my work.

## License

MIT for my original material. The documents in `sources/` belong to their
publishers and follow their own terms; see `LICENSE` for the exact scope.
