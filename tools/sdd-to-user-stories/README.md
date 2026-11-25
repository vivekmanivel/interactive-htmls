# SDD to User Stories

A free, single-file tool that turns a solution design document (SDD) into a reviewed, export-ready backlog of epics and user stories with acceptance criteria.

**Open it:** `index.html`. A sample design document (invented) is loaded on first visit so you can try every step.

## What it does
| Step | Purpose |
|---|---|
| 1 Load | Drop in or choose a Word (.docx), PDF, Confluence HTML export, Markdown or text file, or paste from Confluence or Word. Load a saved project file to carry on. |
| 2 Structure | Check the document map: which sections are in scope, the actors (roles) found, and the open questions the document raises. |
| 3 Generate | A quick draft is built straight away from the requirement statements. Optionally build an **AI prompt pack**: one prompt per part of the document to paste into your own AI assistant, then paste the reply back. |
| 4 Review | Edit stories and acceptance criteria, filter by epic, type, actor or quality flag, and see which stories are ready to refine. |
| 5 Export | Jira CSV (epics and stories linked), Azure DevOps CSV (Agile or Scrum), Excel backlog with a coverage sheet, Markdown, and a project file. Import instructions included. |
| 6 About & sources | Credits, privacy and disclaimer. |

Light, dark or automatic theme.

## Data sources
Only the document you load. Story and acceptance-criteria formats and the INVEST quality checks are general agile practices. Word files are read with mammoth.js (BSD 2-Clause, with JSZip, MIT) and PDFs with PDF.js (Apache 2.0), both embedded in the page.

## Privacy
No network requests. Documents are read in your browser and never uploaded. If you paste a prompt into an AI assistant, that text goes to the AI provider you chose, so only do that if your organisation allows it. The "Run with Claude" button only appears when the page is opened inside Claude as an artifact, never on the public website. Never attach a real design document to a GitHub issue.

## Limits
- Drafts depend on how clearly the document states its requirements; always review them.
- Scanned PDFs (images only) can't be read.

## Disclaimer
A drafting aid, not professional, legal, compliance or delivery advice. Provided as is, with no liability accepted.

## Version history
See [CHANGELOG.md](CHANGELOG.md).
