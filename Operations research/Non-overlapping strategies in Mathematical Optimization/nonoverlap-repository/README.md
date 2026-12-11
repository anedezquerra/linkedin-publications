# Non-overlap in 3D mathematical optimization

Publication and technical research notes for review and enhancement. Based on the discussion of separating hyperplanes and Lagrangian primal–dual certificates, with the two supplied UANL theses as primary context.

## Contents
- [LinkedIn publication](publication.md) — ready-to-copy English Markdown.
- [Final infographic (PNG)](assets/nonoverlap_separating_vs_lagrangian_corrected.png) — publication asset.
- [Final infographic (SVG)](assets/nonoverlap_separating_vs_lagrangian_corrected.svg) — editable vector source.
- [Technical document (PDF)](docs/technical-reference.pdf) — full explanation, formulas, diagrams, comparison, bibliography and study plan.
- [Technical document source (Markdown)](docs/technical-reference.md) — editable source with LaTeX mathematics.
- [Workflow diagram source](assets/workflow.dot) and [render](assets/workflow.png).
- [Original conceptual Mermaid blueprint](assets/workflow.mmd) — retained for archival reproducibility, not the publication infographic.

![Final infographic](assets/nonoverlap_separating_vs_lagrangian_corrected.png)

## Review notes
The two preliminary infographic renders are intentionally excluded: they contained inaccurate Lagrangian descriptions. The final corrected PNG and SVG are retained without redesign. The earlier paper DOI has been corrected to `10.1007/s11036-020-01554-y` using the DBLP bibliographic record. The technical notes distinguish strict disjointness from boundary contact, and clarify that dual-only certificates need not introduce the full primal–dual variable set. The publication wording has only a minor clarification connecting the separating-plane principle to SAT. No comparative performance benchmark has been run. Source thesis PDFs are not redistributed in this package; consult the supplied originals by the printed page numbers in the technical reference. No repository license has been assigned; choose one before public redistribution.

## Rebuild the technical PDF
Run `bash build.sh` with Graphviz, Pandoc, XeLaTeX and DejaVu fonts installed.
