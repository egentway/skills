For an authorized documentation reorganization. Keep the main editing path easy to
review; a move-only pass is insufficient when individual documents mix
implementation, proposals, and historical evidence.

# Steps

## Inventory

Classify the existing docs by purpose and check their claims.

- **Input:** the purpose, status, and freshness rules in
  [01-consultation.md](01-consultation.md); the existing documentation, including
  application detail embedded in root instructions.
- **Output:** each document classified by purpose, with mixed documents,
  duplicated owners, missing topics, broken links, stale claims, and recovered
  dates identified.

1. Inventory all relevant documentation by purpose, including application detail
   embedded in root instructions. Follow existing indexes and entry points rather
   than browsing unrelated material. Respect confidentiality and generated docs.

2. Identify current guidance, decisions, open proposals, plans, reference
   evidence and historical material within each document. Inventory existing
   ADR logs, IDs, formats, link conventions and supersession chains. Identify
   mixed documents, duplicated owners, missing current topics, broken links
   and old behavior presented as current.

3. Check current claims against source, public contracts, tests, configuration,
   and actual runtime entry points. Recover progress from implementation and
   verification evidence. Look separately for recorded decisions and their
   sources. A legacy TODO may be an unreviewed draft or an accepted decision
   awaiting work. Even DONE cannot establish acceptance. A file named "proposal"
   can contain the only useful description of an implemented API. A document
   saying "current" may refer to a pinned historical baseline.

4. Recover original dates where available. Distinguish first-known Git addition
   from authorship time, decision date and snapshot revision. A document edited
   over months can span several decisions.

## Propose

Present the cut before reorganizing.

- **Input:** the inventory.
- **Output:** the current state, proposed purpose layout, extraction/move/archive
  map, preservation risks, and verification plan.
- **Gate:** **Approve** before reorganizing, unless the user has already approved
  that concrete scope.

Use `docs/agents/current/`, `docs/agents/design/`, and `docs/agents/reference/`,
each with an index. Design and reference have separate `archived/` indexes.
Link established ADR logs in place from the design index. Include any proposed
relocation or conversion and its impact on existing tools and links in the map.
Leave unrelated human, operator, or generated documentation in its purpose area.

Do not silently narrow the migration to easy renames or add unrelated code
cleanup.

## Extract

Build the current guides before retiring their mixed predecessors.

- **Input:** the approved map; the mixed documents and the source they describe.
- **Output:** small, flat current guides with each rule under one owner and stale
  claims corrected.

Choose topics from the actual application and start with small flat files.
Consolidate each rule or explanation under one clear owner. Preserve important
repository policy while moving detailed application knowledge out of `AGENTS.md`.
A topic should let a fresh reader locate an edit and its constraints directly.

Correct stale implementation claims in the extracted guides. Keep absence notes
where they prevent mistakes, but do not import future implementation blueprints.
Do not accidentally ban a deliberately deferred possibility while documenting
that it is not implemented. Keep scope and policy distinct from runtime guarantees.

## Preserve

Preserve decisions, implementation history and evidence.

- **Input:** the approved map; the design and reference records it covers.
- **Output:** indexed decisions, proposals, plans and references with historical
  bodies intact and gaps in the evidence identified.

Rules for moving records:

- Preserve existing ADR formats, IDs, dates, status vocabulary and links unless
  the approved map explicitly changes them. Explain local equivalents in the
  index where useful (e.g. `pending` for `proposed`, `refused` for `rejected`).
  Keep withdrawal distinct from rejection. Leave unknown decisions unresolved.
  For a mixed document, link to the relevant sections or extract individual
  decisions with provenance.
- Use UTC timestamped filenames for designs newly brought into this convention.
  Keep decision status separate from any evidenced TODO/DOING/DONE progress.
  Separate a completed prerequisite from the proposed feature.
- Identify implemented and remaining portions of a DOING record. Name excluded
  future scope on a DONE record. Unknown implementation is not proof of completion.
- Retain useful rationale even after a design is DONE. Archive by relevance.
  Preserve historical progress independently of rejection or supersession.
- Keep source studies and experiments under `docs/agents/reference/`. Preserve
  revision pins, evidence ledgers, conditions, negative-finding scope, and limits
  of claims. Do not convert source analysis into a claim of service execution.
- If a study mixes superseded benchmarks and still-useful results, preserve the
  original in the archive and extract an active reference with explicit provenance.
  An extraction is not a remeasurement; historical targets are not current limits.
- Historical bodies may retain obsolete terminology and imperative proposal text.
  Give them a visible snapshot/purpose header and replacement link, rather than
  silently rewriting the past. Distinguish later corrections or relocated notes.

## Install

Install the package, then connect and remove the old path.

- **Output:** the installed skill and root pointer, repaired links and statuses,
  and no obsolete navigation, duplicate guides, or empty old directories.

1. Run **Install**. Keep the organization/consultation policy in the installed
   guide, not duplicated in `AGENTS.md`. Retain unrelated instructions outside the
   managed section. Project-specific indexes own topic catalogs.

2. Repair incoming and outgoing links and source references after moves. For
   legacy project-root links without a leading `/`, confirm the intended target
   before adding the slash. Preserve valid file-relative links and
   pinned historical source identities instead of "fixing" them to today's
   symbols.

3. Check index entries against each record's own format. Show which decisions
   govern, which remain open and which plans carry implementation progress.

4. Remove obsolete navigation, duplicate current guides, and empty old directories
   once their content is accounted for; do not leave forwarding stubs or delete
   unrelated documentation.

## Verify

Verify the migration as a reader.

- **Output:** the resulting entry points, preservation checks, concrete
  verification, and lessons.
- **Gate:** **Approve** here if the user requested a review checkpoint before
  further work.

1. Check all local links, current source paths/symbols and commands, topic
   reachability, filename conventions, ADR identifiers and replacement links,
   installed-package completeness and the root marker boundary.

2. Check repeat installation: no duplicate block or changes to unrelated root
   content.

3. Verify that preserved evidence bodies/ledgers remain intact except for
   deliberate headers, relocation notes, and repaired links.

4. **Check discovery**: locate a real state change or equivalent application
   operation, a side effect or integration boundary, and a configuration/UI change
   where those concepts exist. Verify that a reader can distinguish pending
   proposals from accepted but unfinished work and trace a replaced decision
   to its successor where applicable.

5. Report the resulting entry points, preservation checks, concrete verification,
   and lessons.

Keep temporary verifiers or fixtures out of the finished project unless there is
an explicit ongoing need for them.
