# Transparency Project: Legal Document Transcription Guidelines

This document serves as the official manual for transcribing Italian jurisprudence (Corte di Cassazione) from PDF to high-fidelity Markdown and Plain Text formats. Follow these rules exactly to ensure consistency and accessibility.

## 1. File Formats
For every PDF document, generate two output files:
- **Markdown (`.md`)**: Optimized for GitHub/Web view using HTML tags for visual emulation.
- **Plain Text (`.txt`)**: Optimized for screen readers and simple text editors, using standard Markdown headers and space-based alignment.

## 2. Main Title Hierarchy (Rule C)
The very first line of the document must be a `##` Level 2 header in the following format:
`## Cassazione Penale Sez. [Section] n. [FileNumber] del [DepositDate]`

> [!IMPORTANT]
> The **DepositDate** must be the date found in the "DEPOSITATO IN CANCELLERIA" stamp (usually a blue ink stamp on the last page), NOT the hearing date (data udienza).

## 3. Visual Emulation
### Header Block
The initial institutional header should be centered using the `<center>` tag (in `.md`) or visually centered with spaces (in `.txt`).
```markdown
<center>
REPUBBLICA ITALIANA
IN NOME DEL POPOLO ITALIANO
LA CORTE SUPREMA DI CASSAZIONE
[Sezione Name]
</center>
```

### Metadata Block
The hearing statistics (Udienza pubblica, Sentenza n., Reg. gen. n.) must be right-aligned using `<div align="right">` (in `.md`) or simulated with spaces (in `.txt`).

### Introduction
Immediately before the word **SENTENZA** in the proclamation line, insert a Level 3 header.
```markdown
ha pronunciato la seguente

### SENTENZA
```

## 4. Structural Formatting
### Rule A: Breaking Walls of Text
Legal documents often contain dense blocks of text. You MUST force a new paragraph whenever a numerical marker appears (e.g., `1.`, `2.4`, `3.5.1`). Do not leave them inline.

### Rule B: Legal Phase Transitions
Convert all-caps legal headers into Level 3 Markdown headers (`###`).
- `SVOLGIMENTO DEL PROCESSO` -> `### Svolgimento del processo`
- `MOTIVI DELLA DECISIONE` -> `### Motivi della decisione`
- `P.Q.M.` -> `### P.Q.M.`

## 5. Registry Stamp Fidelity
The "DEPOSITATO IN CANCELLERIA" stamp on the last page is a critical piece of metadata. It must be transcribed at the end of the file, following a horizontal rule `---`.

Include:
1.  The text **DEPOSITATO IN CANCELLERIA** (in bold).
2.  The exact **Date** from the stamp.
3.  The **Role** (usually IL CANCELLIERE).
4.  The **Name** of the chancellor (if legible).

Example:
```markdown
---

**DEPOSITATO IN CANCELLERIA**

**IL 4 GEN 2011**

**IL CANCELLIERE**
**(Piera Esposito)**
```

## 6. Transcription Process
1.  **Extract Text**: Use `pdftotext -layout` for initial structure.
2.  **Visual Verification**: Use a browser/visual tool to inspect the first and last pages.
3.  **Cross-Reference**: Verify the "SENTENZA n." and "DEPOSITATO IL" details against the stamps, as OCR often misinterprets handwritten numbers or dates in stamps.
4.  **Polish**: Apply Rules A and B to the body text to improve readability.

## 7. Multi-Agent Pipeline (Supercomputer Scale-up)
To handle large batches (e.g., 809+ files), the project is divided into parallel **Task Tracks**.

### Roles
- **Lead Agent**: Manages the first 100 files and performs Quality Control (QC) on all other tracks. Responsible for maintaining the global `task.md`.
- **Worker Agents (Alpha-Eta)**: Assigned 100-file ranges. Each worker follows the instructions in their respective `.agents/track_[N].md` file.

### Track Allocation
- **Track 1**: 101-200 (Agent Alpha)
- **Track 2**: 201-300 (Agent Beta)
- **Track 3**: 301-400 (Agent Gamma)
- **Track 4**: 401-500 (Agent Delta)
- **Track 5**: 501-600 (Agent Epsilon)
- **Track 6**: 601-700 (Agent Zeta)
- **Track 7**: 701-809 (Agent Eta)

Worker agents must report progress to the Lead Agent for inclusion in the master task list.
